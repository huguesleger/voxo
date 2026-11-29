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
	late final Translations$auth$fr auth = Translations$auth$fr.internal(_root);
	late final Translations$classes$fr classes = Translations$classes$fr.internal(_root);
	late final Translations$failures$fr failures = Translations$failures$fr.internal(_root);
	late final Translations$gallery$fr gallery = Translations$gallery$fr.internal(_root);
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

	/// fr: 'Mot de passe oublié'
	String get forgotTitle => 'Mot de passe oublié';

	/// fr: 'Saisissez votre adresse e-mail : vous recevrez un lien pour en choisir un nouveau.'
	String get forgotSubtitle => 'Saisissez votre adresse e-mail : vous recevrez un lien pour en choisir un nouveau.';

	/// fr: 'Envoyer le lien'
	String get sendResetLink => 'Envoyer le lien';

	/// fr: 'Vérifiez vos e-mails'
	String get resetSentTitle => 'Vérifiez vos e-mails';

	/// fr: 'Le lien arrive dans quelques instants.'
	String get resetSentSubtitle => 'Le lien arrive dans quelques instants.';

	/// fr: 'Si un compte existe pour {email}, vous allez recevoir un lien pour choisir un nouveau mot de passe. Pensez à regarder dans les courriers indésirables.'
	String resetSentMessage({required Object email}) => 'Si un compte existe pour ${email}, vous allez recevoir un lien pour choisir un nouveau mot de passe. Pensez à regarder dans les courriers indésirables.';

	/// fr: 'Retour à la connexion'
	String get backToSignIn => 'Retour à la connexion';

	/// fr: 'Vous vous en souvenez ?'
	String get rememberPassword => 'Vous vous en souvenez ?';
}

// Path: classes
class Translations$classes$fr {
	Translations$classes$fr.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Mes classes'
	String get title => 'Mes classes';

	/// fr: 'Mon compte'
	String get settings => 'Mon compte';

	/// fr: 'Aucune classe pour l’instant'
	String get emptyTitle => 'Aucune classe pour l’instant';

	/// fr: 'Vos classes apparaîtront ici. La création et l’import des listes d’élèves arrivent bientôt.'
	String get emptyMessage => 'Vos classes apparaîtront ici. La création et l’import des listes d’élèves arrivent bientôt.';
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

	/// fr: 'Mettre en pause'
	String get pause => 'Mettre en pause';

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
			'auth.forgotTitle' => 'Mot de passe oublié',
			'auth.forgotSubtitle' => 'Saisissez votre adresse e-mail : vous recevrez un lien pour en choisir un nouveau.',
			'auth.sendResetLink' => 'Envoyer le lien',
			'auth.resetSentTitle' => 'Vérifiez vos e-mails',
			'auth.resetSentSubtitle' => 'Le lien arrive dans quelques instants.',
			'auth.resetSentMessage' => ({required Object email}) => 'Si un compte existe pour ${email}, vous allez recevoir un lien pour choisir un nouveau mot de passe. Pensez à regarder dans les courriers indésirables.',
			'auth.backToSignIn' => 'Retour à la connexion',
			'auth.rememberPassword' => 'Vous vous en souvenez ?',
			'classes.title' => 'Mes classes',
			'classes.settings' => 'Mon compte',
			'classes.emptyTitle' => 'Aucune classe pour l’instant',
			'classes.emptyMessage' => 'Vos classes apparaîtront ici. La création et l’import des listes d’élèves arrivent bientôt.',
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
			'gallery.pause' => 'Mettre en pause',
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
