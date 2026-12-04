import { initializeApp } from 'https://www.gstatic.com/firebasejs/10.14.1/firebase-app.js';
import {
  confirmPasswordReset,
  connectAuthEmulator,
  getAuth,
  verifyPasswordResetCode,
} from 'https://www.gstatic.com/firebasejs/10.14.1/firebase-auth.js';
import { allRulesMetBy, passwordRules } from '/password-rules.js';

const linkErrors = {
  'auth/expired-action-code': {
    title: 'Ce lien a expiré',
    message: 'Un lien reste valable une heure. Demandez-en un nouveau depuis l’app Voxo, avec « Mot de passe oublié ».',
  },
  'auth/invalid-action-code': {
    title: 'Ce lien n’est plus valable',
    message: 'Il a peut-être déjà servi. Demandez un nouveau lien depuis l’app Voxo, avec « Mot de passe oublié ».',
  },
  'auth/user-disabled': {
    title: 'Compte désactivé',
    message: 'Ce compte ne peut plus être utilisé.',
  },
  'auth/user-not-found': {
    title: 'Compte introuvable',
    message: 'Ce compte n’existe plus. Vous pouvez en créer un nouveau depuis l’app Voxo.',
  },
  incomplete: {
    title: 'Lien incomplet',
    message: 'Ouvrez le lien reçu par e-mail en entier, ou demandez-en un nouveau depuis l’app Voxo.',
  },
};

const submitErrors = {
  'auth/weak-password': 'Ce mot de passe est trop faible. Choisissez-en un plus long.',
  'auth/password-does-not-meet-requirements': 'Ce mot de passe ne respecte pas les règles demandées.',
  'auth/network-request-failed': 'Pas de connexion. Vérifiez votre réseau puis réessayez.',
  'auth/too-many-requests': 'Trop d’essais. Patientez quelques minutes puis réessayez.',
};

const genericError = 'Le mot de passe n’a pas pu être enregistré. Réessayez dans un instant.';

const eyeOpen =
  '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12Z"/><circle cx="12" cy="12" r="3"/></svg>';
const eyeClosed =
  '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M9.9 4.24A9 9 0 0 1 12 4c6.5 0 10 7 10 7a17 17 0 0 1-2.16 3.19M6.6 6.6A16.7 16.7 0 0 0 2 12s3.5 7 10 7a9.7 9.7 0 0 0 5.4-1.6"/><path d="M14.12 14.12a3 3 0 1 1-4.24-4.24"/><path d="m2 2 20 20"/></svg>';

const element = (id) => document.getElementById(id);

const show = (stateId) => {
  for (const state of document.querySelectorAll('.state')) {
    state.hidden = state.id !== stateId;
  }
};

const showLinkError = (code) => {
  const error = linkErrors[code] ?? linkErrors['auth/invalid-action-code'];
  element('error-title').textContent = error.title;
  element('error-message').textContent = error.message;
  show('error-state');
};

const setupEyes = () => {
  for (const button of document.querySelectorAll('.eye')) {
    const input = element(button.dataset.target);
    const render = () => {
      const hidden = input.type === 'password';
      button.innerHTML = hidden ? eyeOpen : eyeClosed;
      button.setAttribute('aria-label', hidden ? 'Afficher le mot de passe' : 'Masquer le mot de passe');
    };
    button.addEventListener('click', () => {
      input.type = input.type === 'password' ? 'text' : 'password';
      render();
    });
    render();
  }
};

const setupForm = (auth, oobCode) => {
  const password = element('password');
  const confirmation = element('confirmation');
  const submit = element('submit');
  const formError = element('form-error');
  let sending = false;

  const refresh = () => {
    for (const rule of document.querySelectorAll('[data-rule]')) {
      rule.classList.toggle('met', passwordRules[rule.dataset.rule](password.value));
    }
    const mismatch = confirmation.value.length > 0 && !password.value.startsWith(confirmation.value);
    element('mismatch').hidden = !mismatch;
    element('confirmation-field').classList.toggle('invalid', mismatch);
    submit.disabled = sending || !allRulesMetBy(password.value) || password.value !== confirmation.value;
  };

  password.addEventListener('input', refresh);
  confirmation.addEventListener('input', refresh);

  element('form').addEventListener('submit', async (event) => {
    event.preventDefault();
    if (submit.disabled) return;
    sending = true;
    formError.hidden = true;
    submit.textContent = 'Enregistrement…';
    refresh();
    try {
      await confirmPasswordReset(auth, oobCode, password.value);
      show('done-state');
    } catch (error) {
      if (linkErrors[error.code]) {
        showLinkError(error.code);
        return;
      }
      formError.textContent = submitErrors[error.code] ?? genericError;
      formError.hidden = false;
    } finally {
      sending = false;
      submit.textContent = 'Enregistrer le mot de passe';
      refresh();
    }
  });

  refresh();
};

const start = async () => {
  const params = new URLSearchParams(window.location.search);
  const mode = params.get('mode');
  const oobCode = params.get('oobCode');
  const apiKey = params.get('apiKey');
  window.history.replaceState(null, '', window.location.pathname);

  if (mode !== 'resetPassword' || !oobCode || !apiKey) {
    showLinkError('incomplete');
    return;
  }

  const auth = getAuth(initializeApp({ apiKey }));
  auth.languageCode = 'fr';
  if (['localhost', '127.0.0.1'].includes(window.location.hostname)) {
    connectAuthEmulator(auth, 'http://127.0.0.1:9099', { disableWarnings: true });
  }

  try {
    element('email').value = await verifyPasswordResetCode(auth, oobCode);
    setupEyes();
    setupForm(auth, oobCode);
    show('form-state');
  } catch (error) {
    showLinkError(error.code);
  }
};

start();
