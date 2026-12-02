# Voxo

Les appréciations des bulletins à la voix : le professeur saisit une fois ses classes et ses élèves, dicte l'appréciation de chaque élève pour chaque période, puis exporte la classe en tableur (Excel, LibreOffice). Plan de construction : `docs/PLAN_DE_CONSTRUCTION.md`.

Une seule app Flutter (iOS, Android), à la racine du dépôt (paquet `voxo`) :

- `lib/core/` : fondations de l'app. `core.dart` réexporte `SafeCubit`, `AppFailure`, `UnknownFailure`, `withMinimalDelay` et `combineLatestEither` ; on y trouve aussi `router/`, `i18n/` et `presentation/`.
- `lib/core_ui/` : design system (`Vx*`, `VxTheme`, jetons dans `foundation/`), importé d'un seul coup avec `package:voxo/core_ui/core_ui.dart`. Il n'importe jamais rien du reste de l'app : `test/core_ui/core_ui_boundaries_test.dart` le vérifie. Galerie de debug : appui long sur le logo de l'accueil.
- `assets/fonts/` : police Inter (Regular, Medium, SemiBold, Bold). `assets/logo/` : logo Voxo en SVG, blanc (fichier fourni, sans son bloc `<metadata>` que flutter_svg ne gère pas) et bleu (même tracé, lettres en `#2B3A8C`). Maquettes de référence : `design/maquettes/`. `assets/icon/` : icône de l'app, la bulle du logo avec les barres menthe, centrée à 72 % : `voxo_icon.png` sur le bleu `#2B3A8C` (iOS, ancien Android) et `voxo_icon_foreground.png` sur fond transparent (premier plan et icône monochrome Android adaptative, fond `#2B3A8C`). Configuration `flutter_launcher_icons` dans `pubspec.yaml`, régénération par `fvm dart run flutter_launcher_icons` ; le paquet remplace à tort `ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS = YES` par `AppIcon` dans `ios/Runner.xcodeproj/project.pbxproj` : remettre `YES` après chaque génération. `assets/splash/voxo_splash.png` : écran de démarrage natif, réglé comme plant_match_v2 (`flutter_native_splash`, configuration dans `pubspec.yaml`, régénération par `fvm dart run flutter_native_splash:create`) : une seule image carrée 1152 × 1152, le logo blanc complet (640 px de large) au centre sur fond transparent, posée sur le bleu, pour iOS, l'ancien Android et Android 12 et plus (le logo tient dans le cercle central). `main()` garde ce splash 3 secondes (`FlutterNativeSplash.preserve`, puis `remove` après `_splashDuration`). Après chaque génération : remettre `ios/Runner/Info.plist` dans son format (le paquet le réindente) avec seulement `UIStatusBarHidden` et `UIStatusBarStyle` (barre d'état claire sur le bleu), et remettre le fond bleu de la vue de `LaunchScreen.storyboard` (le paquet le remet en blanc), sinon un flash blanc apparaît. Le `LaunchScreen` Flutter (`lib/features/session/presentation/`) reprend le logo blanc à 58 de haut, centré sur tout l'écran. Sur le simulateur, iOS garde l'ancien écran de démarrage en cache : supprimer `Library/SplashBoard` du conteneur de l'app pour voir le nouveau.

## Règles de code

@coding_rules.md

## Organisation de l'app

- `lib/main.dart` appelle `configureDependencies()` (`lib/config/setup_get_it.dart`, instance `getIt`) puis lance `App` (`lib/app/app.dart`), qui crée le `SessionCubit` et le routeur.
- Routes typées `go_router_builder` : `lib/core/router/routes.dart` déclare chaque `<feature>_page_route.dart` en `part`, `routes.g.dart` est généré. Les chemins sont dans `route_paths.dart`, la redirection selon la session dans `session_redirect.dart` (déconnecté : accueil et écrans de connexion ; connecté : `Mes classes`). La navigation passe par les classes de route (`const WelcomePageRoute().go(context)`). Barre de navigation (comme Mijoo) : `MainShellRoute` (`lib/core/router/main_shell_route.dart`, `TypedStatefulShellRoute`) et `MainShell` (`lib/core/presentation/widgets/main_shell.dart`, `VxNavigationBar` flottante, onglet actif en pilule bleue) avec trois onglets : Classes (`ClassesPageRoute`, `/classes`), Exporter (`ExportTabPageRoute`, `/export`, année en cours) et Réglages (`AccountPageRoute`, `/account`). Les écrans de détail (classe, fiche, dictée, import, année, export d'une classe) sont des routes de premier niveau poussées par-dessus la barre ; un écran d'onglet n'affiche le retour que si `Navigator.canPop`.
- Une fonctionnalité : `data/data_sources`, `data/mappers`, `data/repositories/<x>_repository_impl.dart` ; `domain/entities`, `domain/rules`, `domain/<x>_repository.dart`, `domain/<feature>_failure.dart` ; `presentation/bloc` (Cubit et état), `presentation/widgets`, `presentation/<feature>_screen.dart` et `<feature>_page_route.dart`.
- Les textes d'un échec atteignant l'écran passent par `lib/core/presentation/failure_message.dart`.

## Commandes

Toujours passer par `fvm` (version de Flutter fixée dans `.fvmrc`). `fvm` est dans `~/.pub-cache/bin`.

- Dépendances : `fvm flutter pub get` à la racine.
- Analyse : `fvm flutter analyze` à la racine.
- Formatage : `fvm dart format <chemins>` (largeur 120, fixée dans `analysis_options.yaml`).
- Tests : `fvm flutter test` à la racine.
- Code généré : `fvm dart run build_runner build` à la racine régénère les routes typées (`lib/core/router/routes.g.dart`) et les assets (`lib/core_ui/gen/assets.gen.dart`, `fonts.gen.dart`). Après ajout ou renommage d'un asset, le déclarer dans `pubspec.yaml` puis relancer cette commande. Ne jamais éditer un `*.g.dart` à la main.
- Textes de l'app : un fichier `<namespace>_fr.i18n.json` par fonctionnalité (`lib/features/<feature>/`) ou dans `lib/core/presentation/`, sans tiret bas dans le nom du namespace. Après modification : `fvm dart run slang` à la racine pour régénérer `lib/core/i18n/translations*.g.dart`. Dans le code : `t.<namespace>.<clé>`.
- Lancer l'app : configuration « Mobile (iOS / Android) » de `.vscode/launch.json`, ou `fvm flutter run --dart-define-from-file=config/app_check.json` à la racine.
- Firebase : `firebase_core` est fixé à 5.0.0 et `firebase_app_check` à 0.5.0, comme dans Mijoo (les versions suivantes demandent un SDK iOS absent de CocoaPods). Le `Podfile` force iOS 15.0 sur tous les pods.

## Firebase

- Projet `voxo-appreciations` (« Voxo »), compte Firebase de l'utilisateur. Configuration générée par `flutterfire configure` : `lib/core/firebase/firebase_options.dart`, `android/app/google-services.json`, `ios/Runner/GoogleService-Info.plist`. Accès par `FirebaseConnection` (`lib/core/firebase/firebase_connection.dart`).
- Authentification : e-mail et mot de passe (Firebase Auth), à activer dans la console (Authentication > Sign-in method), le CLI ne sait pas le faire.
- App Check : fournisseur de débogage en debug avec le jeton partagé `APP_CHECK_DEBUG_TOKEN` de `config/app_check.json` (ignoré par git, modèle `config/app_check.example.json`), à enregistrer une fois dans la console App Check pour l'app iOS et l'app Android ; en release DeviceCheck et Play Integrity. Sur iOS, le journal affiche au démarrage un autre jeton de débogage (« To use this token for app debugging, register it ») : c'est le jeton local du SDK, ignoré quand `APP_CHECK_DEBUG_TOKEN` est fourni, rien à enregistrer.
- Base Firestore `(default)` à Paris (`europe-west9`). Modèle : `teachers/{uid}/schoolYears/{yearId}/classes/{classId}` avec les sous-collections `students` et `appreciations` (identifiant `{periodId}_{studentId}`), détaillé dans `docs/PLAN_DE_CONSTRUCTION.md` (section 5). L'identifiant d'une année est son libellé (`2026-2027`) ; l'année en cours est la plus récente (`currentYear`, `lib/features/school_years/domain/rules/school_year_rules.dart`), choisie dans l'app : aucune requête ne demande d'index composite.
- Hors ligne : Firestore garde les données en cache et met les écritures en file, mais le futur d'une écriture n'aboutit qu'à la confirmation du serveur. Les écritures de l'app sont donc silencieuses (l'écran ne les attend pas) ; les deux qui affichent un chargement (création de l'année, import d'une liste) passent par `confirmedOrQueued` (`lib/core/firebase/firestore_write.dart`) : au plus 2 secondes d'attente, puis l'écriture est tenue pour en file et un refus tardif est seulement journalisé. Une nouvelle écriture attendue par un écran doit faire de même. Connexion, inscription et suppression du compte demandent le réseau.
- Règles Firestore : `firestore.rules`, chaque professeur n'accède qu'à `teachers/{son uid}` et ses sous-collections, champs validés strictement. Tests : `cd firestore-tests && npm install && npm run test:emulator`. Déploiement : `firebase deploy --only firestore:rules`, uniquement à la demande de l'utilisateur.
- Émulateurs locaux : `firebase emulators:start --only auth,firestore --project demo-voxo` à la racine, puis `fvm flutter run --dart-define=FIREBASE_EMULATOR=true`. Les comptes de test se créent sur l'émulateur, jamais sur le projet réel.

## Import des listes d'élèves

- `lib/features/roster_import/` : uniquement le CSV exporté par Pronote (liste de la classe), choisi par `file_picker`. Lecture par le paquet `csv` (`data/readers/csv_reader.dart`, UTF-8 avec BOM ou Windows-1252, séparateur détecté).
- `roster_rules.dart` garde seulement deux colonnes : « Élèves » (« NOM Prénom », les mots en majuscules forment le nom) et la colonne sans titre, qui contient les aménagements (« PAP, PAP », « PPS avec AESH, PPS »…), nettoyés par `parseAccommodations` (`students/domain/rules/student_rules.dart`). Toutes les autres colonnes (date de naissance, e-mail, options, régime…) sont ignorées et jamais enregistrées. Les élèves déjà dans la classe (même nom et prénom, sans accents ni casse) sont écartés.
- Tests sur un faux export de même structure (`test/features/roster_import/pronote_fixture.dart`) : ne jamais copier un vrai export dans le dépôt.

## Dictée et fiche élève

- `lib/features/dictation/` : `SpeechRecognizer` (domaine) et `SpeechToTextRecognizer` (paquet `speech_to_text`, français, ponctuation automatique, mode dictée, `onDevice: true`). Reconnaissance sur l'appareil uniquement (décision du 30 novembre 2026) : la voix n'est jamais envoyée à Apple ni à un serveur ; si l'appareil ne le permet pas, la dictée s'arrête avec `SpeechOnDeviceUnavailable` et un message qui explique d'activer la dictée en français. Sur Android, `onDevice` demande seulement de préférer le hors ligne (`EXTRA_PREFER_OFFLINE`) : à vérifier sur un vrai téléphone. Dictée au bouton maintenu (décision du 2 décembre 2026) : rien n'est écouté à l'ouverture ; `VxRecordButton` appelle `DictationCubit.hold` à l'appui et `release` au relâchement, qui arrête aussitôt la reconnaissance (les derniers mots reconnus après l'arrêt sont gardés, sans doublon). Tant que le bouton est maintenu, le cubit relance l'écoute si le système la coupe. L'en-tête ne montre que le retour (même bouton que les autres écrans) et l'élève. « Compléter » ouvre la dictée avec le texte déjà écrit (`DictationRequest.initialText`) et la dictée s'y ajoute ; « Redicter » part d'un texte vide. « Terminer » renvoie le texte complet à la fiche, qui le remplace (`DictationPageRoute`, `push<String>`).
- `lib/features/appreciations/` : la fiche élève (`AppreciationPageRoute`, maquette du 2 décembre 2026) lit l'année (période en cours, limite de caractères), la classe, les élèves et les appréciations de la période. `VxBandPage` sans carte à cheval : sur le bleu, retour, « Élève i sur N », élève précédent et suivant, puis l'avatar blanc, le nom, « classe · période », les aménagements (codes, `VxTag(onBlue: true)`) et l'état ; dessous, la carte de l'appréciation (compteur, copie, texte) et, hors de la carte, « Dicter l'appréciation » (ou Redicter / Compléter). Le brouillon s'enregistre une seconde après la dernière frappe et après chaque dictée ; « Valider et continuer » (grisé tant que l'appréciation est vide, `VxActionBar(enabled:)`) enregistre en « done » et passe à l'élève suivant (ordre alphabétique) ; « Passer cet élève pour l'instant » garde le texte avec son état et passe au suivant, ou revient à la liste après le dernier. Les écritures sont silencieuses : l'écran ne les attend pas, ce qui permet de travailler hors ligne.
- Écran d'une classe (maquette du 1er décembre 2026) : `VxBandPage` avec, sur le bandeau bleu, le retour et le téléchargement (vers l'export de la classe) en boutons ronds `onBlue`, le nom de la classe, « N élèves · M appréciations rédigées » et la barre de progression ; la recherche flottante (`VxSearchField(floating: true)`) à cheval sur le bas du bandeau quand la classe a des élèves. Puis les filtres Tous / À faire / Rédigées (« rédigée » = statut done ; un brouillon reste à faire) et une carte par élève : aménagements en étiquettes à côté du nom, point d'état (`VxStatusDot`) gris « À rédiger », bleu « Brouillon » ou menthe suivi du début de l'appréciation, coche si rédigée sinon micro (`VxRoundIconStyle.soft`). « Ajouter un élève » et « Importer une liste » en boutons contour sous la liste, « Dicter la suite » en pied (premier élève à faire). Un appui court ouvre la fiche, un appui long la modification du nom et des aménagements.
- Copier : le bouton à côté du compteur de la fiche copie l'appréciation dans le presse-papiers (`VxToast`) pour la coller dans l'ENT.
- « Mes classes » (maquette du 1er décembre 2026) : page à bandeau bleu (`VxBandPage`, barre d'état claire) avec le titre, le choix de la période (`VxSelectChip` sur le bleu), « x / y appréciations rédigées » de la période sur toutes les classes et la barre de progression ; à cheval sur le bas du bandeau, la carte blanche « Reprendre là où vous en étiez » (`resumePoint`, `classes/domain/rules/class_progress_rules.dart` : le brouillon modifié en dernier, ou l'élève suivant de la classe de la dernière appréciation validée, sinon le premier élève à faire ; une écriture encore en attente compte comme la plus récente, d'où `Appreciation.updatedAt`), absente quand tout est rédigé. Puis « Vos classes · N » et une carte par classe : étiquette Vide / À commencer / En cours / Terminée, « x / y appréciations » ou « Aucun élève · Importer la liste » (lien vers l'import) pour une classe vide, barre de progression. Le bouton « Nouvelle classe » reste fixé en bas, au-dessus de la barre de navigation. Les élèves et appréciations de toutes les classes de l'année viennent du cas d'usage `WatchYearOverview` (`classes/domain/use_cases/`), partagé avec l'export.
- Permissions : `NSMicrophoneUsageDescription` et `NSSpeechRecognitionUsageDescription` (iOS), `RECORD_AUDIO` et la requête `RecognitionService` (Android).

## Export

- `lib/features/export/` (maquette 6, `ExportPageRoute(yearId, classId?)`) : choix de la classe (« x / y rédigées »), bandeau des appréciations manquantes, format Excel `.xlsx` ou LibreOffice `.ods`, aperçu, « Exporter la <classe> en .<format> » et « Exporter toutes les classes » (une feuille par classe, noms de feuille nettoyés et uniques, 31 caractères au plus).
- Colonnes : Nom, Prénom, Appréciation de la période en cours. Seuls les élèves présents ; une appréciation n'est exportée que rédigée (statut done), sinon la case reste vide. Les aménagements ne sont jamais exportés.
- Fichiers écrits à la main avec `archive` et `xml` (`data/writers/xlsx_writer.dart`, `ods_writer.dart`, `mimetype` en premier et non compressé) : `excel` et `spreadsheet_decoder` exigent `archive` 3, incompatible avec `flutter_gen`. Le fichier part par la feuille de partage (`share_plus`, `ShareDataSource`) : Enregistrer dans Fichiers, Mail, Drive…

## Compte

- `lib/features/account/` : « Mon compte » (réglages de l'accueil) montre le professeur, « Se déconnecter » et « Supprimer mon compte ». La suppression demande le mot de passe dans une feuille (`AccountDeleteSheet`), puis le `AccountCubit` enchaîne : réauthentification (`AuthRepository.reauthenticate`, Firebase l'exige avant de supprimer un compte), effacement de tout `teachers/{uid}` (`TeacherDataRepository.deleteAll` : appréciations, élèves, classes, années puis le document du professeur, lus depuis le serveur et supprimés par lots de 400), puis suppression du compte Firebase Auth. Un mot de passe faux n'efface rien ; si l'effacement des données échoue, le compte reste et un nouvel essai efface le reste. La session passe ensuite à déconnecté et le routeur revient à l'accueil.

## Règles produit

- Les élèves et les classes se saisissent une seule fois et restent d'une période à l'autre.
- La dictée est transcrite sur l'appareil, jamais par un serveur. Aucun enregistrement audio n'est conservé ni réécouté : seul le texte de l'appréciation est enregistré (décision du 29 novembre 2026, le lecteur audio de la maquette Relecture est retiré).
- Ne jamais envoyer le nom d'un élève à un service d'IA ni l'écrire dans les journaux (données de mineurs).
- Les aménagements (PAP, PPS, AESH…) sont des données sensibles liées à la santé : ils ne quittent jamais l'app vers une IA ni les journaux, et l'export des appréciations ne les inclut pas sans demande explicite.
- Isoler les données par professeur.
- Rédiger la documentation produit en français.

## Vérification

Après l'analyse et les tests, vérifier les parcours modifiés sur le simulateur iOS uniquement : jamais sur l'émulateur Android, que l'utilisateur teste lui-même.

- Lancer l'app avec `fvm flutter run -d <simulateur> --debug --no-resident` (`flutter build ios --simulator` échoue sur les architectures du framework Flutter).
- Le simulateur n'accepte pas la saisie de texte envoyée depuis le Mac : un parcours qui demande de taper (connexion, dictée corrigée au clavier) se vérifie par des tests de widgets, et l'utilisateur le teste lui-même.
- Indiquer à la fin ce qui reste à vérifier sur Android et sur un vrai appareil.

## Git

Ne jamais commit, ni proposer de commit : l'utilisateur commit lui-même.
