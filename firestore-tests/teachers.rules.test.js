import { readFileSync } from 'node:fs';
import { after, before, beforeEach, describe, test } from 'node:test';
import { assertFails, assertSucceeds, initializeTestEnvironment } from '@firebase/rules-unit-testing';
import { deleteDoc, doc, getDoc, getDocs, collection, serverTimestamp, setDoc, updateDoc } from 'firebase/firestore';

const year = (overrides = {}) => ({
  label: '2026-2027',
  periodKind: 'trimester',
  characterLimit: 400,
  activePeriod: 't1',
  createdAt: serverTimestamp(),
  ...overrides,
});

const schoolClass = (overrides = {}) => ({
  name: '4e B',
  subject: 'Français',
  createdAt: serverTimestamp(),
  ...overrides,
});

const student = (overrides = {}) => ({
  lastName: 'MARTIN',
  firstName: 'Léa',
  archived: false,
  createdAt: serverTimestamp(),
  ...overrides,
});

const appreciation = (overrides = {}) => ({
  studentId: 'lea',
  periodId: 't1',
  text: 'Léa a fourni un travail sérieux ce trimestre.',
  status: 'done',
  updatedAt: serverTimestamp(),
  ...overrides,
});

const classPath = (uid) => `teachers/${uid}/schoolYears/y2026/classes/c4b`;

let env;

before(async () => {
  env = await initializeTestEnvironment({
    projectId: 'demo-voxo',
    firestore: { rules: readFileSync('../firestore.rules', 'utf8') },
  });
});

after(() => env.cleanup());

beforeEach(() => env.clearFirestore());

const db = (uid) => (uid ? env.authenticatedContext(uid).firestore() : env.unauthenticatedContext().firestore());

async function seedClass(uid) {
  const firestore = db(uid);
  await setDoc(doc(firestore, `teachers/${uid}`), { displayName: 'Claire', createdAt: serverTimestamp() });
  await setDoc(doc(firestore, `teachers/${uid}/schoolYears/y2026`), year());
  await setDoc(doc(firestore, classPath(uid)), schoolClass());
  await setDoc(doc(firestore, `${classPath(uid)}/students/lea`), student());
  return firestore;
}

describe('isolation between teachers', () => {
  test('a teacher reads and writes her own classes', async () => {
    const firestore = await seedClass('claire');
    await assertSucceeds(getDoc(doc(firestore, classPath('claire'))));
    await assertSucceeds(getDocs(collection(firestore, `${classPath('claire')}/students`)));
    await assertSucceeds(setDoc(doc(firestore, `${classPath('claire')}/appreciations/t1_lea`), appreciation()));
  });

  test('another teacher can neither read nor write them', async () => {
    await seedClass('claire');
    const other = db('marc');
    await assertFails(getDoc(doc(other, 'teachers/claire')));
    await assertFails(getDoc(doc(other, classPath('claire'))));
    await assertFails(getDocs(collection(other, `${classPath('claire')}/students`)));
    await assertFails(setDoc(doc(other, `${classPath('claire')}/students/intrus`), student()));
    await assertFails(setDoc(doc(other, `${classPath('claire')}/appreciations/t1_lea`), appreciation()));
    await assertFails(deleteDoc(doc(other, classPath('claire'))));
  });

  test('a visitor without account reads nothing', async () => {
    await seedClass('claire');
    await assertFails(getDoc(doc(db(), classPath('claire'))));
    await assertFails(getDocs(collection(db(), 'teachers')));
  });
});

describe('account deletion', () => {
  test('a teacher deletes all her data, another teacher cannot', async () => {
    const firestore = await seedClass('claire');
    await setDoc(doc(firestore, `${classPath('claire')}/appreciations/t1_lea`), appreciation());
    const other = db('marc');
    await assertFails(deleteDoc(doc(other, `${classPath('claire')}/appreciations/t1_lea`)));
    await assertFails(deleteDoc(doc(other, `${classPath('claire')}/students/lea`)));
    await assertFails(deleteDoc(doc(other, 'teachers/claire/schoolYears/y2026')));
    await assertFails(deleteDoc(doc(other, 'teachers/claire')));
    await assertSucceeds(deleteDoc(doc(firestore, `${classPath('claire')}/appreciations/t1_lea`)));
    await assertSucceeds(deleteDoc(doc(firestore, `${classPath('claire')}/students/lea`)));
    await assertSucceeds(deleteDoc(doc(firestore, classPath('claire'))));
    await assertSucceeds(deleteDoc(doc(firestore, 'teachers/claire/schoolYears/y2026')));
    await assertSucceeds(deleteDoc(doc(firestore, 'teachers/claire')));
    const remaining = await getDocs(collection(firestore, 'teachers/claire/schoolYears'));
    if (!remaining.empty) throw new Error('school years remain');
  });
});

describe('school years', () => {
  test('rejects an unknown period or a period of the other kind', async () => {
    const firestore = db('claire');
    await assertFails(setDoc(doc(firestore, 'teachers/claire/schoolYears/y'), year({ activePeriod: 's1' })));
    await assertFails(setDoc(doc(firestore, 'teachers/claire/schoolYears/y'), year({ periodKind: 'quarter' })));
    await assertSucceeds(
      setDoc(doc(firestore, 'teachers/claire/schoolYears/y'), year({ periodKind: 'semester', activePeriod: 's2' })),
    );
  });

  test('keeps the period kind once the year exists', async () => {
    const firestore = await seedClass('claire');
    await assertSucceeds(updateDoc(doc(firestore, 'teachers/claire/schoolYears/y2026'), { activePeriod: 't2' }));
    await assertFails(
      updateDoc(doc(firestore, 'teachers/claire/schoolYears/y2026'), { periodKind: 'semester', activePeriod: 's1' }),
    );
  });

  test('accepts no character limit and refuses an absurd one', async () => {
    const firestore = db('claire');
    await assertSucceeds(setDoc(doc(firestore, 'teachers/claire/schoolYears/a'), year({ characterLimit: null })));
    await assertFails(setDoc(doc(firestore, 'teachers/claire/schoolYears/b'), year({ characterLimit: 10 })));
  });
});

describe('classes and students', () => {
  test('rejects unknown fields and empty names', async () => {
    const firestore = await seedClass('claire');
    await assertFails(setDoc(doc(firestore, `${classPath('claire')}/students/x`), student({ birthDate: '2012-01-01' })));
    await assertFails(setDoc(doc(firestore, `${classPath('claire')}/students/x`), student({ lastName: '' })));
    await assertFails(setDoc(doc(firestore, 'teachers/claire/schoolYears/y2026/classes/c'), schoolClass({ name: '' })));
  });

  test('accepts a short list of accommodations', async () => {
    const firestore = await seedClass('claire');
    const ref = doc(firestore, `${classPath('claire')}/students/x`);
    await assertSucceeds(setDoc(ref, student({ accommodations: ['PAP', 'PPS avec AESH'] })));
    await assertFails(setDoc(ref, student({ accommodations: 'PAP' })));
    await assertFails(setDoc(ref, student({ accommodations: Array(11).fill('PAP') })));
  });

  test('keeps the creation date', async () => {
    const firestore = await seedClass('claire');
    await assertSucceeds(updateDoc(doc(firestore, `${classPath('claire')}/students/lea`), { archived: true }));
    await assertFails(updateDoc(doc(firestore, `${classPath('claire')}/students/lea`), { createdAt: new Date(0) }));
  });
});

describe('appreciations', () => {
  test('is keyed by period and student', async () => {
    const firestore = await seedClass('claire');
    await assertFails(setDoc(doc(firestore, `${classPath('claire')}/appreciations/t2_lea`), appreciation()));
    await assertFails(setDoc(doc(firestore, `${classPath('claire')}/appreciations/whatever`), appreciation()));
  });

  test('belongs to a student of the class', async () => {
    const firestore = await seedClass('claire');
    await assertFails(
      setDoc(doc(firestore, `${classPath('claire')}/appreciations/t1_ghost`), appreciation({ studentId: 'ghost' })),
    );
  });

  test('checks the status, the period, the length and the server time', async () => {
    const firestore = await seedClass('claire');
    const ref = doc(firestore, `${classPath('claire')}/appreciations/t1_lea`);
    await assertFails(setDoc(ref, appreciation({ status: 'validated' })));
    await assertFails(setDoc(ref, appreciation({ text: 'a'.repeat(3001) })));
    await assertFails(setDoc(ref, appreciation({ updatedAt: new Date() })));
    await assertFails(setDoc(ref, appreciation({ audioUrl: 'https://exemple.fr/lea.m4a' })));
    await assertSucceeds(setDoc(ref, appreciation({ status: 'draft', text: '' })));
  });
});
