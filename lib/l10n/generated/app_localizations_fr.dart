// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppL10nFr extends AppL10n {
  AppL10nFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'VoceChat';

  @override
  String get appLoadingSlowTitle =>
      'Le chargement prend plus de temps que prévu';

  @override
  String get appLoadingSlowBody =>
      'Nous essayons toujours de charger l’application. Vous pouvez patienter ou réessayer. Vos comptes enregistrés ne seront pas supprimés.';

  @override
  String get appRecoveryTitle => 'Impossible d’afficher cette page';

  @override
  String get appRecoveryBody =>
      'Une erreur est survenue lors du chargement de l’interface. Réessayez. Vos comptes enregistrés ne seront pas supprimés.';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionOpen => 'Ouvrir';

  @override
  String get actionChange => 'Changer';

  @override
  String get actionContact => 'Contacter';

  @override
  String get actionEdit => 'Modifier';

  @override
  String get actionSend => 'Envoyer';

  @override
  String get actionSearch => 'Rechercher';

  @override
  String get actionMore => 'Plus';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get chatToolPin => 'Épinglé';

  @override
  String get chatActionReact => 'Ajouter une réaction';

  @override
  String get chatActionReply => 'Répondre';

  @override
  String get chatActionEdit => 'Modifier';

  @override
  String get chatActionDelete => 'Supprimer';

  @override
  String get chatEditMarker => '(modifié)';

  @override
  String chatReplyingTo(String name) {
    return 'Réponse à $name';
  }

  @override
  String get chatDeleteConfirmTitle => 'Supprimer le message ?';

  @override
  String get chatDeleteConfirmBody => 'Cette action est irréversible.';

  @override
  String get chatEditCancel => 'Annuler';

  @override
  String get chatEditSave => 'Enregistrer';

  @override
  String get chatFileDetailsTitle => 'Détails du fichier';

  @override
  String get chatFileNameLabel => 'Nom';

  @override
  String chatEditFailed(String error) {
    return 'Modification échouée : $error';
  }

  @override
  String chatDeleteFailed(String error) {
    return 'Suppression échouée : $error';
  }

  @override
  String chatReplyFailed(String error) {
    return 'Réponse échouée : $error';
  }

  @override
  String get chatReplyDeleted => 'Ce message a été supprimé.';

  @override
  String get chatReplyVoiceMessage => '[Message vocal]';

  @override
  String get chatToolSaved => 'Enregistré';

  @override
  String get chatToolMembers => 'Membres';

  @override
  String get chatToolEmpty => 'Aucun contenu pour le moment.';

  @override
  String get chatToolPinEmpty => 'Aucun message épinglé.';

  @override
  String get chatToolSavedEmpty => 'Aucun message enregistré.';

  @override
  String get chatToolMembersEmpty => 'Aucun membre.';

  @override
  String get chatToolUnpin => 'Désépingler';

  @override
  String get chatToolRemoveFav => 'Retirer';

  @override
  String get chatToolPinFail => 'Épinglage échoué';

  @override
  String get chatToolUnpinFail => 'Désépinglage échoué';

  @override
  String get chatToolSaveFail => 'Enregistrement échoué';

  @override
  String get chatToolRemoveFavFail => 'Suppression échouée';

  @override
  String get chatToolSavedAdded => 'Enregistré';

  @override
  String get chatToolPinAdded => 'Épinglé';

  @override
  String get chatToolUnpinned => 'Désépinglé';

  @override
  String get chatSearchHint => 'Rechercher des messages';

  @override
  String get chatSearchEmpty => 'Aucun message correspondant.';

  @override
  String get navChats => 'Discussions';

  @override
  String get navContacts => 'Contacts';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get navSaved => 'Enregistrés';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String get actionBack => 'Retour';

  @override
  String get actionClose => 'Fermer';

  @override
  String get memberRoleOwner => 'Propriétaire';

  @override
  String get tooltipDownload => 'Télécharger';

  @override
  String get downloadSaved => 'Saved';

  @override
  String get downloadFailed => 'Download failed';

  @override
  String get tooltipZoomIn => 'Zoomer';

  @override
  String get tooltipZoomOut => 'Dézoomer';

  @override
  String get tooltipFullscreen => 'Plein écran';

  @override
  String get tooltipExitFullscreen => 'Quitter le plein écran';

  @override
  String get tooltipShowPassword => 'Afficher le mot de passe';

  @override
  String get tooltipHidePassword => 'Masquer le mot de passe';

  @override
  String get reactionDeletedUser => 'Utilisateur supprimé';

  @override
  String reactionTooltipMany(String names, int count, String emoji) {
    return '$names et $count autres ont réagi avec $emoji';
  }

  @override
  String reactionTooltipFew(String names, String emoji) {
    return '$names a réagi avec $emoji';
  }

  @override
  String get expiredImageTitle => 'Image introuvable';

  @override
  String get expiredImageBody => 'L\'image a expiré ou a été supprimée';

  @override
  String get expiredVideoTitle => 'Vidéo introuvable';

  @override
  String get expiredVideoBody => 'La vidéo a expiré ou a été supprimée';

  @override
  String get expiredAudioTitle => 'Audio introuvable';

  @override
  String get expiredAudioBody => 'L\'audio a expiré ou a été supprimé';

  @override
  String get expiredFileTitle => 'Fichier introuvable';

  @override
  String get expiredFileBody => 'Le fichier a expiré ou a été supprimé';

  @override
  String get mediaLoadFailedRetry => 'Failed to load — tap to retry';

  @override
  String get mediaLikelyIncompatible =>
      'This device can\'t play this video format. Try downloading it instead.';

  @override
  String get featureUnavailable =>
      'Cette fonctionnalité n\'est pas encore disponible';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsGroupGeneral => 'général';

  @override
  String get settingsGroupAbout => 'à propos';

  @override
  String get settingsMyAccount => 'Mon compte';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsStorage => 'Stockage et données';

  @override
  String get settingsAbout => 'À propos';

  @override
  String get settingsLogout => 'Se déconnecter';

  @override
  String get settingsLogoutConfirmTitle => 'Se déconnecter ?';

  @override
  String get settingsLogoutConfirmContent =>
      'Vous devrez vous reconnecter pour accéder à ce serveur.';

  @override
  String get settingsDeleteAccount => 'Delete account';

  @override
  String get settingsDeleteAccountConfirmTitle => 'Delete this account?';

  @override
  String get settingsDeleteAccountConfirmContent =>
      'This permanently deletes your account from this server. This action cannot be undone.';

  @override
  String get settingsSwitchAccount => 'Switch account';

  @override
  String get accountSwitcherTitle => 'Accounts';

  @override
  String get accountSwitcherAddAccount => 'Add account';

  @override
  String get accountSwitcherLogoutAll => 'Log out';

  @override
  String get accountSwitcherRemoveConfirmTitle => 'Remove this account?';

  @override
  String get accountSwitcherRemoveConfirmBody =>
      'This removes the saved sign-in and cached messages for this account on this device.';

  @override
  String get accountSwitcherRemove => 'Remove';

  @override
  String get accountSwitcherSignedOut => 'Signed out';

  @override
  String get accountSwitcherSwitchFailed =>
      'Couldn\'t sign in to that account — please log in again.';

  @override
  String get accountEmail => 'Email';

  @override
  String get accountUsername => 'Nom d\'utilisateur';

  @override
  String get accountPassword => 'Mot de passe';

  @override
  String get accountPasswordMasked => '*********';

  @override
  String get notificationsPush => 'Notifications push';

  @override
  String get notificationsPushSubtitle =>
      'Soyez informé des nouveaux messages et des mentions.';

  @override
  String get notificationsSound => 'Sons de notification';

  @override
  String get notificationsSoundSubtitle =>
      'Jouer un son à la réception d\'un message.';

  @override
  String get notificationsMentionsOnly => 'Mentions uniquement';

  @override
  String get notificationsMentionsOnlySubtitle =>
      'Ne notifier que pour les @mentions.';

  @override
  String get appearanceTheme => 'THÈME';

  @override
  String get appearanceLight => 'Clair';

  @override
  String get appearanceSystem => 'Système par défaut';

  @override
  String get appearanceDark => 'Sombre';

  @override
  String get appearanceLanguage => 'LANGUE';

  @override
  String get languageSystem => 'Système par défaut';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageJapanese => '日本語';

  @override
  String get languageKorean => '한국어';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageRussian => 'Русский';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get storageUsage => 'Utilisation du stockage';

  @override
  String get storageAutoDownload => 'Téléchargement auto des médias';

  @override
  String get storageWifiOnly => 'Wi-Fi uniquement';

  @override
  String get storageClearCache => 'Vider le cache';

  @override
  String get storageClearCacheConfirmTitle => 'Vider le cache ?';

  @override
  String get storageClearCacheConfirmBody =>
      'Cela supprime les messages et images mis en cache localement. Ils seront retéléchargés si nécessaire.';

  @override
  String get storageClearCacheConfirm => 'Vider';

  @override
  String get storageCacheCleared => 'Cache vidé';

  @override
  String get aboutAppVersion => 'Version de l\'application';

  @override
  String get aboutServerVersion => 'Version du serveur';

  @override
  String get aboutWebsite => 'Site web';

  @override
  String get aboutReportBug => 'Signaler un bug';

  @override
  String get aboutReportBugSubtitle => 'Aidez-nous à améliorer VoceChat.';

  @override
  String get loginWelcomeBack => 'Bon retour';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginEmailRequired => 'L\'email est requis';

  @override
  String get loginEmailInvalid => 'Saisissez une adresse email valide';

  @override
  String get loginPassword => 'Mot de passe';

  @override
  String get loginPasswordRequired => 'Le mot de passe est requis';

  @override
  String get loginPasswordTooShort =>
      'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get loginForgotPassword => 'Mot de passe oublié ?';

  @override
  String get loginRememberMe => 'Se souvenir du mot de passe';

  @override
  String get loginSignIn => 'Se connecter';

  @override
  String get loginMagicLink => 'Utiliser un lien magique';

  @override
  String get loginPasskey => 'Se connecter avec une clé d\'accès';

  @override
  String get loginSwitchServer => 'Changer de serveur';

  @override
  String get loginNoAccount => 'Vous n\'avez pas de compte ? ';

  @override
  String get loginSignUp => 'S\'inscrire';

  @override
  String get loginErrorInvalidCredentials => 'Email ou mot de passe incorrect';

  @override
  String get loginErrorAccountFrozen =>
      'Ce compte a été gelé. Contactez votre administrateur.';

  @override
  String get loginErrorNotInvited =>
      'Aucun compte associé trouvé. Demandez un lien d\'invitation à un administrateur.';

  @override
  String get loginErrorMethodNotSupported =>
      'Cette méthode de connexion n\'est pas prise en charge par le serveur.';

  @override
  String get loginErrorCannotReachServer =>
      'Impossible d\'atteindre le serveur. Vérifiez votre réseau ou l\'URL du serveur.';

  @override
  String get registerTitle => 'Créer un compte';

  @override
  String get registerHeader => 'Rejoignez la conversation';

  @override
  String get registerSubtitle => 'Renseignez vos informations pour commencer.';

  @override
  String get registerName => 'Nom complet';

  @override
  String get registerNameRequired => 'Le nom est requis';

  @override
  String get registerNameTooShort =>
      'Le nom doit contenir au moins 2 caractères';

  @override
  String get registerEmailRequired => 'L\'email est requis';

  @override
  String get registerEmailInvalid => 'Saisissez un email valide';

  @override
  String get registerPasswordRequired => 'Le mot de passe est requis';

  @override
  String get registerPasswordTooShort => 'Au moins 6 caractères requis';

  @override
  String get registerConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get registerConfirmRequired => 'Veuillez confirmer votre mot de passe';

  @override
  String get registerConfirmMismatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get registerCreate => 'Créer un compte';

  @override
  String get registerMagicLink => 'Envoyer un lien d\'invitation à la place';

  @override
  String get registerEmailFirst => 'Veuillez d\'abord saisir votre email';

  @override
  String get registerInvitationSent => 'Lien d\'invitation envoyé';

  @override
  String get registerHaveAccount => 'Vous avez déjà un compte ? ';

  @override
  String get registerInviteRequiresEmailConfirmation =>
      'This server requires email confirmation for invited signups, which isn\'t supported yet. Please ask your admin for help.';

  @override
  String get serverPickerTitle => 'Sélectionner un serveur';

  @override
  String get serverPickerEmptyTitle => 'Connectez-vous à un serveur VoceChat';

  @override
  String get serverPickerEmptySubtitle =>
      'Ajoutez un serveur pour commencer à discuter avec votre équipe.';

  @override
  String get serverPickerAddFirst => 'Ajouter votre premier serveur';

  @override
  String get serverPickerAdd => 'Ajouter un serveur';

  @override
  String get serverPickerContinue => 'Continuer';

  @override
  String get serverPickerUseInviteLink => 'Use invitation link';

  @override
  String get serverAddTitle => 'Ajouter un serveur';

  @override
  String get serverUrl => 'URL du serveur';

  @override
  String get serverUrlHint => 'https://chat.example.com';

  @override
  String get serverUrlRequired => 'L\'URL est requise';

  @override
  String get serverUrlMustHttps => 'Doit commencer par http:// ou https://';

  @override
  String get serverTesting => 'Test en cours…';

  @override
  String get serverTestConnection => 'Tester la connexion';

  @override
  String get serverTestSuccess => 'Connexion réussie';

  @override
  String get serverTestFailed => 'Impossible de se connecter au serveur';

  @override
  String get serverSave => 'Enregistrer et continuer';

  @override
  String get inviteLinkSheetTitle => 'Join with invitation link';

  @override
  String get inviteLinkHint => 'Paste your invitation link here';

  @override
  String get inviteLinkRequired => 'Please paste an invitation link';

  @override
  String get inviteLinkPasteFromClipboard => 'Paste from clipboard';

  @override
  String get inviteLinkInvalid =>
      'This doesn\'t look like a valid invitation link';

  @override
  String get inviteLinkExpired =>
      'This invitation link has expired or already been used';

  @override
  String get inviteLinkCheckFailed =>
      'Couldn\'t verify the invitation link. Check your network and try again.';

  @override
  String get inviteLinkContinue => 'Continue';

  @override
  String get chatListSearch => 'Rechercher...';

  @override
  String get chatListNewChat => 'Nouvelle discussion';

  @override
  String get chatListLoading => 'Chargement des discussions…';

  @override
  String get chatListUpdating => 'Mise à jour…';

  @override
  String get chatListEmpty => 'Aucune conversation pour le moment';

  @override
  String chatListNoResults(String query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String get chatListSelectTitle => 'Sélectionnez une conversation';

  @override
  String get chatListSelectSubtitle =>
      'Choisissez une discussion dans le panneau de gauche pour envoyer un message';

  @override
  String get chatListPin => 'Épingler en haut';

  @override
  String get chatListUnpin => 'Désépingler';

  @override
  String chatListPinFailed(String error) {
    return 'Épinglage échoué : $error';
  }

  @override
  String chatListUnpinFailed(String error) {
    return 'Désépinglage échoué : $error';
  }

  @override
  String get timeJustNow => 'à l\'instant';

  @override
  String timeMinutesAgo(int count) {
    return 'il y a $count min';
  }

  @override
  String timeHoursAgo(int count) {
    return 'il y a $count h';
  }

  @override
  String timeDaysAgo(int count) {
    return 'il y a $count j';
  }

  @override
  String get contactsSearch => 'Rechercher...';

  @override
  String get contactsAdd => 'Ajouter un contact';

  @override
  String get contactsLoading => 'Chargement des contacts…';

  @override
  String get contactsEmpty => 'Aucun contact trouvé';

  @override
  String contactsSectionBot(int count) {
    return 'BOT - $count';
  }

  @override
  String contactsSectionContact(int count) {
    return 'CONTACT - $count';
  }

  @override
  String get contactsSelectTitle => 'Sélectionnez un contact';

  @override
  String get contactsSelectSubtitle =>
      'Choisissez une personne dans la liste pour voir son profil';

  @override
  String get contactsMessage => 'Message';

  @override
  String get contactsCall => 'Appeler';

  @override
  String get chatLoadingMessages => 'Chargement des messages…';

  @override
  String get chatStatusOnline => 'En ligne';

  @override
  String get chatStatusOffline => 'Hors ligne';

  @override
  String get chatGroupIntro => 'Présentez-vous à la communauté !';

  @override
  String get chatEmpty => 'Aucun message pour le moment';

  @override
  String chatSendFailed(String error) {
    return 'Envoi échoué : $error';
  }

  @override
  String chatMessagePlaceholderChannel(String name) {
    return 'Message #$name';
  }

  @override
  String chatMessagePlaceholderUser(String name) {
    return 'Message à $name';
  }

  @override
  String get chatPinned => 'épinglé';

  @override
  String get chatUnsupported => '[message non pris en charge]';

  @override
  String get chatOpenLinkFailed =>
      'Impossible d’ouvrir le lien. Réessayez ou copiez-le dans votre navigateur.';

  @override
  String get chatMarkdown => 'Markdown';

  @override
  String get chatAttach => 'Joindre';

  @override
  String get chatVoiceMessage => 'Message vocal';

  @override
  String get chatVideoMessage => 'Message vidéo';

  @override
  String get chatVoiceRecording => 'Enregistrement du message vocal';

  @override
  String get chatVoiceRecordingCancel => 'Annuler';

  @override
  String get chatVoiceRecordingSend => 'Envoyer';

  @override
  String get chatRecordingPermissionDenied =>
      'Permission refusée — activez l\'accès au micro/caméra dans les paramètres système';

  @override
  String get chatPhotoPermissionDenied =>
      'Permission denied — enable photo library access in system settings';

  @override
  String get chatAttachOpenFiles => 'Files';

  @override
  String get chatAttachCamera => 'Camera';

  @override
  String chatAttachSend(int count) {
    return 'Send ($count)';
  }

  @override
  String chatDropOverlayTitle(String name) {
    return 'Envoyer à $name';
  }

  @override
  String get chatDropOverlayHint => 'Déposez des fichiers ici pour les envoyer';

  @override
  String get chatMessageUnavailable =>
      'Ce message n’est plus disponible ou n’a pas pu être chargé.';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String chatUserFallback(int uid) {
    return 'Utilisateur $uid';
  }

  @override
  String chatGroupFallback(int gid) {
    return 'Groupe $gid';
  }

  @override
  String get previewFile => '[Fichier]';

  @override
  String get previewVoice => '[Vocal]';

  @override
  String get previewArchive => '[Archive]';

  @override
  String get previewImage => '[Image]';

  @override
  String get previewReaction => '[Réaction]';

  @override
  String errorPrefix(String message) {
    return 'Erreur : $message';
  }

  @override
  String get errorRequestFailed => 'La requête a échoué';

  @override
  String get authKickedFromOtherDevice =>
      'Déconnecté : votre compte vient de se connecter sur un autre appareil.';

  @override
  String get authAccountDeleted => 'Votre compte a été supprimé.';

  @override
  String get authSessionEnded =>
      'Votre session a expiré. Veuillez vous reconnecter.';

  @override
  String get chatListMarkRead => 'Marquer comme lu';

  @override
  String get chatListMute => 'Muet';

  @override
  String get chatListUnmute => 'Réactiver le son';

  @override
  String get chatListHide => 'Masquer';

  @override
  String get chatListLeave => 'Quitter le canal';

  @override
  String get chatListMarkReadDone => 'Marqué comme lu';

  @override
  String get chatListMuteDone => 'Muet activé';

  @override
  String get chatListUnmuteDone => 'Muet désactivé';

  @override
  String get chatListHideDone => 'Masqué';

  @override
  String get chatListLeaveDone => 'Canal quitté';

  @override
  String chatListLeaveFailed(String error) {
    return 'Échec pour quitter le canal : $error';
  }

  @override
  String chatListMuteFailed(String error) {
    return 'Échec de l\'opération : $error';
  }

  @override
  String get chatListMarkReadFailed => 'Échec du marquage comme lu';

  @override
  String get createChannelTitle => 'Nouveau canal';

  @override
  String get createChannelNameLabel => 'Nom du canal';

  @override
  String get channelPublicLabel => 'Canal public';

  @override
  String get createChannelPublicAdminOnly =>
      'Seuls les administrateurs peuvent créer des canaux publics';

  @override
  String get createChannelSubmit => 'Créer';

  @override
  String get createChannelNameRequired => 'Veuillez saisir un nom de canal';

  @override
  String get createChannelFailed => 'Échec de la création du canal';

  @override
  String get channelSettingsTitle => 'Paramètres du canal';

  @override
  String get channelUpdated => 'Canal mis à jour';

  @override
  String get avatarUpdated => 'Avatar mis à jour';

  @override
  String get channelVisibilityChanged => 'Visibilité modifiée';

  @override
  String get inviteLinkCopied => 'Lien copié';

  @override
  String get channelOverview => 'Aperçu';

  @override
  String get channelNameLabel => 'Nom';

  @override
  String get channelDescriptionLabel => 'Description';

  @override
  String get channelSaveChanges => 'Enregistrer les modifications';

  @override
  String get channelAddMember => 'Ajouter un membre';

  @override
  String get channelInviteLinkSection => 'Lien d\'invitation';

  @override
  String get channelGenerateInviteLink => 'Générer un lien d\'invitation';

  @override
  String get channelMuteLabel => 'Rendre le canal muet';

  @override
  String get channelLeaveConfirmBody =>
      'Voulez-vous vraiment quitter ce canal ?';

  @override
  String get channelDeleteTitle => 'Supprimer le canal';

  @override
  String get channelDeleteConfirmBody =>
      'Cela supprimera définitivement le canal pour tous les membres. Cette action est irréversible.';

  @override
  String get actionLeave => 'Quitter';

  @override
  String get accountEditNameTitle => 'Modifier le nom';

  @override
  String get accountNameLabel => 'Nom';

  @override
  String get accountNameUpdated => 'Nom mis à jour';

  @override
  String get accountChangePasswordTitle => 'Changer le mot de passe';

  @override
  String get accountCurrentPasswordLabel => 'Mot de passe actuel';

  @override
  String get accountNewPasswordLabel => 'Nouveau mot de passe';

  @override
  String get accountPasswordChanged => 'Mot de passe modifié';

  @override
  String get chatActionCopy => 'Copier';

  @override
  String get chatActionForward => 'Transférer';

  @override
  String get chatActionSelect => 'Sélectionner';

  @override
  String get chatCopiedToClipboard => 'Copié dans le presse-papiers';

  @override
  String get chatForwardedMessagePreview => '[Message transféré]';

  @override
  String get chatAutoDelete1Month => '1 mois (30 jours)';

  @override
  String get chatAutoDeleteWholeChannel => 'Tout le canal';

  @override
  String get chatAutoDeleteChannelDescription =>
      'Supprimer les nouveaux messages de tous après le délai choisi.';

  @override
  String get chatAutoDeletePersonalDescription =>
      'Supprimer uniquement mes messages après le délai choisi.';

  @override
  String get chatAutoDeletePolicyDescription =>
      'La limite du canal s’applique à tous. Le réglage personnel peut supprimer vos messages plus tôt. Les messages existants conservent leur échéance.';

  @override
  String get chatAutoDeleteUnsupported =>
      'Le serveur ne prend pas en charge cette option. Mettez le serveur à jour.';

  @override
  String get chatAutoDeleteCheckingSupport =>
      'Vérification de la compatibilité du serveur…';

  @override
  String get chatAutoDeleteTitle => 'Suppression automatique des messages';

  @override
  String chatExpiresTooltip(String duration) {
    return 'Disparaît $duration après l\'envoi';
  }

  @override
  String get chatAutoDeleteOff => 'Désactivé';

  @override
  String get chatAutoDelete5Min => '5 minutes';

  @override
  String get chatAutoDelete10Min => '10 minutes';

  @override
  String get chatAutoDelete1Hour => '1 heure';

  @override
  String get chatAutoDelete1Day => '1 jour';

  @override
  String get chatAutoDelete1Week => '1 semaine';

  @override
  String get chatAutoDeleteSaved => 'Enregistré';

  @override
  String get chatAutoDeleteSaveFailed => 'Enregistrement échoué';

  @override
  String get forwardSheetTitle => 'Transférer à...';

  @override
  String get forwardMessageSent => 'Message transféré';

  @override
  String forwardFailed(String error) {
    return 'Transfert échoué : $error';
  }

  @override
  String get forwardNoConversations => 'Aucune conversation';

  @override
  String forwardSelectedCount(int count) {
    return '$count sélectionné(s)';
  }

  @override
  String get archiveForwardedLabel => 'Message(s) transféré(s)';

  @override
  String get archiveLoadFailed => 'Échec du chargement du message transféré';

  @override
  String get archiveTapToView => 'Appuyez pour voir les détails';

  @override
  String archiveViewAll(int count) {
    return 'Voir les $count messages';
  }

  @override
  String get voiceStartCall => 'Start voice call';

  @override
  String get voiceIncomingCall => 'Incoming call';

  @override
  String get voiceCallingOut => 'Calling...';

  @override
  String get voiceMute => 'Mute';

  @override
  String get voiceUnmute => 'Unmute';

  @override
  String get voiceDeafen => 'Deafen';

  @override
  String get voiceUndeafen => 'Undeafen';

  @override
  String get voiceCameraOn => 'Turn on camera';

  @override
  String get voiceCameraOff => 'Turn off camera';

  @override
  String get voiceSwitchCamera => 'Switch camera';

  @override
  String get voiceSelectCamera => 'Select camera';

  @override
  String get voiceNoCameras => 'No cameras available';

  @override
  String voiceCameraFallback(int index) {
    return 'Camera $index';
  }

  @override
  String get voiceShareScreen => 'Share screen';

  @override
  String get voiceFullscreen => 'Fullscreen';

  @override
  String get voiceLeave => 'Leave call';

  @override
  String get voiceConnected => 'Voice connected';

  @override
  String get voiceReconnecting => 'Reconnecting...';

  @override
  String get avoDescription =>
      'Generate your Avo from a name: the same name always creates the same avatar. Customize its style, color and energy, then save it for when your camera is off.';

  @override
  String get avoNameLabel => 'Name';

  @override
  String get avoStyleLabel => 'Style';

  @override
  String get avoStyleBlob => 'Blob';

  @override
  String get avoStyleRing => 'Ring';

  @override
  String get avoStyleWave => 'Wave';

  @override
  String avoEnergy(int percent) {
    return 'Energy $percent%';
  }

  @override
  String get avoSave => 'Save';

  @override
  String get avoSaved => 'Avo saved';

  @override
  String get avoServerUnsupported =>
      'The server does not support saving Avo avatars.';

  @override
  String avoServerVersionUnsupported(String version) {
    return 'The current server (version $version) does not support saving Avo avatars.';
  }

  @override
  String avoSaveFailed(String error) {
    return 'Unable to save Avo: $error';
  }

  @override
  String get avoPreviewHint =>
      'Move over a creature, rub across its body, or click it.';

  @override
  String get avoPreviewNameLabel => 'Name (default Han)';

  @override
  String avoVoiceLevel(int percent) {
    return 'Voice level $percent%';
  }

  @override
  String get avoNextVariant => 'Next variant';

  @override
  String appUpdateTitle(String version) {
    return 'Update available: $version';
  }

  @override
  String get appUpdateRequired =>
      'Please install this required update to continue using VoceChat.';

  @override
  String get appUpdateAvailable => 'A new version of VoceChat is available.';

  @override
  String get appUpdateOpenFailed =>
      'Could not open the download link. Please try again.';

  @override
  String get appUpdateLater => 'Later';

  @override
  String get appUpdateDownload => 'Download update';

  @override
  String get appUpdateSkipVersion => 'Skip this version';

  @override
  String appUpdateEmergencySkip(int remaining) {
    return 'Skip for 1 day ($remaining left)';
  }

  @override
  String get appUpdateEmergencyHint =>
      'You can postpone a required update 3 times for emergencies. Each skip hides the reminder for 24 hours, including after restarting the app.';

  @override
  String get appUpdateSkipFailed =>
      'Could not save update preferences. Skipping is unavailable; please try again or download the update.';

  @override
  String appUpdateDownloading(int percent) {
    return 'Downloading… $percent%';
  }

  @override
  String appUpdateDownloadingUnknown(String megabytes) {
    return 'Downloading… $megabytes MB';
  }

  @override
  String get appUpdateCancelDownload => 'Cancel download';

  @override
  String get appUpdateInstall => 'Install update';

  @override
  String get appUpdateAllowInstall => 'Allow installation';

  @override
  String get appUpdateInstallPermission =>
      'Allow VoceChat to install apps in Android settings, then return to continue installation.';

  @override
  String get appUpdateInvalidApk =>
      'The downloaded file is not a valid update for this app. Check the APK download link and build number, then download again.';

  @override
  String get appUpdateInstallerOpened =>
      'Confirm installation in the Android installer. If you cancelled, tap Install update to try again.';

  @override
  String get appUpdateDownloadFailed =>
      'Download failed. Check your network and available storage, then try again.';

  @override
  String get appUpdateInstallFailed =>
      'Could not open the installer. Please try again.';

  @override
  String get authSavedSessionMissing =>
      'Your saved sign-in information could not be found. Please sign in again.';

  @override
  String get authSavedSessionRejected =>
      'The server no longer accepts your saved session. Please sign in again.';

  @override
  String get authServerChanged =>
      'This address now belongs to a different server. Please sign in again.';

  @override
  String get authRememberedReadFailed =>
      'Your saved password could not be read. You can retry or enter it manually.';

  @override
  String get authRetrySavedPassword => 'Retry saved password';

  @override
  String get authSaveFailed =>
      'Could not save your sign-in information on this device. Please try again.';

  @override
  String get backgroundTitle => 'Background message notifications';

  @override
  String get backgroundDescription =>
      'Receive messages over a persistent background connection. Enabling this turns FCM off.';

  @override
  String get backgroundActionFailed =>
      'Unable to update background settings. Please try again.';

  @override
  String get backgroundSetupRequired =>
      'Allow notifications and tap “Disable battery optimization” to review the setting before enabling.';

  @override
  String get backgroundRunning => 'Background service is running';

  @override
  String get backgroundNotRunning =>
      'Enabled, but service is not running. Return to the app to retry.';

  @override
  String get backgroundDisabled => 'Background service is off';

  @override
  String get backgroundNotificationPermission =>
      'Allow message and foreground notifications';

  @override
  String get backgroundGranted => 'Allowed';

  @override
  String get backgroundBattery => 'Disable battery optimization';

  @override
  String get backgroundBatteryDescription =>
      'Allow unrestricted battery use so the message connection can continue while the screen is off.';

  @override
  String get backgroundManufacturer => 'Autostart and background restrictions';

  @override
  String get backgroundManufacturerDescription =>
      'In your phone’s app or battery settings, allow background activity and autostart. If available, lock VoceChat in recent apps. Options vary by manufacturer.';

  @override
  String get backgroundLimitations =>
      'Uses more battery. Calls remain active; idle background work is reduced. Only the current account receives messages. Force stop, reboot, or manufacturer cleanup can interrupt the service; reopen the app to restore it. Battery and notification permissions stay unchanged when this switch is turned off.';

  @override
  String get backgroundBatteryVisited =>
      'Settings reviewed; background mode can be enabled. Some phones cannot report this accurately. Please confirm unrestricted battery use in system settings.';

  @override
  String get serverConnectionTimeout =>
      'Connection timed out. Check the server address and network, then retry.';

  @override
  String get serverConnectionFailed =>
      'Cannot connect. Check the network, server address and port.';

  @override
  String get serverCertificateError =>
      'Server certificate validation failed. Check its HTTPS certificate.';

  @override
  String get serverInvalidResponse =>
      'This address did not return valid VoceChat server information. Check the address.';

  @override
  String serverHttpError(int status) {
    return 'Server returned HTTP $status. Check the server address.';
  }

  @override
  String get serverConnecting => 'Connecting to server…';

  @override
  String get serverSettingsFailed =>
      'Could not save server settings. Please retry.';

  @override
  String get serverPreparingTimeout =>
      'Preparing sign-in timed out. Please retry.';

  @override
  String get serverUrlInvalid =>
      'Enter a complete server address, such as https://chat.example.com.';

  @override
  String get serverRemoveTitle => 'Remove server';

  @override
  String get serverRemoveBody =>
      'Remove this server from this device\'s list. Saved accounts and chat history will be kept.';

  @override
  String get serverRemoveAction => 'Remove';

  @override
  String get serverRemoveFailed => 'Could not remove the server. Please retry.';

  @override
  String get settingsAppearanceLanguage => 'Appearance & Language';

  @override
  String get settingsAccountAndStorage => 'Account, Storage & Data';

  @override
  String get accountSwitcherServersTitle => 'Servers';

  @override
  String get accountSwitcherAdd => 'Add';

  @override
  String get chatStatusSyncing => 'Syncing status…';

  @override
  String get stickerFavorites => 'Saved stickers';

  @override
  String get stickerImport => 'Import image / GIF';

  @override
  String get stickerManage => 'Manage';

  @override
  String get stickerDone => 'Done';

  @override
  String get stickerAddFromChat => 'Add to stickers';

  @override
  String get stickerEmpty => 'No saved stickers yet';

  @override
  String get stickerLocalHint =>
      'Import an image or long press a chat image. Connect the sticker service to sync across devices.';

  @override
  String get stickerAdded => 'Added to stickers';

  @override
  String get stickerAlreadySaved => 'This sticker is already saved';

  @override
  String stickerImportSummary(int added, int duplicates, int failed) {
    return 'Added $added, duplicates $duplicates, failed $failed';
  }

  @override
  String get stickerTooLarge => 'Sticker images must be 10 MB or smaller';

  @override
  String get stickerUnsupported => 'Choose a valid PNG, JPG, GIF or WebP image';

  @override
  String get stickerMissing =>
      'Sticker file is missing or damaged. Remove it and import it again.';

  @override
  String get stickerOperationFailed =>
      'Sticker operation failed. Please try again.';

  @override
  String get stickerDownloadFailed =>
      'Image download failed. Check your connection and try again.';

  @override
  String get stickerRemoveTitle => 'Remove this sticker?';

  @override
  String get stickerRemoveBody =>
      'Remove from your stickers and, when connected, the server. Chat messages are kept.';

  @override
  String get stickerSend => 'Send sticker';

  @override
  String get stickerSaving => 'Adding sticker…';

  @override
  String get chatCameraGestureHint => 'Tap for photo · Hold for video';

  @override
  String get chatCaptureFailed =>
      'Capture failed. Check the camera and try again.';

  @override
  String get chatMediaReadFailed =>
      'Could not read the selected photos or videos. Please select them again.';

  @override
  String get stickerSyncLocal => 'Local stickers · sync service not configured';

  @override
  String get stickerSyncing => 'Syncing stickers';

  @override
  String get stickerSynced => 'Synced with server';

  @override
  String get stickerSyncPending =>
      'Saved locally · tap the cloud to retry syncing';

  @override
  String get stickerSyncUnavailable =>
      'Sync unavailable · local stickers still work';

  @override
  String get searchPeopleTitle => 'Find people';

  @override
  String get searchPeopleHint => 'Name, account email or user ID';

  @override
  String get searchPeopleEmpty => 'No matching people';

  @override
  String get searchPeopleDisabled =>
      'The server has disabled user lookup. Matching known contacts are still shown.';

  @override
  String get searchPeopleUnavailable =>
      'Unable to search the server. Matching known contacts are still shown.';

  @override
  String get searchMessagesTitle => 'Search chat history';

  @override
  String get searchMessagesPrompt =>
      'Enter a keyword to search message content';

  @override
  String get searchMessagesMore => 'Search earlier messages';

  @override
  String get searchMessagesUnavailable =>
      'Some history could not be loaded. Your current results are kept; tap Retry to continue.';

  @override
  String get searchMessagesComplete =>
      'All available history has been searched';

  @override
  String get draftLabel => 'Draft';

  @override
  String get draftSaveFailed =>
      'Draft could not be saved. Please keep this chat open and try again.';

  @override
  String get stickerSort => 'Reorder';

  @override
  String get stickerSortTitle => 'Reorder stickers';

  @override
  String get stickerSortHint => 'Drag the handles to reorder';

  @override
  String get shareTitle => 'Share to vocechat';

  @override
  String get shareChooseTarget =>
      'Choose file transfer, or a conversation to review the content before sending.';

  @override
  String get shareNoConversations =>
      'No conversations available. Start a chat first, then share again.';

  @override
  String get shareImportFailed =>
      'Some shared files could not be read. Please share them again.';

  @override
  String get shareTooLarge => 'The shared files exceed the supported range.';

  @override
  String get shareTooMany =>
      'Share up to 16 files at a time. Select fewer files and try again.';

  @override
  String get shareTransferHint =>
      'Add files to file transfer, then choose a device and confirm before sending.';

  @override
  String get shareReceiveFailed =>
      'The shared content could not be received. Please share it again.';

  @override
  String get shareStaged =>
      'Shared content is ready. Review it before sending.';

  @override
  String get searchFilters => 'Filters';

  @override
  String get filterConversation => 'Conversation';

  @override
  String get filterSender => 'Sender';

  @override
  String get filterDate => 'Date range';

  @override
  String get filterKind => 'Message type';

  @override
  String get filterAll => 'All';

  @override
  String get filterText => 'Text';

  @override
  String get filterImages => 'Images';

  @override
  String get filterVideos => 'Videos';

  @override
  String get filterFiles => 'Files';

  @override
  String get filterReset => 'Reset filters';

  @override
  String get filterApply => 'Apply';

  @override
  String get filterNoDates => 'Any date';

  @override
  String get filterMediaHint =>
      'Filter media, or enter a keyword to search text and filenames.';

  @override
  String get fcmTitle => 'FCM push notifications';

  @override
  String get fcmConnecting => 'Connecting and registering this device…';

  @override
  String get fcmRegistered =>
      'Device registered. Message delivery still needs verification.';

  @override
  String get fcmStandby =>
      'FCM is off. Background message notifications are selected.';

  @override
  String get fcmDisabled => 'Message notifications are disabled.';

  @override
  String get fcmUnavailable =>
      'Unavailable. Check Google Play services and network, then retry.';

  @override
  String get fcmSignInRequired => 'Sign in to register this device.';

  @override
  String get fcmSettingsNotice =>
      'In FCM mode, sound is controlled by Android chat-notification settings and group alerts follow server mute settings. The sound and mentions-only switches above apply to keep-alive mode.';

  @override
  String get fcmDescription =>
      'Receive pushes through Google Play services. Enabling this turns background message notifications off.';

  @override
  String get fcmStatusTitle => 'FCM connection status';

  @override
  String get notificationMethodExclusive =>
      'Choose one notification method. Switching turns the other off. To stop alerts, turn off message notifications above.';

  @override
  String get fcmDisconnecting => 'Removing this device’s FCM registration…';

  @override
  String get fcmUnregisterFailed =>
      'FCM registration has not been removed. Check the VC connection and retry.';

  @override
  String get localTransferTitle => 'File transfer';

  @override
  String get localTransferQuick => 'Peer transfer';

  @override
  String get localTransferDescription =>
      'Transfer directly over your local network. Both devices need this page open. Files stay between the two devices.';

  @override
  String get localTransferMyDevice => 'This device';

  @override
  String get localTransferCopyConnection => 'Copy connection information';

  @override
  String get localTransferCopied => 'Connection information copied';

  @override
  String get localTransferAddDevice => 'Add device';

  @override
  String get localTransferConnectionHint =>
      'Paste the other device’s connection information';

  @override
  String get localTransferConnectionInvalid =>
      'Invalid connection information. Copy it from the other device’s file-transfer page.';

  @override
  String get localTransferNearby => 'Nearby devices';

  @override
  String get localTransferNearbyHint =>
      'Open File transfer on both devices and connect them to the same Wi-Fi. If discovery is blocked, add the other device using its connection information.';

  @override
  String get directConnecting => 'Connecting via Wi-Fi Direct…';

  @override
  String get directPermissionHint =>
      'Nearby device permission is needed for Wi-Fi Direct. LAN transfer is available.';

  @override
  String get directUnavailable =>
      'Wi-Fi Direct unavailable. Check Wi-Fi, Location and the other device’s transfer screen.';

  @override
  String get localTransferNoDevices => 'Looking for nearby devices…';

  @override
  String get localTransferSelected => 'Files to send';

  @override
  String get localTransferChooseFiles => 'Choose files';

  @override
  String get localTransferChooseHint =>
      'Choose up to 16 files, then tap Send beside a nearby device.';

  @override
  String get localTransferIncoming => 'Incoming transfer';

  @override
  String get localTransferCode => 'Verification code';

  @override
  String get localTransferCompareCode =>
      'Check that this code matches on both devices before accepting.';

  @override
  String get localTransferAccept => 'Accept';

  @override
  String get localTransferReject => 'Decline';

  @override
  String get localTransferReady => 'Ready';

  @override
  String get localTransferPreparing => 'Checking files…';

  @override
  String get localTransferWaiting => 'Waiting for confirmation…';

  @override
  String get localTransferSending => 'Sending…';

  @override
  String get localTransferReceiving => 'Receiving…';

  @override
  String get localTransferVerifying => 'Verifying file…';

  @override
  String get localTransferCompleted => 'Transfer complete';

  @override
  String get localTransferFailed => 'Transfer failed';

  @override
  String get localTransferCancelled => 'Transfer cancelled';

  @override
  String get localTransferRejected =>
      'The other device declined or did not confirm.';

  @override
  String get localTransferBusy => 'The other device is busy. Try again later.';

  @override
  String get localTransferIntegrityError =>
      'File verification failed. Please send it again.';

  @override
  String get localTransferFileError =>
      'Cannot read or save the file. Check storage space and choose up to 16 files.';

  @override
  String get localTransferTimeout =>
      'The connection timed out. Check that both devices are still connected.';

  @override
  String get localTransferNetworkError =>
      'Cannot connect. Check Wi-Fi, VPN local-network access, and router device isolation.';

  @override
  String get localTransferReceived => 'Received on this device';

  @override
  String get localTransferSave => 'Save as';

  @override
  String get localTransferReceivedHint =>
      'Files are stored at the locations below. Save as moves them to another folder.';

  @override
  String get localTransferStorageSettings => 'Receive settings';

  @override
  String get localTransferStorageHint =>
      'Choose separate folders for images and other files. This applies to new arrivals only; existing files stay in place.';

  @override
  String get localTransferImageFolder => 'Image folder';

  @override
  String get localTransferFileFolder => 'File folder';

  @override
  String get localTransferPrivateStorage => 'App storage';

  @override
  String get localTransferChooseFolder => 'Choose folder';

  @override
  String get localTransferResetFolder => 'Reset folder';

  @override
  String get localTransferStorageError =>
      'Cannot use this folder. Select it again and grant access.';

  @override
  String get localTransferStorageFallback =>
      'The custom folder is unavailable. Your file is safe in app storage and can be saved elsewhere.';

  @override
  String get localTransferNearbyShort =>
      'Connect to the same Wi-Fi and keep this page open on both devices.';

  @override
  String get localTransferSavedAs => 'Moved to the selected location';

  @override
  String get localTransferLeaveTitle => 'Stop this transfer?';

  @override
  String get localTransferLeaveBody =>
      'Leaving this page cancels the current transfer. You can keep the app in the background while transferring.';

  @override
  String get localTransferStopAndLeave => 'Stop and leave';

  @override
  String get livePhotoLabel => 'Live Photo';

  @override
  String get livePhotoRetry => 'Retry Live Photo';

  @override
  String get livePhotoSound => 'Toggle Live Photo sound';

  @override
  String get livePhotoPairTitle => 'Import Live Photos';

  @override
  String get livePhotoPairBody =>
      'Matching photos and MOV videos were selected. Combine each pair into one Live Photo?';

  @override
  String get livePhotoPairMerge => 'Combine';

  @override
  String get livePhotoPairSeparate => 'Keep separate';

  @override
  String get downloadInProgress => 'Téléchargement…';

  @override
  String get downloadSaving => 'Enregistrement…';

  @override
  String downloadSavedTo(String path) {
    return 'Enregistré dans $path';
  }

  @override
  String get appearanceFontSize => 'Taille du texte';

  @override
  String get appearanceFontSizeDescription =>
      'Faites glisser le curseur pour ajuster la taille du texte dans l’application. Les modifications sont enregistrées automatiquement.';

  @override
  String get appearanceFontSizePreview =>
      'Choisissez une taille confortable pour lire et discuter.';

  @override
  String appearanceFontSizeDefault(int percent) {
    return '$percent% (Par défaut)';
  }

  @override
  String appearanceFontSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get appearanceFontSizeReset => 'Rétablir par défaut';

  @override
  String get appearanceFontSizeSaveFailed =>
      'Impossible d’enregistrer la taille du texte. Réessayez.';

  @override
  String get aboutGithubProject => 'GitHub project';

  @override
  String get aboutCheckUpdates => 'Check for updates';

  @override
  String get aboutGithubUpdateSource => 'VoceChat Nostalgic · GitHub Releases';

  @override
  String get aboutNoRelease => 'No published releases yet.';

  @override
  String aboutUpToDate(String version) {
    return 'Your version is up to date. GitHub release: $version';
  }

  @override
  String get aboutUpdateCheckFailed =>
      'Could not check for updates. Check your network and try again.';

  @override
  String get aboutViewRelease => 'View on GitHub';

  @override
  String get appearanceFontFamily => 'Police';

  @override
  String get appearanceFontFamilySystem => 'Suivre la police du système';

  @override
  String get appearanceFontFamilyBundled =>
      'Police par défaut de l’application';

  @override
  String get appearanceFontFamilySaveFailed =>
      'Impossible d’enregistrer la police. Réessayez.';

  @override
  String get appearanceSystemFontUnavailable =>
      'Impossible de lire la police du téléphone. La police standard du système est utilisée.';

  @override
  String get authPasswordChanged =>
      'Votre mot de passe a été modifié. Veuillez vous reconnecter.';
}
