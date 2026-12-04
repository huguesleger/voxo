///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'translations.g.dart';

// Path: <root>
typedef TranslationsFr = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$account$fr account = Translations$account$fr.internal(_root);
	late final Translations$appreciations$fr appreciations = Translations$appreciations$fr.internal(_root);
	late final Translations$auth$fr auth = Translations$auth$fr.internal(_root);
	late final Translations$classes$fr classes = Translations$classes$fr.internal(_root);
	late final Translations$dictation$fr dictation = Translations$dictation$fr.internal(_root);
	late final Translations$export$fr export = Translations$export$fr.internal(_root);
	late final Translations$failures$fr failures = Translations$failures$fr.internal(_root);
	late final Translations$gallery$fr gallery = Translations$gallery$fr.internal(_root);
	late final Translations$onboarding$fr onboarding = Translations$onboarding$fr.internal(_root);
	late final Translations$rosterImport$fr rosterImport = Translations$rosterImport$fr.internal(_root);
	late final Translations$schoolYears$fr schoolYears = Translations$schoolYears$fr.internal(_root);
	late final Translations$shell$fr shell = Translations$shell$fr.internal(_root);
	late final Translations$students$fr students = Translations$students$fr.internal(_root);
	late final Translations$welcome$fr welcome = Translations$welcome$fr.internal(_root);
}

// Path: account
class Translations$account$fr {
	Translations$account$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Mon compte'
	String get title => 'Mon compte';

	/// fr: 'Se déconnecter'
	String get signOut => 'Se déconnecter';

	/// fr: 'Professeur'
	String get noName => 'Professeur';

	/// fr: 'Supprimer mon compte'
	String get deleteTitle => 'Supprimer mon compte';

	/// fr: 'Vos années, classes, élèves et appréciations seront effacés définitivement, puis votre compte.'
	String get deleteExplanation => 'Vos années, classes, élèves et appréciations seront effacés définitivement, puis votre compte.';

	/// fr: 'Cette action est irréversible. Exportez vos classes avant si vous voulez garder vos appréciations.'
	String get deleteWarning => 'Cette action est irréversible. Exportez vos classes avant si vous voulez garder vos appréciations.';

	/// fr: 'Mot de passe'
	String get password => 'Mot de passe';

	/// fr: 'Saisissez votre mot de passe pour confirmer'
	String get passwordHint => 'Saisissez votre mot de passe pour confirmer';

	/// fr: 'Supprimer définitivement'
	String get deleteConfirm => 'Supprimer définitivement';

	/// fr: 'Annuler'
	String get cancel => 'Annuler';

	/// fr: 'La suppression n’a pas abouti. Vérifiez votre connexion puis réessayez : vos données restantes seront effacées.'
	String get deletionFailure => 'La suppression n’a pas abouti. Vérifiez votre connexion puis réessayez : vos données restantes seront effacées.';

	/// fr: 'Session'
	String get session => 'Session';

	/// fr: 'Vos données restent enregistrées'
	String get signOutDetail => 'Vos données restent enregistrées';

	/// fr: 'Zone sensible'
	String get dangerZone => 'Zone sensible';

	/// fr: 'Classes et appréciations effacées définitivement'
	String get deleteDetail => 'Classes et appréciations effacées définitivement';

	/// fr: 'Voxo · version {version}'
	String version({required Object version}) => 'Voxo · version ${version}';
}

// Path: appreciations
class Translations$appreciations$fr {
	Translations$appreciations$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Élève précédent'
	String get previous => 'Élève précédent';

	/// fr: 'Élève suivant'
	String get next => 'Élève suivant';

	/// fr: '{schoolClass} · {period}'
	String caption({required Object schoolClass, required Object period}) => '${schoolClass} · ${period}';

	/// fr: 'Appréciation'
	String get label => 'Appréciation';

	/// fr: 'Dictez l’appréciation ou écrivez-la ici.'
	String get hint => 'Dictez l’appréciation ou écrivez-la ici.';

	/// fr: 'Dicter l’appréciation'
	String get dictate => 'Dicter l’appréciation';

	/// fr: 'Redicter'
	String get redictate => 'Redicter';

	/// fr: 'Compléter'
	String get complete => 'Compléter';

	/// fr: 'Valider et continuer'
	String get validate => 'Valider et continuer';

	/// fr: 'Valider'
	String get validateLast => 'Valider';

	/// fr: 'Suivant : {name}'
	String nextStudent({required Object name}) => 'Suivant : ${name}';

	/// fr: 'Dernier élève de la classe'
	String get lastStudent => 'Dernier élève de la classe';

	/// fr: 'Rédigée'
	String get statusDone => 'Rédigée';

	/// fr: 'Brouillon'
	String get statusDraft => 'Brouillon';

	/// fr: '{count} caractères de trop pour l’ENT.'
	String overLimit({required Object count}) => '${count} caractères de trop pour l’ENT.';

	/// fr: 'Élève introuvable'
	String get missingTitle => 'Élève introuvable';

	/// fr: 'Cet élève ou sa classe n’existe plus.'
	String get missingMessage => 'Cet élève ou sa classe n’existe plus.';

	/// fr: 'Les appréciations ne sont pas disponibles sur cette version de Voxo.'
	String get unavailable => 'Les appréciations ne sont pas disponibles sur cette version de Voxo.';

	/// fr: 'Accès refusé aux appréciations. Reconnectez-vous puis réessayez.'
	String get accessDenied => 'Accès refusé aux appréciations. Reconnectez-vous puis réessayez.';

	/// fr: 'Copier'
	String get copy => 'Copier';

	/// fr: 'Appréciation copiée'
	String get copied => 'Appréciation copiée';

	/// fr: 'Élève {index} sur {total}'
	String studentPosition({required Object index, required Object total}) => 'Élève ${index} sur ${total}';

	/// fr: 'Passer cet élève pour l’instant'
	String get skip => 'Passer cet élève pour l’instant';

	/// fr: 'Fermer'
	String get close => 'Fermer';

	/// fr: 'Classe terminée !'
	String get completedTitle => 'Classe terminée !';

	/// fr: 'Les '
	String get completedStart => 'Les ';

	/// fr: '{count} appréciations'
	String completedCount({required Object count}) => '${count} appréciations';

	/// fr: 'L’'
	String get completedStartSingle => 'L’';

	/// fr: 'appréciation'
	String get completedCountSingle => 'appréciation';

	/// fr: ' de la '
	String get completedOf => ' de la ';

	/// fr: ' sont rédigées. Il ne reste plus qu’à les exporter.'
	String get completedEnd => ' sont rédigées. Il ne reste plus qu’à les exporter.';

	/// fr: ' est rédigée. Il ne reste plus qu’à l’exporter.'
	String get completedEndSingle => ' est rédigée. Il ne reste plus qu’à l’exporter.';

	/// fr: 'Appréciations rédigées'
	String get completedProgress => 'Appréciations rédigées';

	/// fr: '{written} / {total}'
	String completedRatio({required Object written, required Object total}) => '${written} / ${total}';

	/// fr: 'Exporter la {schoolClass}'
	String completedExport({required Object schoolClass}) => 'Exporter la ${schoolClass}';

	/// fr: 'Retour à mes classes'
	String get completedBack => 'Retour à mes classes';

	/// fr: 'Collez-la dans l’ENT'
	String get copiedDetail => 'Collez-la dans l’ENT';

	/// fr: 'Appréciation enregistrée'
	String get savedToast => 'Appréciation enregistrée';

	/// fr: '{name} · {schoolClass}'
	String savedToastDetail({required Object name, required Object schoolClass}) => '${name} · ${schoolClass}';

	/// fr: 'Brouillon gardé'
	String get draftKept => 'Brouillon gardé';

	/// fr: 'Vous pourrez y revenir plus tard'
	String get draftKeptDetail => 'Vous pourrez y revenir plus tard';
}

// Path: auth
class Translations$auth$fr {
	Translations$auth$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Se connecter'
	String get signIn => 'Se connecter';

	/// fr: 'Créer un compte'
	String get register => 'Créer un compte';

	/// fr: 'Nom'
	String get name => 'Nom';

	/// fr: 'Votre prénom et votre nom'
	String get nameHint => 'Votre prénom et votre nom';

	/// fr: 'Adresse e-mail'
	String get email => 'Adresse e-mail';

	/// fr: 'nom@exemple.fr'
	String get emailHint => 'nom@exemple.fr';

	/// fr: 'Mot de passe'
	String get password => 'Mot de passe';

	/// fr: 'Votre mot de passe'
	String get passwordHint => 'Votre mot de passe';

	/// fr: 'Confirmer le mot de passe'
	String get confirmPassword => 'Confirmer le mot de passe';

	/// fr: 'Saisissez-le à nouveau'
	String get confirmPasswordHint => 'Saisissez-le à nouveau';

	/// fr: 'Les mots de passe ne correspondent pas.'
	String get passwordMismatch => 'Les mots de passe ne correspondent pas.';

	/// fr: 'Afficher le mot de passe'
	String get showPassword => 'Afficher le mot de passe';

	/// fr: 'Masquer le mot de passe'
	String get hidePassword => 'Masquer le mot de passe';

	/// fr: 'Au moins 8 caractères'
	String get ruleMinLength => 'Au moins 8 caractères';

	/// fr: 'Un chiffre'
	String get ruleDigit => 'Un chiffre';

	/// fr: 'Une majuscule'
	String get ruleUppercase => 'Une majuscule';

	/// fr: 'Un caractère spécial'
	String get ruleSpecial => 'Un caractère spécial';

	/// fr: 'La connexion n’est pas disponible sur cette version de Voxo.'
	String get firebaseUnavailable => 'La connexion n’est pas disponible sur cette version de Voxo.';

	/// fr: 'Vérifiez votre adresse e-mail et votre mot de passe.'
	String get invalidCredentials => 'Vérifiez votre adresse e-mail et votre mot de passe.';

	/// fr: 'Un compte utilise déjà cette adresse e-mail.'
	String get emailAlreadyUsed => 'Un compte utilise déjà cette adresse e-mail.';

	/// fr: 'Choisissez un mot de passe plus long.'
	String get weakPassword => 'Choisissez un mot de passe plus long.';

	/// fr: 'Saisissez une adresse e-mail valide.'
	String get invalidEmail => 'Saisissez une adresse e-mail valide.';

	/// fr: 'La connexion a échoué. Réessayez dans un instant.'
	String get networkFailure => 'La connexion a échoué. Réessayez dans un instant.';

	/// fr: 'Créer votre compte'
	String get registerTitle => 'Créer votre compte';

	/// fr: 'Vos classes et vos appréciations vous suivent d’un trimestre à l’autre.'
	String get registerSubtitle => 'Vos classes et vos appréciations vous suivent d’un trimestre à l’autre.';

	/// fr: 'Bon retour'
	String get signInTitle => 'Bon retour';

	/// fr: 'Connectez-vous pour retrouver vos classes.'
	String get signInSubtitle => 'Connectez-vous pour retrouver vos classes.';

	/// fr: 'Créer mon compte'
	String get registerSubmit => 'Créer mon compte';

	/// fr: 'Déjà un compte ?'
	String get haveAccount => 'Déjà un compte ?';

	/// fr: 'Pas encore de compte ?'
	String get noAccount => 'Pas encore de compte ?';

	/// fr: 'Mot de passe oublié ?'
	String get forgotPassword => 'Mot de passe oublié ?';

	/// fr: 'Mot de passe oublié ?'
	String get forgotTitle => 'Mot de passe oublié ?';

	/// fr: 'Pas de panique. Saisissez votre adresse e‑mail : vous recevrez un lien pour en choisir un nouveau.'
	String get forgotSubtitle => 'Pas de panique. Saisissez votre adresse e‑mail : vous recevrez un lien pour en choisir un nouveau.';

	/// fr: 'Envoyer le lien'
	String get sendResetLink => 'Envoyer le lien';

	/// fr: 'Vérifiez vos e-mails'
	String get resetSentTitle => 'Vérifiez vos e-mails';

	/// fr: 'Si un compte existe pour '
	String get resetSentBefore => 'Si un compte existe pour ';

	/// fr: ', vous allez recevoir un lien pour choisir un nouveau mot de passe.'
	String get resetSentAfter => ', vous allez recevoir un lien pour choisir un nouveau mot de passe.';

	/// fr: 'Rien reçu d’ici quelques minutes ? Pensez à regarder dans les courriers indésirables.'
	String get resetSentHint => 'Rien reçu d’ici quelques minutes ? Pensez à regarder dans les courriers indésirables.';

	/// fr: 'Renvoyer l’e‑mail'
	String get resend => 'Renvoyer l’e‑mail';

	/// fr: 'Disponible dans '
	String get resendAvailableIn => 'Disponible dans ';

	/// fr: 'Retour à la connexion'
	String get backToSignIn => 'Retour à la connexion';

	/// fr: 'Vous vous en souvenez ?'
	String get rememberPassword => 'Vous vous en souvenez ?';

	/// fr: 'Trop d’essais. Patientez quelques minutes avant de réessayer.'
	String get tooManyAttempts => 'Trop d’essais. Patientez quelques minutes avant de réessayer.';
}

// Path: classes
class Translations$classes$fr {
	Translations$classes$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Mes classes'
	String get title => 'Mes classes';

	/// fr: 'Préparez votre année'
	String get noYearTitle => 'Préparez votre année';

	/// fr: 'Indiquez l’année scolaire et son découpage en trimestres ou en semestres. Vous ne le ferez qu’une fois.'
	String get noYearMessage => 'Indiquez l’année scolaire et son découpage en trimestres ou en semestres. Vous ne le ferez qu’une fois.';

	/// fr: 'Préparer l’année'
	String get noYearAction => 'Préparer l’année';

	/// fr: 'Aucune classe pour l’instant'
	String get emptyTitle => 'Aucune classe pour l’instant';

	/// fr: 'Créez votre première classe, puis ajoutez vos élèves pour commencer à dicter.'
	String get emptyMessage => 'Créez votre première classe, puis ajoutez vos élèves pour commencer à dicter.';

	/// fr: 'Créer ma première classe'
	String get firstClass => 'Créer ma première classe';

	/// fr: 'Nouvelle classe'
	String get newClass => 'Nouvelle classe';

	/// fr: 'Nom de la classe'
	String get name => 'Nom de la classe';

	/// fr: '4e B'
	String get nameHint => '4e B';

	/// fr: 'Matière (facultatif)'
	String get subject => 'Matière (facultatif)';

	/// fr: 'Français'
	String get subjectHint => 'Français';

	/// fr: 'Créer la classe'
	String get create => 'Créer la classe';

	/// fr: '4e B'
	String get boneName => '4e B';

	/// fr: 'Vos classes ne sont pas disponibles sur cette version de Voxo.'
	String get unavailable => 'Vos classes ne sont pas disponibles sur cette version de Voxo.';

	/// fr: 'Accès refusé à vos classes. Reconnectez-vous puis réessayez.'
	String get accessDenied => 'Accès refusé à vos classes. Reconnectez-vous puis réessayez.';

	/// fr: 'Reprendre là où vous en étiez'
	String get resume => 'Reprendre là où vous en étiez';

	/// fr: '{className} · {student}'
	String resumeTarget({required Object className, required Object student}) => '${className} · ${student}';

	/// fr: 'Reprendre la dictée'
	String get resumeAction => 'Reprendre la dictée';

	/// fr: '{written} / {total} appréciations'
	String count({required Object written, required Object total}) => '${written} / ${total} appréciations';

	/// fr: 'Terminée'
	String get statusDone => 'Terminée';

	/// fr: 'En cours'
	String get statusInProgress => 'En cours';

	/// fr: 'À commencer'
	String get statusNotStarted => 'À commencer';

	/// fr: 'appréciations rédigées'
	String get written => 'appréciations rédigées';

	/// fr: 'Vos classes · {count}'
	String yourClasses({required Object count}) => 'Vos classes · ${count}';

	/// fr: 'Aucun élève'
	String get noStudents => 'Aucun élève';

	/// fr: ' · '
	String get separator => ' · ';

	/// fr: 'Importer la liste'
	String get importList => 'Importer la liste';

	/// fr: 'Vide'
	String get statusEmpty => 'Vide';

	/// fr: 'Modifier la classe'
	String get editClass => 'Modifier la classe';

	/// fr: 'Enregistrer'
	String get save => 'Enregistrer';

	/// fr: 'Supprimer la classe'
	String get deleteClass => 'Supprimer la classe';
}

// Path: dictation
class Translations$dictation$fr {
	Translations$dictation$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Transcription en direct'
	String get live => 'Transcription en direct';

	/// fr: '{count} caractère'
	String character({required Object count}) => '${count} caractère';

	/// fr: '{count} caractères'
	String characters({required Object count}) => '${count} caractères';

	/// fr: '{count} / {limit} caractères'
	String charactersOfLimit({required Object count, required Object limit}) => '${count} / ${limit} caractères';

	/// fr: '{time} · En écoute…'
	String listening({required Object time}) => '${time} · En écoute…';

	/// fr: 'Recommencer'
	String get restart => 'Recommencer';

	/// fr: 'Terminer'
	String get finish => 'Terminer';

	/// fr: 'Maintenez le bouton et parlez : le texte apparaît ici.'
	String get placeholder => 'Maintenez le bouton et parlez : le texte apparaît ici.';

	/// fr: 'Voxo n’a pas accès au micro ou à la reconnaissance vocale. Autorisez-les dans Réglages › Voxo, puis réessayez.'
	String get permissionDenied => 'Voxo n’a pas accès au micro ou à la reconnaissance vocale. Autorisez-les dans Réglages › Voxo, puis réessayez.';

	/// fr: 'La reconnaissance vocale n’est pas disponible sur cet appareil.'
	String get unavailable => 'La reconnaissance vocale n’est pas disponible sur cet appareil.';

	/// fr: 'La dictée s’est interrompue. Maintenez le bouton pour continuer.'
	String get interrupted => 'La dictée s’est interrompue. Maintenez le bouton pour continuer.';

	/// fr: 'La dictée sur l’appareil n’est pas disponible. Activez la dictée en français (Réglages › Général › Clavier › Dictée), attendez la fin du téléchargement, puis réessayez. Voxo n’envoie jamais votre voix à un serveur.'
	String get onDeviceUnavailable => 'La dictée sur l’appareil n’est pas disponible. Activez la dictée en français (Réglages › Général › Clavier › Dictée), attendez la fin du téléchargement, puis réessayez. Voxo n’envoie jamais votre voix à un serveur.';

	/// fr: 'Maintenez pour dicter'
	String get hold => 'Maintenez pour dicter';

	/// fr: 'Relâchez pour arrêter'
	String get release => 'Relâchez pour arrêter';

	/// fr: 'Maintenez le bouton pour parler'
	String get holdHint => 'Maintenez le bouton pour parler';

	/// fr: 'Autorisez le micro'
	String get permissionTitle => 'Autorisez le micro';

	/// fr: 'Voxo a besoin du micro pour transformer votre voix en appréciations.'
	String get permissionMessage => 'Voxo a besoin du micro pour transformer votre voix en appréciations.';

	/// fr: 'Uniquement quand vous dictez'
	String get permissionOnlyTitle => 'Uniquement quand vous dictez';

	/// fr: 'Le micro s’active seulement pendant que vous maintenez le bouton de dictée.'
	String get permissionOnlyText => 'Le micro s’active seulement pendant que vous maintenez le bouton de dictée.';

	/// fr: 'Vous gardez la main'
	String get permissionControlTitle => 'Vous gardez la main';

	/// fr: 'Vous relisez et corrigez chaque texte avant de valider.'
	String get permissionControlText => 'Vous relisez et corrigez chaque texte avant de valider.';

	/// fr: 'Autoriser le micro'
	String get allowMicrophone => 'Autoriser le micro';

	/// fr: 'Plus tard'
	String get later => 'Plus tard';

	/// fr: 'Le micro est désactivé'
	String get microphoneOffTitle => 'Le micro est désactivé';

	/// fr: 'Pour dicter vos appréciations, réactivez-le dans les réglages de votre téléphone.'
	String get microphoneOffMessage => 'Pour dicter vos appréciations, réactivez-le dans les réglages de votre téléphone.';

	/// fr: 'Ouvrez les '
	String get stepOpenLead => 'Ouvrez les ';

	/// fr: 'Réglages'
	String get stepOpenEmphasis => 'Réglages';

	/// fr: 'Touchez '
	String get stepAppLead => 'Touchez ';

	/// fr: 'Voxo'
	String get stepAppEmphasis => 'Voxo';

	/// fr: 'Activez '
	String get stepEnableLead => 'Activez ';

	/// fr: 'Micro et Reconnaissance vocale'
	String get stepEnableIos => 'Micro et Reconnaissance vocale';

	/// fr: 'Dans Autorisations, activez '
	String get stepEnableAndroidLead => 'Dans Autorisations, activez ';

	/// fr: 'Micro'
	String get stepEnableAndroid => 'Micro';

	/// fr: 'Ouvrir les Réglages'
	String get openSettings => 'Ouvrir les Réglages';
}

// Path: export
class Translations$export$fr {
	Translations$export$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Exporter'
	String get title => 'Exporter';

	/// fr: 'Classe'
	String get classes => 'Classe';

	/// fr: '{written} / {total} rédigées'
	String written({required Object written, required Object total}) => '${written} / ${total} rédigées';

	/// fr: '1 appréciation vide'
	String get missingSingle => '1 appréciation vide';

	/// fr: '{count} appréciations vides'
	String missingSeveral({required Object count}) => '${count} appréciations vides';

	/// fr: 'Format'
	String get format => 'Format';

	/// fr: 'Excel'
	String get excel => 'Excel';

	/// fr: 'LibreOffice'
	String get libreOffice => 'LibreOffice';

	/// fr: 'Aperçu'
	String get preview => 'Aperçu';

	/// fr: 'Nom'
	String get lastName => 'Nom';

	/// fr: 'Prénom'
	String get firstName => 'Prénom';

	/// fr: 'Appréciation'
	String get appreciation => 'Appréciation';

	/// fr: 'Exporter la {name} en .{extension}'
	String exportClass({required Object name, required Object extension}) => 'Exporter la ${name} en .${extension}';

	/// fr: 'Exporter toutes les classes'
	String get exportAll => 'Exporter toutes les classes';

	/// fr: 'Appreciations_{name}_{period}'
	String fileClass({required Object name, required Object period}) => 'Appreciations_${name}_${period}';

	/// fr: 'Appreciations_{year}_{period}'
	String fileAll({required Object year, required Object period}) => 'Appreciations_${year}_${period}';

	/// fr: 'Aucune classe à exporter'
	String get noClassTitle => 'Aucune classe à exporter';

	/// fr: 'Créez une classe et ajoutez vos élèves pour pouvoir exporter leurs appréciations.'
	String get noClassMessage => 'Créez une classe et ajoutez vos élèves pour pouvoir exporter leurs appréciations.';

	/// fr: 'Le fichier n’a pas pu être partagé. Réessayez dans un instant.'
	String get shareFailure => 'Le fichier n’a pas pu être partagé. Réessayez dans un instant.';

	/// fr: 'Vos appréciations dans un tableur, prêtes à copier'
	String get subtitle => 'Vos appréciations dans un tableur, prêtes à copier';

	/// fr: 'Aucun élève'
	String get noStudents => 'Aucun élève';

	/// fr: 'vide'
	String get empty => 'vide';

	/// fr: 'T1'
	String get periodT1 => 'T1';

	/// fr: 'T2'
	String get periodT2 => 'T2';

	/// fr: 'T3'
	String get periodT3 => 'T3';

	/// fr: 'S1'
	String get periodS1 => 'S1';

	/// fr: 'S2'
	String get periodS2 => 'S2';

	/// fr: 'Le fichier n’a pas pu être créé. Réessayez dans un instant.'
	String get buildFailure => 'Le fichier n’a pas pu être créé. Réessayez dans un instant.';

	/// fr: 'Le fichier n’a pas pu être enregistré. Réessayez dans un instant.'
	String get saveFailure => 'Le fichier n’a pas pu être enregistré. Réessayez dans un instant.';

	/// fr: 'Export'
	String get readyTopTitle => 'Export';

	/// fr: 'Fermer'
	String get close => 'Fermer';

	/// fr: 'Fichier prêt !'
	String get readyTitle => 'Fichier prêt !';

	/// fr: 'Les appréciations de la '
	String get readyStartClass => 'Les appréciations de la ';

	/// fr: 'Les appréciations de '
	String get readyStartAll => 'Les appréciations de ';

	/// fr: 'toutes vos classes'
	String get readyAll => 'toutes vos classes';

	/// fr: ' ont été exportées.'
	String get readyEnd => ' ont été exportées.';

	/// fr: '1 élève'
	String get studentsSingle => '1 élève';

	/// fr: '{count} élèves'
	String studentsSeveral({required Object count}) => '${count} élèves';

	/// fr: 'aucune appréciation'
	String get appreciationsZero => 'aucune appréciation';

	/// fr: '1 appréciation'
	String get appreciationsSingle => '1 appréciation';

	/// fr: '{count} appréciations'
	String appreciationsSeveral({required Object count}) => '${count} appréciations';

	/// fr: '{students} · {appreciations} · {format}'
	String fileSummary({required Object students, required Object appreciations, required Object format}) => '${students} · ${appreciations} · ${format}';

	/// fr: 'Astuce : envoyez-vous-le par e-mail pour copier les appréciations depuis votre ordinateur.'
	String get readyTip => 'Astuce : envoyez-vous-le par e-mail pour copier les appréciations depuis votre ordinateur.';

	/// fr: 'Partager le fichier'
	String get shareFile => 'Partager le fichier';

	/// fr: 'Enregistrer dans Fichiers'
	String get saveIos => 'Enregistrer dans Fichiers';

	/// fr: 'Enregistrer sur l’appareil'
	String get saveAndroid => 'Enregistrer sur l’appareil';

	/// fr: 'Fichier enregistré'
	String get saved => 'Fichier enregistré';

	/// fr: 'Le partage a échoué'
	String get shareFailedToast => 'Le partage a échoué';

	/// fr: 'L’enregistrement a échoué'
	String get saveFailedToast => 'L’enregistrement a échoué';

	/// fr: 'Votre fichier est toujours prêt'
	String get fileStillReady => 'Votre fichier est toujours prêt';

	/// fr: 'Réessayer'
	String get retry => 'Réessayer';
}

// Path: failures
class Translations$failures$fr {
	Translations$failures$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Une erreur est survenue. Réessayez dans un instant.'
	String get unknown => 'Une erreur est survenue. Réessayez dans un instant.';
}

// Path: gallery
class Translations$gallery$fr {
	Translations$gallery$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Galerie'
	String get title => 'Galerie';

	/// fr: 'Composants du design system Voxo'
	String get subtitle => 'Composants du design system Voxo';

	/// fr: 'Couleurs'
	String get colors => 'Couleurs';

	/// fr: 'Typographie'
	String get typography => 'Typographie';

	/// fr: 'Boutons'
	String get buttons => 'Boutons';

	/// fr: 'Listes et statuts'
	String get lists => 'Listes et statuts';

	/// fr: 'Dictée'
	String get dictation => 'Dictée';

	/// fr: 'Export'
	String get export => 'Export';

	/// fr: 'Messages et chargement'
	String get feedback => 'Messages et chargement';

	/// fr: 'Mes classes'
	String get sampleHeadline => 'Mes classes';

	/// fr: 'Léa Martin'
	String get sampleTitle => 'Léa Martin';

	/// fr: 'Léa a fourni un travail sérieux ce trimestre.'
	String get sampleBody => 'Léa a fourni un travail sérieux ce trimestre.';

	/// fr: '4e B · 1er trimestre'
	String get sampleDetail => '4e B · 1er trimestre';

	/// fr: 'Exporter la 4e B en .xlsx'
	String get primaryAction => 'Exporter la 4e B en .xlsx';

	/// fr: 'Commencer'
	String get mintAction => 'Commencer';

	/// fr: 'Redicter'
	String get outlinedAction => 'Redicter';

	/// fr: 'Garder en brouillon'
	String get textAction => 'Garder en brouillon';

	/// fr: 'Supprimer définitivement'
	String get dangerAction => 'Supprimer définitivement';

	/// fr: 'Supprimer mon compte'
	String get dangerTextAction => 'Supprimer mon compte';

	/// fr: 'Dicter la suite'
	String get nextTitle => 'Dicter la suite';

	/// fr: 'Prochaine : Léa Martin'
	String get nextSubtitle => 'Prochaine : Léa Martin';

	/// fr: '1er trimestre'
	String get period => '1er trimestre';

	/// fr: 'Appréciations rédigées ce trimestre'
	String get statLabel => 'Appréciations rédigées ce trimestre';

	/// fr: 'Tous · 29'
	String get filterAll => 'Tous · 29';

	/// fr: 'À faire · 22'
	String get filterTodo => 'À faire · 22';

	/// fr: 'Rédigées · 7'
	String get filterDone => 'Rédigées · 7';

	/// fr: 'Rechercher un élève'
	String get search => 'Rechercher un élève';

	/// fr: '6e A'
	String get className => '6e A';

	/// fr: '28 / 28 appréciations'
	String get classProgress => '28 / 28 appréciations';

	/// fr: 'Terminée'
	String get classDone => 'Terminée';

	/// fr: 'En cours'
	String get inProgress => 'En cours';

	/// fr: 'À commencer'
	String get notStarted => 'À commencer';

	/// fr: 'Brouillon'
	String get draft => 'Brouillon';

	/// fr: 'Inès Benali'
	String get studentDone => 'Inès Benali';

	/// fr: 'Excellent trimestre. Inès s’investit avec sérieux.'
	String get studentDoneText => 'Excellent trimestre. Inès s’investit avec sérieux.';

	/// fr: 'Nathan Faure'
	String get studentTodo => 'Nathan Faure';

	/// fr: 'Pas encore d’appréciation'
	String get studentTodoText => 'Pas encore d’appréciation';

	/// fr: 'Dicter'
	String get dictate => 'Dicter';

	/// fr: 'Transcription en direct'
	String get live => 'Transcription en direct';

	/// fr: '212 caractères'
	String get count => '212 caractères';

	/// fr: 'Léa a fourni un travail sérieux ce trimestre. Ses productions écrites sont soignées. '
	String get confirmed => 'Léa a fourni un travail sérieux ce trimestre. Ses productions écrites sont soignées. ';

	/// fr: 'Elle doit maintenant oser participer à l’oral'
	String get pending => 'Elle doit maintenant oser participer à l’oral';

	/// fr: '00:24 · En écoute…'
	String get listening => '00:24 · En écoute…';

	/// fr: 'Recommencer'
	String get restart => 'Recommencer';

	/// fr: 'Maintenez pour dicter'
	String get hold => 'Maintenez pour dicter';

	/// fr: 'Terminer'
	String get finish => 'Terminer';

	/// fr: 'Excel'
	String get excel => 'Excel';

	/// fr: '.xlsx'
	String get excelExtension => '.xlsx';

	/// fr: 'LibreOffice'
	String get libreOffice => 'LibreOffice';

	/// fr: '.ods'
	String get libreOfficeExtension => '.ods';

	/// fr: '22 élèves n’ont pas encore d’appréciation : leur case restera vide dans le fichier.'
	String get missing => '22 élèves n’ont pas encore d’appréciation : leur case restera vide dans le fichier.';

	/// fr: 'Nom'
	String get lastName => 'Nom';

	/// fr: 'Prénom'
	String get firstName => 'Prénom';

	/// fr: 'Appréciation'
	String get appreciation => 'Appréciation';

	/// fr: 'Aucune classe'
	String get emptyTitle => 'Aucune classe';

	/// fr: 'Importez une liste d’élèves pour commencer.'
	String get emptyMessage => 'Importez une liste d’élèves pour commencer.';

	/// fr: 'Importer une liste'
	String get emptyAction => 'Importer une liste';

	/// fr: 'Nom de la classe'
	String get fieldLabel => 'Nom de la classe';

	/// fr: '4e B'
	String get fieldHint => '4e B';

	/// fr: 'Classes'
	String get classes => 'Classes';

	/// fr: 'Exporter'
	String get exports => 'Exporter';

	/// fr: 'Réglages'
	String get settings => 'Réglages';

	/// fr: 'Aperçu'
	String get preview => 'Aperçu';

	/// fr: '1 appréciation vide'
	String get emptyCount => '1 appréciation vide';

	/// fr: 'vide'
	String get emptyCell => 'vide';

	/// fr: 'Se déconnecter'
	String get actionTitle => 'Se déconnecter';

	/// fr: 'Vos données restent enregistrées'
	String get actionDetail => 'Vos données restent enregistrées';

	/// fr: 'Vous vous en souvenez ?'
	String get prompt => 'Vous vous en souvenez ?';

	/// fr: 'Uniquement quand vous dictez'
	String get featureTitle => 'Uniquement quand vous dictez';

	/// fr: 'Le micro s’active seulement pendant la dictée.'
	String get featureText => 'Le micro s’active seulement pendant la dictée.';

	/// fr: 'Ouvrez les '
	String get stepLead => 'Ouvrez les ';

	/// fr: 'Réglages'
	String get stepEmphasis => 'Réglages';

	/// fr: 'Export'
	String get closeTitle => 'Export';

	/// fr: 'Fermer'
	String get closeLabel => 'Fermer';

	/// fr: 'Supprimer la 4e A ?'
	String get confirmTitle => 'Supprimer la 4e A ?';

	/// fr: 'Les 28 élèves et leurs appréciations seront supprimés. Cette action est définitive.'
	String get confirmMessage => 'Les 28 élèves et leurs appréciations seront supprimés. Cette action est définitive.';

	/// fr: 'Supprimer la classe'
	String get confirmAction => 'Supprimer la classe';

	/// fr: 'Annuler'
	String get confirmCancel => 'Annuler';

	/// fr: 'Appréciation enregistrée'
	String get toastTitle => 'Appréciation enregistrée';

	/// fr: 'Inès Benali · 4e B'
	String get toastDetail => 'Inès Benali · 4e B';

	/// fr: 'Le partage a échoué'
	String get toastFailed => 'Le partage a échoué';

	/// fr: 'Votre fichier est toujours prêt'
	String get toastFailedDetail => 'Votre fichier est toujours prêt';

	/// fr: 'Réessayer'
	String get toastRetry => 'Réessayer';
}

// Path: onboarding
class Translations$onboarding$fr {
	Translations$onboarding$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Passer'
	String get skip => 'Passer';

	/// fr: 'ÉTAPE {number} SUR {total}'
	String stepOf({required Object number, required Object total}) => 'ÉTAPE ${number} SUR ${total}';

	/// fr: 'Dictez'
	String get dictateTitle => 'Dictez';

	/// fr: 'Parlez naturellement : Voxo transforme votre voix en appréciation, élève après élève.'
	String get dictateBody => 'Parlez naturellement : Voxo transforme votre voix en appréciation, élève après élève.';

	/// fr: 'Relisez'
	String get reviewTitle => 'Relisez';

	/// fr: 'Corrigez un mot, complétez une phrase : chaque appréciation reste entre vos mains.'
	String get reviewBody => 'Corrigez un mot, complétez une phrase : chaque appréciation reste entre vos mains.';

	/// fr: 'Exportez'
	String get exportTitle => 'Exportez';

	/// fr: 'Récupérez toute la classe dans un fichier Excel ou LibreOffice, prêt pour vos bulletins.'
	String get exportBody => 'Récupérez toute la classe dans un fichier Excel ou LibreOffice, prêt pour vos bulletins.';

	/// fr: 'Suivant'
	String get next => 'Suivant';

	/// fr: 'Créer mon compte'
	String get createAccount => 'Créer mon compte';

	/// fr: 'Déjà un compte ?'
	String get haveAccount => 'Déjà un compte ?';

	/// fr: 'Se connecter'
	String get signIn => 'Se connecter';
}

// Path: rosterImport
class Translations$rosterImport$fr {
	Translations$rosterImport$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Importer une liste'
	String get title => 'Importer une liste';

	/// fr: 'Choisir le fichier CSV'
	String get pickFile => 'Choisir le fichier CSV';

	/// fr: 'Export de la liste de la classe depuis Pronote'
	String get pickFileDetail => 'Export de la liste de la classe depuis Pronote';

	/// fr: 'Voxo garde seulement le nom des élèves et leurs aménagements (PAP, PPS…). Les autres colonnes, comme les dates de naissance ou les adresses e-mail, ne sont pas enregistrées.'
	String get howTo => 'Voxo garde seulement le nom des élèves et leurs aménagements (PAP, PPS…). Les autres colonnes, comme les dates de naissance ou les adresses e-mail, ne sont pas enregistrées.';

	/// fr: 'Aucun nouvel élève à ajouter'
	String get summaryZero => 'Aucun nouvel élève à ajouter';

	/// fr: '1 nouvel élève'
	String get summarySingle => '1 nouvel élève';

	/// fr: '{count} nouveaux élèves'
	String summarySeveral({required Object count}) => '${count} nouveaux élèves';

	/// fr: '{count} déjà dans la classe, ignorés'
	String duplicates({required Object count}) => '${count} déjà dans la classe, ignorés';

	/// fr: 'Déjà là'
	String get duplicateTag => 'Déjà là';

	/// fr: 'Ajouter 1 élève'
	String get confirmSingle => 'Ajouter 1 élève';

	/// fr: 'Ajouter {count} élèves'
	String confirmSeveral({required Object count}) => 'Ajouter ${count} élèves';

	/// fr: 'Choisir un autre fichier'
	String get restart => 'Choisir un autre fichier';

	/// fr: 'Choisissez un fichier .csv : exportez la liste de la classe depuis Pronote au format CSV.'
	String get unsupportedFormat => 'Choisissez un fichier .csv : exportez la liste de la classe depuis Pronote au format CSV.';

	/// fr: 'Le fichier n’a pas pu être lu. Exportez à nouveau la liste en CSV puis réessayez.'
	String get unreadable => 'Le fichier n’a pas pu être lu. Exportez à nouveau la liste en CSV puis réessayez.';

	/// fr: 'Aucun élève n’a été trouvé dans ce fichier.'
	String get empty => 'Aucun élève n’a été trouvé dans ce fichier.';

	/// fr: 'La colonne « Élèves » est introuvable : ce fichier ne ressemble pas à un export Pronote de la liste de la classe.'
	String get nameColumnMissing => 'La colonne « Élèves » est introuvable : ce fichier ne ressemble pas à un export Pronote de la liste de la classe.';
}

// Path: schoolYears
class Translations$schoolYears$fr {
	Translations$schoolYears$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Votre année scolaire'
	String get title => 'Votre année scolaire';

	/// fr: 'Vos classes et vos élèves seront rangés dans cette année, d’une période à l’autre.'
	String get subtitle => 'Vos classes et vos élèves seront rangés dans cette année, d’une période à l’autre.';

	/// fr: 'Année scolaire'
	String get label => 'Année scolaire';

	/// fr: '2026-2027'
	String get labelHint => '2026-2027';

	/// fr: 'Découpage de l’année'
	String get periodKind => 'Découpage de l’année';

	/// fr: 'Trimestres'
	String get trimesters => 'Trimestres';

	/// fr: '3 bulletins'
	String get trimestersDetail => '3 bulletins';

	/// fr: 'Semestres'
	String get semesters => 'Semestres';

	/// fr: '2 bulletins'
	String get semestersDetail => '2 bulletins';

	/// fr: 'Limite de caractères de l’ENT (facultatif)'
	String get characterLimit => 'Limite de caractères de l’ENT (facultatif)';

	/// fr: 'Par exemple 400'
	String get characterLimitHint => 'Par exemple 400';

	/// fr: 'Saisissez un nombre entre {minimum} et {maximum}, ou laissez vide.'
	String characterLimitError({required Object minimum, required Object maximum}) => 'Saisissez un nombre entre ${minimum} et ${maximum}, ou laissez vide.';

	/// fr: 'Commencer l’année'
	String get submit => 'Commencer l’année';

	/// fr: '1er trimestre'
	String get t1 => '1er trimestre';

	/// fr: '2e trimestre'
	String get t2 => '2e trimestre';

	/// fr: '3e trimestre'
	String get t3 => '3e trimestre';

	/// fr: '1er semestre'
	String get s1 => '1er semestre';

	/// fr: '2e semestre'
	String get s2 => '2e semestre';

	/// fr: 'Période en cours'
	String get choosePeriod => 'Période en cours';

	/// fr: 'Vos données ne sont pas disponibles sur cette version de Voxo.'
	String get unavailable => 'Vos données ne sont pas disponibles sur cette version de Voxo.';

	/// fr: 'Accès refusé à vos données. Reconnectez-vous puis réessayez.'
	String get accessDenied => 'Accès refusé à vos données. Reconnectez-vous puis réessayez.';
}

// Path: shell
class Translations$shell$fr {
	Translations$shell$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Classes'
	String get classes => 'Classes';

	/// fr: 'Exporter'
	String get export => 'Exporter';

	/// fr: 'Réglages'
	String get settings => 'Réglages';
}

// Path: students
class Translations$students$fr {
	Translations$students$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Aucun élève'
	String get zero => 'Aucun élève';

	/// fr: '1 élève'
	String get single => '1 élève';

	/// fr: '{count} élèves'
	String several({required Object count}) => '${count} élèves';

	/// fr: 'Rechercher un élève'
	String get search => 'Rechercher un élève';

	/// fr: 'Ajouter un élève'
	String get add => 'Ajouter un élève';

	/// fr: 'Modifier l’élève'
	String get edit => 'Modifier l’élève';

	/// fr: 'Nom'
	String get lastName => 'Nom';

	/// fr: 'MARTIN'
	String get lastNameHint => 'MARTIN';

	/// fr: 'Prénom'
	String get firstName => 'Prénom';

	/// fr: 'Léa'
	String get firstNameHint => 'Léa';

	/// fr: 'Enregistrer'
	String get save => 'Enregistrer';

	/// fr: 'A quitté la classe'
	String get archive => 'A quitté la classe';

	/// fr: 'Remettre dans la classe'
	String get restore => 'Remettre dans la classe';

	/// fr: 'Ont quitté la classe'
	String get departed => 'Ont quitté la classe';

	/// fr: 'Parti'
	String get departedTag => 'Parti';

	/// fr: 'Ajoutez vos élèves'
	String get emptyTitle => 'Ajoutez vos élèves';

	/// fr: 'Importez la liste de la classe en une fois, ou ajoutez les élèves un par un.'
	String get emptyMessage => 'Importez la liste de la classe en une fois, ou ajoutez les élèves un par un.';

	/// fr: 'Aucun élève pour l’instant'
	String get emptySummary => 'Aucun élève pour l’instant';

	/// fr: 'Fichier CSV exporté de Pronote · noms et prénoms'
	String get importHint => 'Fichier CSV exporté de Pronote · noms et prénoms';

	/// fr: 'Aucun élève ne correspond à « {query} ».'
	String noMatch({required Object query}) => 'Aucun élève ne correspond à « ${query} ».';

	/// fr: 'Classe introuvable'
	String get missingTitle => 'Classe introuvable';

	/// fr: 'Cette classe n’existe plus.'
	String get missingMessage => 'Cette classe n’existe plus.';

	/// fr: 'Prénom Nom'
	String get boneName => 'Prénom Nom';

	/// fr: 'Vos élèves ne sont pas disponibles sur cette version de Voxo.'
	String get unavailable => 'Vos élèves ne sont pas disponibles sur cette version de Voxo.';

	/// fr: 'Accès refusé à vos élèves. Reconnectez-vous puis réessayez.'
	String get accessDenied => 'Accès refusé à vos élèves. Reconnectez-vous puis réessayez.';

	/// fr: 'Aménagements (facultatif)'
	String get accommodations => 'Aménagements (facultatif)';

	/// fr: 'PAP, PPS avec AESH…'
	String get accommodationsHint => 'PAP, PPS avec AESH…';

	/// fr: '0 appréciation rédigée'
	String get writtenZero => '0 appréciation rédigée';

	/// fr: '1 appréciation rédigée'
	String get writtenSingle => '1 appréciation rédigée';

	/// fr: '{count} appréciations rédigées'
	String writtenSeveral({required Object count}) => '${count} appréciations rédigées';

	/// fr: '{students} · {written}'
	String summary({required Object students, required Object written}) => '${students} · ${written}';

	/// fr: 'Tous · {count}'
	String filterAll({required Object count}) => 'Tous · ${count}';

	/// fr: 'À faire · {count}'
	String filterTodo({required Object count}) => 'À faire · ${count}';

	/// fr: 'Rédigées · {count}'
	String filterWritten({required Object count}) => 'Rédigées · ${count}';

	/// fr: 'Aucun élève dans cette liste.'
	String get filterEmpty => 'Aucun élève dans cette liste.';

	/// fr: 'Brouillon'
	String get draftTag => 'Brouillon';

	/// fr: 'Dicter la suite'
	String get dictateNext => 'Dicter la suite';

	/// fr: 'Prochaine : {name}'
	String nextStudent({required Object name}) => 'Prochaine : ${name}';

	/// fr: 'Relire la classe'
	String get reviewClass => 'Relire la classe';

	/// fr: 'Toutes les appréciations sont rédigées'
	String get allWritten => 'Toutes les appréciations sont rédigées';

	/// fr: 'Exporter la classe'
	String get export => 'Exporter la classe';

	/// fr: 'Dicter l’appréciation de {name}'
	String dictate({required Object name}) => 'Dicter l’appréciation de ${name}';

	/// fr: 'Importer une liste'
	String get importList => 'Importer une liste';

	/// fr: 'À rédiger'
	String get toWrite => 'À rédiger';

	/// fr: 'Rédigée'
	String get writtenTag => 'Rédigée';

	/// fr: 'Supprimer l’élève'
	String get delete => 'Supprimer l’élève';

	/// fr: 'Supprimer {name} ?'
	String deleteTitle({required Object name}) => 'Supprimer ${name} ?';

	/// fr: 'L’élève et ses appréciations de toutes les périodes seront supprimés. Cette action est définitive. Si l’élève est parti en cours d’année, « A quitté la classe » garde ses appréciations.'
	String get deleteMessage => 'L’élève et ses appréciations de toutes les périodes seront supprimés. Cette action est définitive. Si l’élève est parti en cours d’année, « A quitté la classe » garde ses appréciations.';

	/// fr: 'Supprimer l’élève'
	String get deleteConfirm => 'Supprimer l’élève';

	/// fr: 'Annuler'
	String get cancel => 'Annuler';

	/// fr: 'Supprimer la classe'
	String get deleteClass => 'Supprimer la classe';

	/// fr: 'Supprimer la {name} ?'
	String deleteClassTitle({required Object name}) => 'Supprimer la ${name} ?';

	/// fr: 'La classe, ses élèves et toutes leurs appréciations seront supprimés. Cette action est définitive.'
	String get deleteClassMessage => 'La classe, ses élèves et toutes leurs appréciations seront supprimés. Cette action est définitive.';

	/// fr: 'Supprimer la classe'
	String get deleteClassConfirm => 'Supprimer la classe';
}

// Path: welcome
class Translations$welcome$fr {
	Translations$welcome$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Voxo'
	String get appName => 'Voxo';

	/// fr: 'Les appréciations des bulletins à la voix.'
	String get tagline => 'Les appréciations des bulletins à la voix.';

	/// fr: 'Vos appréciations, à voix haute.'
	String get title => 'Vos appréciations,\nà voix haute.';

	/// fr: 'Dictez, relisez, exportez : les bulletins de toute la classe, sans taper une ligne.'
	String get body => 'Dictez, relisez, exportez : les bulletins de toute la classe, sans taper une ligne.';

	/// fr: 'Commencer'
	String get start => 'Commencer';

	/// fr: 'J’ai déjà un compte'
	String get haveAccount => 'J’ai déjà un compte';
}

/// The flat map containing all translations for locale <fr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'account.title' => 'Mon compte',
			'account.signOut' => 'Se déconnecter',
			'account.noName' => 'Professeur',
			'account.deleteTitle' => 'Supprimer mon compte',
			'account.deleteExplanation' => 'Vos années, classes, élèves et appréciations seront effacés définitivement, puis votre compte.',
			'account.deleteWarning' => 'Cette action est irréversible. Exportez vos classes avant si vous voulez garder vos appréciations.',
			'account.password' => 'Mot de passe',
			'account.passwordHint' => 'Saisissez votre mot de passe pour confirmer',
			'account.deleteConfirm' => 'Supprimer définitivement',
			'account.cancel' => 'Annuler',
			'account.deletionFailure' => 'La suppression n’a pas abouti. Vérifiez votre connexion puis réessayez : vos données restantes seront effacées.',
			'account.session' => 'Session',
			'account.signOutDetail' => 'Vos données restent enregistrées',
			'account.dangerZone' => 'Zone sensible',
			'account.deleteDetail' => 'Classes et appréciations effacées définitivement',
			'account.version' => ({required Object version}) => 'Voxo · version ${version}',
			'appreciations.previous' => 'Élève précédent',
			'appreciations.next' => 'Élève suivant',
			'appreciations.caption' => ({required Object schoolClass, required Object period}) => '${schoolClass} · ${period}',
			'appreciations.label' => 'Appréciation',
			'appreciations.hint' => 'Dictez l’appréciation ou écrivez-la ici.',
			'appreciations.dictate' => 'Dicter l’appréciation',
			'appreciations.redictate' => 'Redicter',
			'appreciations.complete' => 'Compléter',
			'appreciations.validate' => 'Valider et continuer',
			'appreciations.validateLast' => 'Valider',
			'appreciations.nextStudent' => ({required Object name}) => 'Suivant : ${name}',
			'appreciations.lastStudent' => 'Dernier élève de la classe',
			'appreciations.statusDone' => 'Rédigée',
			'appreciations.statusDraft' => 'Brouillon',
			'appreciations.overLimit' => ({required Object count}) => '${count} caractères de trop pour l’ENT.',
			'appreciations.missingTitle' => 'Élève introuvable',
			'appreciations.missingMessage' => 'Cet élève ou sa classe n’existe plus.',
			'appreciations.unavailable' => 'Les appréciations ne sont pas disponibles sur cette version de Voxo.',
			'appreciations.accessDenied' => 'Accès refusé aux appréciations. Reconnectez-vous puis réessayez.',
			'appreciations.copy' => 'Copier',
			'appreciations.copied' => 'Appréciation copiée',
			'appreciations.studentPosition' => ({required Object index, required Object total}) => 'Élève ${index} sur ${total}',
			'appreciations.skip' => 'Passer cet élève pour l’instant',
			'appreciations.close' => 'Fermer',
			'appreciations.completedTitle' => 'Classe terminée !',
			'appreciations.completedStart' => 'Les ',
			'appreciations.completedCount' => ({required Object count}) => '${count} appréciations',
			'appreciations.completedStartSingle' => 'L’',
			'appreciations.completedCountSingle' => 'appréciation',
			'appreciations.completedOf' => ' de la ',
			'appreciations.completedEnd' => ' sont rédigées. Il ne reste plus qu’à les exporter.',
			'appreciations.completedEndSingle' => ' est rédigée. Il ne reste plus qu’à l’exporter.',
			'appreciations.completedProgress' => 'Appréciations rédigées',
			'appreciations.completedRatio' => ({required Object written, required Object total}) => '${written} / ${total}',
			'appreciations.completedExport' => ({required Object schoolClass}) => 'Exporter la ${schoolClass}',
			'appreciations.completedBack' => 'Retour à mes classes',
			'appreciations.copiedDetail' => 'Collez-la dans l’ENT',
			'appreciations.savedToast' => 'Appréciation enregistrée',
			'appreciations.savedToastDetail' => ({required Object name, required Object schoolClass}) => '${name} · ${schoolClass}',
			'appreciations.draftKept' => 'Brouillon gardé',
			'appreciations.draftKeptDetail' => 'Vous pourrez y revenir plus tard',
			'auth.signIn' => 'Se connecter',
			'auth.register' => 'Créer un compte',
			'auth.name' => 'Nom',
			'auth.nameHint' => 'Votre prénom et votre nom',
			'auth.email' => 'Adresse e-mail',
			'auth.emailHint' => 'nom@exemple.fr',
			'auth.password' => 'Mot de passe',
			'auth.passwordHint' => 'Votre mot de passe',
			'auth.confirmPassword' => 'Confirmer le mot de passe',
			'auth.confirmPasswordHint' => 'Saisissez-le à nouveau',
			'auth.passwordMismatch' => 'Les mots de passe ne correspondent pas.',
			'auth.showPassword' => 'Afficher le mot de passe',
			'auth.hidePassword' => 'Masquer le mot de passe',
			'auth.ruleMinLength' => 'Au moins 8 caractères',
			'auth.ruleDigit' => 'Un chiffre',
			'auth.ruleUppercase' => 'Une majuscule',
			'auth.ruleSpecial' => 'Un caractère spécial',
			'auth.firebaseUnavailable' => 'La connexion n’est pas disponible sur cette version de Voxo.',
			'auth.invalidCredentials' => 'Vérifiez votre adresse e-mail et votre mot de passe.',
			'auth.emailAlreadyUsed' => 'Un compte utilise déjà cette adresse e-mail.',
			'auth.weakPassword' => 'Choisissez un mot de passe plus long.',
			'auth.invalidEmail' => 'Saisissez une adresse e-mail valide.',
			'auth.networkFailure' => 'La connexion a échoué. Réessayez dans un instant.',
			'auth.registerTitle' => 'Créer votre compte',
			'auth.registerSubtitle' => 'Vos classes et vos appréciations vous suivent d’un trimestre à l’autre.',
			'auth.signInTitle' => 'Bon retour',
			'auth.signInSubtitle' => 'Connectez-vous pour retrouver vos classes.',
			'auth.registerSubmit' => 'Créer mon compte',
			'auth.haveAccount' => 'Déjà un compte ?',
			'auth.noAccount' => 'Pas encore de compte ?',
			'auth.forgotPassword' => 'Mot de passe oublié ?',
			'auth.forgotTitle' => 'Mot de passe oublié ?',
			'auth.forgotSubtitle' => 'Pas de panique. Saisissez votre adresse e‑mail : vous recevrez un lien pour en choisir un nouveau.',
			'auth.sendResetLink' => 'Envoyer le lien',
			'auth.resetSentTitle' => 'Vérifiez vos e-mails',
			'auth.resetSentBefore' => 'Si un compte existe pour ',
			'auth.resetSentAfter' => ', vous allez recevoir un lien pour choisir un nouveau mot de passe.',
			'auth.resetSentHint' => 'Rien reçu d’ici quelques minutes ? Pensez à regarder dans les courriers indésirables.',
			'auth.resend' => 'Renvoyer l’e‑mail',
			'auth.resendAvailableIn' => 'Disponible dans ',
			'auth.backToSignIn' => 'Retour à la connexion',
			'auth.rememberPassword' => 'Vous vous en souvenez ?',
			'auth.tooManyAttempts' => 'Trop d’essais. Patientez quelques minutes avant de réessayer.',
			'classes.title' => 'Mes classes',
			'classes.noYearTitle' => 'Préparez votre année',
			'classes.noYearMessage' => 'Indiquez l’année scolaire et son découpage en trimestres ou en semestres. Vous ne le ferez qu’une fois.',
			'classes.noYearAction' => 'Préparer l’année',
			'classes.emptyTitle' => 'Aucune classe pour l’instant',
			'classes.emptyMessage' => 'Créez votre première classe, puis ajoutez vos élèves pour commencer à dicter.',
			'classes.firstClass' => 'Créer ma première classe',
			'classes.newClass' => 'Nouvelle classe',
			'classes.name' => 'Nom de la classe',
			'classes.nameHint' => '4e B',
			'classes.subject' => 'Matière (facultatif)',
			'classes.subjectHint' => 'Français',
			'classes.create' => 'Créer la classe',
			'classes.boneName' => '4e B',
			'classes.unavailable' => 'Vos classes ne sont pas disponibles sur cette version de Voxo.',
			'classes.accessDenied' => 'Accès refusé à vos classes. Reconnectez-vous puis réessayez.',
			'classes.resume' => 'Reprendre là où vous en étiez',
			'classes.resumeTarget' => ({required Object className, required Object student}) => '${className} · ${student}',
			'classes.resumeAction' => 'Reprendre la dictée',
			'classes.count' => ({required Object written, required Object total}) => '${written} / ${total} appréciations',
			'classes.statusDone' => 'Terminée',
			'classes.statusInProgress' => 'En cours',
			'classes.statusNotStarted' => 'À commencer',
			'classes.written' => 'appréciations rédigées',
			'classes.yourClasses' => ({required Object count}) => 'Vos classes · ${count}',
			'classes.noStudents' => 'Aucun élève',
			'classes.separator' => ' · ',
			'classes.importList' => 'Importer la liste',
			'classes.statusEmpty' => 'Vide',
			'classes.editClass' => 'Modifier la classe',
			'classes.save' => 'Enregistrer',
			'classes.deleteClass' => 'Supprimer la classe',
			'dictation.live' => 'Transcription en direct',
			'dictation.character' => ({required Object count}) => '${count} caractère',
			'dictation.characters' => ({required Object count}) => '${count} caractères',
			'dictation.charactersOfLimit' => ({required Object count, required Object limit}) => '${count} / ${limit} caractères',
			'dictation.listening' => ({required Object time}) => '${time} · En écoute…',
			'dictation.restart' => 'Recommencer',
			'dictation.finish' => 'Terminer',
			'dictation.placeholder' => 'Maintenez le bouton et parlez : le texte apparaît ici.',
			'dictation.permissionDenied' => 'Voxo n’a pas accès au micro ou à la reconnaissance vocale. Autorisez-les dans Réglages › Voxo, puis réessayez.',
			'dictation.unavailable' => 'La reconnaissance vocale n’est pas disponible sur cet appareil.',
			'dictation.interrupted' => 'La dictée s’est interrompue. Maintenez le bouton pour continuer.',
			'dictation.onDeviceUnavailable' => 'La dictée sur l’appareil n’est pas disponible. Activez la dictée en français (Réglages › Général › Clavier › Dictée), attendez la fin du téléchargement, puis réessayez. Voxo n’envoie jamais votre voix à un serveur.',
			'dictation.hold' => 'Maintenez pour dicter',
			'dictation.release' => 'Relâchez pour arrêter',
			'dictation.holdHint' => 'Maintenez le bouton pour parler',
			'dictation.permissionTitle' => 'Autorisez le micro',
			'dictation.permissionMessage' => 'Voxo a besoin du micro pour transformer votre voix en appréciations.',
			'dictation.permissionOnlyTitle' => 'Uniquement quand vous dictez',
			'dictation.permissionOnlyText' => 'Le micro s’active seulement pendant que vous maintenez le bouton de dictée.',
			'dictation.permissionControlTitle' => 'Vous gardez la main',
			'dictation.permissionControlText' => 'Vous relisez et corrigez chaque texte avant de valider.',
			'dictation.allowMicrophone' => 'Autoriser le micro',
			'dictation.later' => 'Plus tard',
			'dictation.microphoneOffTitle' => 'Le micro est désactivé',
			'dictation.microphoneOffMessage' => 'Pour dicter vos appréciations, réactivez-le dans les réglages de votre téléphone.',
			'dictation.stepOpenLead' => 'Ouvrez les ',
			'dictation.stepOpenEmphasis' => 'Réglages',
			'dictation.stepAppLead' => 'Touchez ',
			'dictation.stepAppEmphasis' => 'Voxo',
			'dictation.stepEnableLead' => 'Activez ',
			'dictation.stepEnableIos' => 'Micro et Reconnaissance vocale',
			'dictation.stepEnableAndroidLead' => 'Dans Autorisations, activez ',
			'dictation.stepEnableAndroid' => 'Micro',
			'dictation.openSettings' => 'Ouvrir les Réglages',
			'export.title' => 'Exporter',
			'export.classes' => 'Classe',
			'export.written' => ({required Object written, required Object total}) => '${written} / ${total} rédigées',
			'export.missingSingle' => '1 appréciation vide',
			'export.missingSeveral' => ({required Object count}) => '${count} appréciations vides',
			'export.format' => 'Format',
			'export.excel' => 'Excel',
			'export.libreOffice' => 'LibreOffice',
			'export.preview' => 'Aperçu',
			'export.lastName' => 'Nom',
			'export.firstName' => 'Prénom',
			'export.appreciation' => 'Appréciation',
			'export.exportClass' => ({required Object name, required Object extension}) => 'Exporter la ${name} en .${extension}',
			'export.exportAll' => 'Exporter toutes les classes',
			'export.fileClass' => ({required Object name, required Object period}) => 'Appreciations_${name}_${period}',
			'export.fileAll' => ({required Object year, required Object period}) => 'Appreciations_${year}_${period}',
			'export.noClassTitle' => 'Aucune classe à exporter',
			'export.noClassMessage' => 'Créez une classe et ajoutez vos élèves pour pouvoir exporter leurs appréciations.',
			'export.shareFailure' => 'Le fichier n’a pas pu être partagé. Réessayez dans un instant.',
			'export.subtitle' => 'Vos appréciations dans un tableur, prêtes à copier',
			'export.noStudents' => 'Aucun élève',
			'export.empty' => 'vide',
			'export.periodT1' => 'T1',
			'export.periodT2' => 'T2',
			'export.periodT3' => 'T3',
			'export.periodS1' => 'S1',
			'export.periodS2' => 'S2',
			'export.buildFailure' => 'Le fichier n’a pas pu être créé. Réessayez dans un instant.',
			'export.saveFailure' => 'Le fichier n’a pas pu être enregistré. Réessayez dans un instant.',
			'export.readyTopTitle' => 'Export',
			'export.close' => 'Fermer',
			'export.readyTitle' => 'Fichier prêt !',
			'export.readyStartClass' => 'Les appréciations de la ',
			'export.readyStartAll' => 'Les appréciations de ',
			'export.readyAll' => 'toutes vos classes',
			'export.readyEnd' => ' ont été exportées.',
			'export.studentsSingle' => '1 élève',
			'export.studentsSeveral' => ({required Object count}) => '${count} élèves',
			'export.appreciationsZero' => 'aucune appréciation',
			'export.appreciationsSingle' => '1 appréciation',
			'export.appreciationsSeveral' => ({required Object count}) => '${count} appréciations',
			'export.fileSummary' => ({required Object students, required Object appreciations, required Object format}) => '${students} · ${appreciations} · ${format}',
			'export.readyTip' => 'Astuce : envoyez-vous-le par e-mail pour copier les appréciations depuis votre ordinateur.',
			'export.shareFile' => 'Partager le fichier',
			'export.saveIos' => 'Enregistrer dans Fichiers',
			'export.saveAndroid' => 'Enregistrer sur l’appareil',
			'export.saved' => 'Fichier enregistré',
			'export.shareFailedToast' => 'Le partage a échoué',
			'export.saveFailedToast' => 'L’enregistrement a échoué',
			'export.fileStillReady' => 'Votre fichier est toujours prêt',
			'export.retry' => 'Réessayer',
			'failures.unknown' => 'Une erreur est survenue. Réessayez dans un instant.',
			'gallery.title' => 'Galerie',
			'gallery.subtitle' => 'Composants du design system Voxo',
			'gallery.colors' => 'Couleurs',
			'gallery.typography' => 'Typographie',
			'gallery.buttons' => 'Boutons',
			'gallery.lists' => 'Listes et statuts',
			'gallery.dictation' => 'Dictée',
			'gallery.export' => 'Export',
			'gallery.feedback' => 'Messages et chargement',
			'gallery.sampleHeadline' => 'Mes classes',
			'gallery.sampleTitle' => 'Léa Martin',
			'gallery.sampleBody' => 'Léa a fourni un travail sérieux ce trimestre.',
			'gallery.sampleDetail' => '4e B · 1er trimestre',
			'gallery.primaryAction' => 'Exporter la 4e B en .xlsx',
			'gallery.mintAction' => 'Commencer',
			'gallery.outlinedAction' => 'Redicter',
			'gallery.textAction' => 'Garder en brouillon',
			'gallery.dangerAction' => 'Supprimer définitivement',
			'gallery.dangerTextAction' => 'Supprimer mon compte',
			'gallery.nextTitle' => 'Dicter la suite',
			'gallery.nextSubtitle' => 'Prochaine : Léa Martin',
			'gallery.period' => '1er trimestre',
			'gallery.statLabel' => 'Appréciations rédigées ce trimestre',
			'gallery.filterAll' => 'Tous · 29',
			'gallery.filterTodo' => 'À faire · 22',
			'gallery.filterDone' => 'Rédigées · 7',
			'gallery.search' => 'Rechercher un élève',
			'gallery.className' => '6e A',
			'gallery.classProgress' => '28 / 28 appréciations',
			'gallery.classDone' => 'Terminée',
			'gallery.inProgress' => 'En cours',
			'gallery.notStarted' => 'À commencer',
			'gallery.draft' => 'Brouillon',
			'gallery.studentDone' => 'Inès Benali',
			'gallery.studentDoneText' => 'Excellent trimestre. Inès s’investit avec sérieux.',
			'gallery.studentTodo' => 'Nathan Faure',
			'gallery.studentTodoText' => 'Pas encore d’appréciation',
			'gallery.dictate' => 'Dicter',
			'gallery.live' => 'Transcription en direct',
			'gallery.count' => '212 caractères',
			'gallery.confirmed' => 'Léa a fourni un travail sérieux ce trimestre. Ses productions écrites sont soignées. ',
			'gallery.pending' => 'Elle doit maintenant oser participer à l’oral',
			'gallery.listening' => '00:24 · En écoute…',
			'gallery.restart' => 'Recommencer',
			'gallery.hold' => 'Maintenez pour dicter',
			'gallery.finish' => 'Terminer',
			'gallery.excel' => 'Excel',
			'gallery.excelExtension' => '.xlsx',
			'gallery.libreOffice' => 'LibreOffice',
			'gallery.libreOfficeExtension' => '.ods',
			'gallery.missing' => '22 élèves n’ont pas encore d’appréciation : leur case restera vide dans le fichier.',
			'gallery.lastName' => 'Nom',
			'gallery.firstName' => 'Prénom',
			'gallery.appreciation' => 'Appréciation',
			'gallery.emptyTitle' => 'Aucune classe',
			'gallery.emptyMessage' => 'Importez une liste d’élèves pour commencer.',
			'gallery.emptyAction' => 'Importer une liste',
			'gallery.fieldLabel' => 'Nom de la classe',
			'gallery.fieldHint' => '4e B',
			'gallery.classes' => 'Classes',
			'gallery.exports' => 'Exporter',
			'gallery.settings' => 'Réglages',
			'gallery.preview' => 'Aperçu',
			'gallery.emptyCount' => '1 appréciation vide',
			'gallery.emptyCell' => 'vide',
			'gallery.actionTitle' => 'Se déconnecter',
			'gallery.actionDetail' => 'Vos données restent enregistrées',
			'gallery.prompt' => 'Vous vous en souvenez ?',
			'gallery.featureTitle' => 'Uniquement quand vous dictez',
			'gallery.featureText' => 'Le micro s’active seulement pendant la dictée.',
			'gallery.stepLead' => 'Ouvrez les ',
			'gallery.stepEmphasis' => 'Réglages',
			'gallery.closeTitle' => 'Export',
			'gallery.closeLabel' => 'Fermer',
			'gallery.confirmTitle' => 'Supprimer la 4e A ?',
			'gallery.confirmMessage' => 'Les 28 élèves et leurs appréciations seront supprimés. Cette action est définitive.',
			'gallery.confirmAction' => 'Supprimer la classe',
			'gallery.confirmCancel' => 'Annuler',
			'gallery.toastTitle' => 'Appréciation enregistrée',
			'gallery.toastDetail' => 'Inès Benali · 4e B',
			'gallery.toastFailed' => 'Le partage a échoué',
			'gallery.toastFailedDetail' => 'Votre fichier est toujours prêt',
			'gallery.toastRetry' => 'Réessayer',
			'onboarding.skip' => 'Passer',
			'onboarding.stepOf' => ({required Object number, required Object total}) => 'ÉTAPE ${number} SUR ${total}',
			'onboarding.dictateTitle' => 'Dictez',
			'onboarding.dictateBody' => 'Parlez naturellement : Voxo transforme votre voix en appréciation, élève après élève.',
			'onboarding.reviewTitle' => 'Relisez',
			'onboarding.reviewBody' => 'Corrigez un mot, complétez une phrase : chaque appréciation reste entre vos mains.',
			'onboarding.exportTitle' => 'Exportez',
			'onboarding.exportBody' => 'Récupérez toute la classe dans un fichier Excel ou LibreOffice, prêt pour vos bulletins.',
			'onboarding.next' => 'Suivant',
			'onboarding.createAccount' => 'Créer mon compte',
			'onboarding.haveAccount' => 'Déjà un compte ?',
			'onboarding.signIn' => 'Se connecter',
			'rosterImport.title' => 'Importer une liste',
			'rosterImport.pickFile' => 'Choisir le fichier CSV',
			'rosterImport.pickFileDetail' => 'Export de la liste de la classe depuis Pronote',
			'rosterImport.howTo' => 'Voxo garde seulement le nom des élèves et leurs aménagements (PAP, PPS…). Les autres colonnes, comme les dates de naissance ou les adresses e-mail, ne sont pas enregistrées.',
			'rosterImport.summaryZero' => 'Aucun nouvel élève à ajouter',
			'rosterImport.summarySingle' => '1 nouvel élève',
			'rosterImport.summarySeveral' => ({required Object count}) => '${count} nouveaux élèves',
			'rosterImport.duplicates' => ({required Object count}) => '${count} déjà dans la classe, ignorés',
			'rosterImport.duplicateTag' => 'Déjà là',
			'rosterImport.confirmSingle' => 'Ajouter 1 élève',
			'rosterImport.confirmSeveral' => ({required Object count}) => 'Ajouter ${count} élèves',
			'rosterImport.restart' => 'Choisir un autre fichier',
			'rosterImport.unsupportedFormat' => 'Choisissez un fichier .csv : exportez la liste de la classe depuis Pronote au format CSV.',
			'rosterImport.unreadable' => 'Le fichier n’a pas pu être lu. Exportez à nouveau la liste en CSV puis réessayez.',
			'rosterImport.empty' => 'Aucun élève n’a été trouvé dans ce fichier.',
			'rosterImport.nameColumnMissing' => 'La colonne « Élèves » est introuvable : ce fichier ne ressemble pas à un export Pronote de la liste de la classe.',
			'schoolYears.title' => 'Votre année scolaire',
			'schoolYears.subtitle' => 'Vos classes et vos élèves seront rangés dans cette année, d’une période à l’autre.',
			'schoolYears.label' => 'Année scolaire',
			'schoolYears.labelHint' => '2026-2027',
			'schoolYears.periodKind' => 'Découpage de l’année',
			'schoolYears.trimesters' => 'Trimestres',
			'schoolYears.trimestersDetail' => '3 bulletins',
			'schoolYears.semesters' => 'Semestres',
			'schoolYears.semestersDetail' => '2 bulletins',
			'schoolYears.characterLimit' => 'Limite de caractères de l’ENT (facultatif)',
			'schoolYears.characterLimitHint' => 'Par exemple 400',
			'schoolYears.characterLimitError' => ({required Object minimum, required Object maximum}) => 'Saisissez un nombre entre ${minimum} et ${maximum}, ou laissez vide.',
			'schoolYears.submit' => 'Commencer l’année',
			'schoolYears.t1' => '1er trimestre',
			'schoolYears.t2' => '2e trimestre',
			'schoolYears.t3' => '3e trimestre',
			'schoolYears.s1' => '1er semestre',
			'schoolYears.s2' => '2e semestre',
			'schoolYears.choosePeriod' => 'Période en cours',
			'schoolYears.unavailable' => 'Vos données ne sont pas disponibles sur cette version de Voxo.',
			'schoolYears.accessDenied' => 'Accès refusé à vos données. Reconnectez-vous puis réessayez.',
			'shell.classes' => 'Classes',
			'shell.export' => 'Exporter',
			'shell.settings' => 'Réglages',
			'students.zero' => 'Aucun élève',
			'students.single' => '1 élève',
			'students.several' => ({required Object count}) => '${count} élèves',
			'students.search' => 'Rechercher un élève',
			'students.add' => 'Ajouter un élève',
			'students.edit' => 'Modifier l’élève',
			'students.lastName' => 'Nom',
			'students.lastNameHint' => 'MARTIN',
			'students.firstName' => 'Prénom',
			'students.firstNameHint' => 'Léa',
			'students.save' => 'Enregistrer',
			'students.archive' => 'A quitté la classe',
			'students.restore' => 'Remettre dans la classe',
			'students.departed' => 'Ont quitté la classe',
			'students.departedTag' => 'Parti',
			'students.emptyTitle' => 'Ajoutez vos élèves',
			'students.emptyMessage' => 'Importez la liste de la classe en une fois, ou ajoutez les élèves un par un.',
			'students.emptySummary' => 'Aucun élève pour l’instant',
			'students.importHint' => 'Fichier CSV exporté de Pronote · noms et prénoms',
			'students.noMatch' => ({required Object query}) => 'Aucun élève ne correspond à « ${query} ».',
			'students.missingTitle' => 'Classe introuvable',
			'students.missingMessage' => 'Cette classe n’existe plus.',
			'students.boneName' => 'Prénom Nom',
			'students.unavailable' => 'Vos élèves ne sont pas disponibles sur cette version de Voxo.',
			'students.accessDenied' => 'Accès refusé à vos élèves. Reconnectez-vous puis réessayez.',
			'students.accommodations' => 'Aménagements (facultatif)',
			'students.accommodationsHint' => 'PAP, PPS avec AESH…',
			'students.writtenZero' => '0 appréciation rédigée',
			'students.writtenSingle' => '1 appréciation rédigée',
			'students.writtenSeveral' => ({required Object count}) => '${count} appréciations rédigées',
			'students.summary' => ({required Object students, required Object written}) => '${students} · ${written}',
			'students.filterAll' => ({required Object count}) => 'Tous · ${count}',
			'students.filterTodo' => ({required Object count}) => 'À faire · ${count}',
			'students.filterWritten' => ({required Object count}) => 'Rédigées · ${count}',
			'students.filterEmpty' => 'Aucun élève dans cette liste.',
			'students.draftTag' => 'Brouillon',
			'students.dictateNext' => 'Dicter la suite',
			'students.nextStudent' => ({required Object name}) => 'Prochaine : ${name}',
			'students.reviewClass' => 'Relire la classe',
			'students.allWritten' => 'Toutes les appréciations sont rédigées',
			'students.export' => 'Exporter la classe',
			'students.dictate' => ({required Object name}) => 'Dicter l’appréciation de ${name}',
			'students.importList' => 'Importer une liste',
			'students.toWrite' => 'À rédiger',
			'students.writtenTag' => 'Rédigée',
			'students.delete' => 'Supprimer l’élève',
			'students.deleteTitle' => ({required Object name}) => 'Supprimer ${name} ?',
			'students.deleteMessage' => 'L’élève et ses appréciations de toutes les périodes seront supprimés. Cette action est définitive. Si l’élève est parti en cours d’année, « A quitté la classe » garde ses appréciations.',
			'students.deleteConfirm' => 'Supprimer l’élève',
			'students.cancel' => 'Annuler',
			'students.deleteClass' => 'Supprimer la classe',
			'students.deleteClassTitle' => ({required Object name}) => 'Supprimer la ${name} ?',
			'students.deleteClassMessage' => 'La classe, ses élèves et toutes leurs appréciations seront supprimés. Cette action est définitive.',
			'students.deleteClassConfirm' => 'Supprimer la classe',
			'welcome.appName' => 'Voxo',
			'welcome.tagline' => 'Les appréciations des bulletins à la voix.',
			'welcome.title' => 'Vos appréciations,\nà voix haute.',
			'welcome.body' => 'Dictez, relisez, exportez : les bulletins de toute la classe, sans taper une ligne.',
			'welcome.start' => 'Commencer',
			'welcome.haveAccount' => 'J’ai déjà un compte',
			_ => null,
		};
	}
}
