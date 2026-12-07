// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppL10nPt extends AppL10n {
  AppL10nPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'VoceChat';

  @override
  String get appLoadingSlowTitle =>
      'O carregamento está demorando mais que o normal';

  @override
  String get appLoadingSlowBody =>
      'Ainda estamos tentando carregar o aplicativo. Você pode continuar esperando ou tentar novamente. Suas contas salvas não serão removidas.';

  @override
  String get appRecoveryTitle => 'Não foi possível exibir esta página';

  @override
  String get appRecoveryBody =>
      'Ocorreu um erro ao carregar a interface. Tente novamente. Suas contas salvas não serão removidas.';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionOpen => 'Abrir';

  @override
  String get actionChange => 'Alterar';

  @override
  String get actionContact => 'Contato';

  @override
  String get actionEdit => 'Editar';

  @override
  String get actionSend => 'Enviar';

  @override
  String get actionSearch => 'Pesquisar';

  @override
  String get actionMore => 'Mais';

  @override
  String get actionRetry => 'Tentar novamente';

  @override
  String get chatToolPin => 'Fixado';

  @override
  String get chatActionReact => 'Adicionar reação';

  @override
  String get chatActionReply => 'Responder';

  @override
  String get chatActionEdit => 'Editar';

  @override
  String get chatActionDelete => 'Excluir';

  @override
  String get chatEditMarker => '(editado)';

  @override
  String chatReplyingTo(String name) {
    return 'Respondendo a $name';
  }

  @override
  String get chatDeleteConfirmTitle => 'Excluir mensagem?';

  @override
  String get chatDeleteConfirmBody => 'Esta ação não pode ser desfeita.';

  @override
  String get chatEditCancel => 'Cancelar';

  @override
  String get chatEditSave => 'Salvar';

  @override
  String get chatFileDetailsTitle => 'Detalhes do arquivo';

  @override
  String get chatFileNameLabel => 'Nome';

  @override
  String chatEditFailed(String error) {
    return 'Falha ao editar: $error';
  }

  @override
  String chatDeleteFailed(String error) {
    return 'Falha ao excluir: $error';
  }

  @override
  String chatReplyFailed(String error) {
    return 'Falha ao responder: $error';
  }

  @override
  String get chatReplyDeleted => 'Esta mensagem foi excluída.';

  @override
  String get chatReplyVoiceMessage => '[Mensagem de voz]';

  @override
  String get chatToolSaved => 'Salvo';

  @override
  String get chatToolMembers => 'Membros';

  @override
  String get chatToolEmpty => 'Ainda não há conteúdo.';

  @override
  String get chatToolPinEmpty => 'Nenhuma mensagem fixada.';

  @override
  String get chatToolSavedEmpty => 'Nenhuma mensagem salva.';

  @override
  String get chatToolMembersEmpty => 'Nenhum membro.';

  @override
  String get chatToolUnpin => 'Desafixar';

  @override
  String get chatToolRemoveFav => 'Remover';

  @override
  String get chatToolPinFail => 'Falha ao fixar';

  @override
  String get chatToolUnpinFail => 'Falha ao desafixar';

  @override
  String get chatToolSaveFail => 'Falha ao salvar';

  @override
  String get chatToolRemoveFavFail => 'Falha ao remover';

  @override
  String get chatToolSavedAdded => 'Salvo';

  @override
  String get chatToolPinAdded => 'Fixado';

  @override
  String get chatToolUnpinned => 'Desafixado';

  @override
  String get chatSearchHint => 'Pesquisar mensagens';

  @override
  String get chatSearchEmpty => 'Nenhuma mensagem encontrada.';

  @override
  String get navChats => 'Conversas';

  @override
  String get navContacts => 'Contatos';

  @override
  String get navSettings => 'Configurações';

  @override
  String get navSaved => 'Salvos';

  @override
  String get comingSoon => 'Em breve';

  @override
  String get actionBack => 'Voltar';

  @override
  String get actionClose => 'Fechar';

  @override
  String get memberRoleOwner => 'Proprietário';

  @override
  String get tooltipDownload => 'Baixar';

  @override
  String get downloadSaved => 'Saved';

  @override
  String get downloadFailed => 'Download failed';

  @override
  String get tooltipZoomIn => 'Aumentar zoom';

  @override
  String get tooltipZoomOut => 'Diminuir zoom';

  @override
  String get tooltipFullscreen => 'Tela cheia';

  @override
  String get tooltipExitFullscreen => 'Sair da tela cheia';

  @override
  String get tooltipShowPassword => 'Mostrar senha';

  @override
  String get tooltipHidePassword => 'Ocultar senha';

  @override
  String get reactionDeletedUser => 'Usuário excluído';

  @override
  String reactionTooltipMany(String names, int count, String emoji) {
    return '$names e mais $count pessoas reagiram com $emoji';
  }

  @override
  String reactionTooltipFew(String names, String emoji) {
    return '$names reagiu com $emoji';
  }

  @override
  String get expiredImageTitle => 'Imagem não encontrada';

  @override
  String get expiredImageBody => 'Imagem expirada ou excluída';

  @override
  String get expiredVideoTitle => 'Vídeo não encontrado';

  @override
  String get expiredVideoBody => 'Vídeo expirado ou excluído';

  @override
  String get expiredAudioTitle => 'Áudio não encontrado';

  @override
  String get expiredAudioBody => 'Áudio expirado ou excluído';

  @override
  String get expiredFileTitle => 'Arquivo não encontrado';

  @override
  String get expiredFileBody => 'Arquivo expirado ou excluído';

  @override
  String get mediaLoadFailedRetry => 'Failed to load — tap to retry';

  @override
  String get mediaLikelyIncompatible =>
      'This device can\'t play this video format. Try downloading it instead.';

  @override
  String get featureUnavailable => 'Este recurso ainda não está disponível';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsGroupGeneral => 'geral';

  @override
  String get settingsGroupAbout => 'sobre';

  @override
  String get settingsMyAccount => 'Minha conta';

  @override
  String get settingsNotifications => 'Notificações';

  @override
  String get settingsAppearance => 'Aparência';

  @override
  String get settingsStorage => 'Armazenamento e dados';

  @override
  String get settingsAbout => 'Sobre';

  @override
  String get settingsLogout => 'Sair';

  @override
  String get settingsLogoutConfirmTitle => 'Sair da conta?';

  @override
  String get settingsLogoutConfirmContent =>
      'Você precisará entrar novamente para acessar este servidor.';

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
  String get accountEmail => 'E-mail';

  @override
  String get accountUsername => 'Nome de usuário';

  @override
  String get accountPassword => 'Senha';

  @override
  String get accountPasswordMasked => '*********';

  @override
  String get notificationsPush => 'Notificações push';

  @override
  String get notificationsPushSubtitle =>
      'Receba notificações de novas mensagens e menções.';

  @override
  String get notificationsSound => 'Sons de notificação';

  @override
  String get notificationsSoundSubtitle =>
      'Reproduzir um som ao receber mensagens.';

  @override
  String get notificationsMentionsOnly => 'Somente menções';

  @override
  String get notificationsMentionsOnlySubtitle =>
      'Notificar apenas para @menções.';

  @override
  String get appearanceTheme => 'TEMA';

  @override
  String get appearanceLight => 'Claro';

  @override
  String get appearanceSystem => 'Padrão do sistema';

  @override
  String get appearanceDark => 'Escuro';

  @override
  String get appearanceLanguage => 'IDIOMA';

  @override
  String get languageSystem => 'Padrão do sistema';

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
  String get storageUsage => 'Uso de armazenamento';

  @override
  String get storageAutoDownload => 'Download automático de mídia';

  @override
  String get storageWifiOnly => 'Somente Wi-Fi';

  @override
  String get storageClearCache => 'Limpar cache';

  @override
  String get storageClearCacheConfirmTitle => 'Limpar cache?';

  @override
  String get storageClearCacheConfirmBody =>
      'Isso remove mensagens e imagens armazenadas localmente. Serão baixadas novamente quando necessário.';

  @override
  String get storageClearCacheConfirm => 'Limpar';

  @override
  String get storageCacheCleared => 'Cache limpo';

  @override
  String get aboutAppVersion => 'Versão do aplicativo';

  @override
  String get aboutServerVersion => 'Versão do servidor';

  @override
  String get aboutWebsite => 'Site';

  @override
  String get aboutReportBug => 'Reportar um problema';

  @override
  String get aboutReportBugSubtitle => 'Ajude-nos a melhorar o VoceChat.';

  @override
  String get loginWelcomeBack => 'Bem-vindo de volta';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginEmailRequired => 'O e-mail é obrigatório';

  @override
  String get loginEmailInvalid => 'Insira um endereço de e-mail válido';

  @override
  String get loginPassword => 'Senha';

  @override
  String get loginPasswordRequired => 'A senha é obrigatória';

  @override
  String get loginPasswordTooShort =>
      'A senha deve ter pelo menos 6 caracteres';

  @override
  String get loginForgotPassword => 'Esqueceu a senha?';

  @override
  String get loginRememberMe => 'Lembrar senha';

  @override
  String get loginSignIn => 'Entrar';

  @override
  String get loginMagicLink => 'Usar link mágico';

  @override
  String get loginPasskey => 'Entrar com chave de acesso';

  @override
  String get loginSwitchServer => 'Trocar servidor';

  @override
  String get loginNoAccount => 'Não tem uma conta? ';

  @override
  String get loginSignUp => 'Cadastre-se';

  @override
  String get loginErrorInvalidCredentials => 'E-mail ou senha incorretos';

  @override
  String get loginErrorAccountFrozen =>
      'Esta conta foi congelada. Contate o administrador.';

  @override
  String get loginErrorNotInvited =>
      'Nenhuma conta associada encontrada. Peça um link de convite ao administrador.';

  @override
  String get loginErrorMethodNotSupported =>
      'Este método de login não é suportado pelo servidor.';

  @override
  String get loginErrorCannotReachServer =>
      'Não foi possível conectar ao servidor. Verifique sua rede ou o endereço do servidor.';

  @override
  String get registerTitle => 'Criar conta';

  @override
  String get registerHeader => 'Junte-se à conversa';

  @override
  String get registerSubtitle => 'Preencha seus dados para começar.';

  @override
  String get registerName => 'Nome completo';

  @override
  String get registerNameRequired => 'O nome é obrigatório';

  @override
  String get registerNameTooShort => 'O nome deve ter pelo menos 2 caracteres';

  @override
  String get registerEmailRequired => 'O e-mail é obrigatório';

  @override
  String get registerEmailInvalid => 'Insira um e-mail válido';

  @override
  String get registerPasswordRequired => 'A senha é obrigatória';

  @override
  String get registerPasswordTooShort =>
      'São necessários pelo menos 6 caracteres';

  @override
  String get registerConfirmPassword => 'Confirmar senha';

  @override
  String get registerConfirmRequired => 'Confirme sua senha';

  @override
  String get registerConfirmMismatch => 'As senhas não coincidem';

  @override
  String get registerCreate => 'Criar conta';

  @override
  String get registerMagicLink => 'Enviar link de convite em vez disso';

  @override
  String get registerEmailFirst => 'Insira seu e-mail primeiro';

  @override
  String get registerInvitationSent => 'Link de convite enviado';

  @override
  String get registerHaveAccount => 'Já tem uma conta? ';

  @override
  String get registerInviteRequiresEmailConfirmation =>
      'This server requires email confirmation for invited signups, which isn\'t supported yet. Please ask your admin for help.';

  @override
  String get serverPickerTitle => 'Selecionar servidor';

  @override
  String get serverPickerEmptyTitle => 'Conecte-se a um servidor VoceChat';

  @override
  String get serverPickerEmptySubtitle =>
      'Adicione um servidor para começar a conversar com sua equipe.';

  @override
  String get serverPickerAddFirst => 'Adicione seu primeiro servidor';

  @override
  String get serverPickerAdd => 'Adicionar servidor';

  @override
  String get serverPickerContinue => 'Continuar';

  @override
  String get serverPickerUseInviteLink => 'Use invitation link';

  @override
  String get serverAddTitle => 'Adicionar servidor';

  @override
  String get serverUrl => 'URL do servidor';

  @override
  String get serverUrlHint => 'https://chat.example.com';

  @override
  String get serverUrlRequired => 'A URL é obrigatória';

  @override
  String get serverUrlMustHttps => 'Deve começar com http:// ou https://';

  @override
  String get serverTesting => 'Testando…';

  @override
  String get serverTestConnection => 'Testar conexão';

  @override
  String get serverTestSuccess => 'Conexão bem-sucedida';

  @override
  String get serverTestFailed => 'Não foi possível conectar ao servidor';

  @override
  String get serverSave => 'Salvar e continuar';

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
  String get chatListSearch => 'Pesquisar...';

  @override
  String get chatListNewChat => 'Nova conversa';

  @override
  String get chatListLoading => 'Carregando conversas…';

  @override
  String get chatListUpdating => 'Atualizando…';

  @override
  String get chatListEmpty => 'Ainda não há conversas';

  @override
  String chatListNoResults(String query) {
    return 'Nenhum resultado para \"$query\"';
  }

  @override
  String get chatListSelectTitle => 'Selecione uma conversa';

  @override
  String get chatListSelectSubtitle =>
      'Escolha uma conversa no painel à esquerda para começar a enviar mensagens';

  @override
  String get chatListPin => 'Fixar no topo';

  @override
  String get chatListUnpin => 'Desafixar';

  @override
  String chatListPinFailed(String error) {
    return 'Falha ao fixar: $error';
  }

  @override
  String chatListUnpinFailed(String error) {
    return 'Falha ao desafixar: $error';
  }

  @override
  String get timeJustNow => 'agora mesmo';

  @override
  String timeMinutesAgo(int count) {
    return 'há $count min';
  }

  @override
  String timeHoursAgo(int count) {
    return 'há $count horas';
  }

  @override
  String timeDaysAgo(int count) {
    return 'há $count dias';
  }

  @override
  String get contactsSearch => 'Pesquisar...';

  @override
  String get contactsAdd => 'Adicionar contato';

  @override
  String get contactsLoading => 'Carregando contatos…';

  @override
  String get contactsEmpty => 'Nenhum contato encontrado';

  @override
  String contactsSectionBot(int count) {
    return 'BOT - $count';
  }

  @override
  String contactsSectionContact(int count) {
    return 'CONTATO - $count';
  }

  @override
  String get contactsSelectTitle => 'Selecione um contato';

  @override
  String get contactsSelectSubtitle =>
      'Escolha alguém na lista para ver o perfil';

  @override
  String get contactsMessage => 'Mensagem';

  @override
  String get contactsCall => 'Chamada';

  @override
  String get chatLoadingMessages => 'Carregando mensagens…';

  @override
  String get chatStatusOnline => 'Online';

  @override
  String get chatStatusOffline => 'Offline';

  @override
  String get chatGroupIntro => 'Apresente-se à comunidade!';

  @override
  String get chatEmpty => 'Ainda não há mensagens';

  @override
  String chatSendFailed(String error) {
    return 'Falha ao enviar: $error';
  }

  @override
  String chatMessagePlaceholderChannel(String name) {
    return 'Mensagem para #$name';
  }

  @override
  String chatMessagePlaceholderUser(String name) {
    return 'Mensagem para $name';
  }

  @override
  String get chatPinned => 'fixado';

  @override
  String get chatUnsupported => '[mensagem não suportada]';

  @override
  String get chatOpenLinkFailed =>
      'Não foi possível abrir o link. Tente novamente ou copie-o para o navegador.';

  @override
  String get chatMarkdown => 'Markdown';

  @override
  String get chatAttach => 'Anexar';

  @override
  String get chatVoiceMessage => 'Mensagem de voz';

  @override
  String get chatVideoMessage => 'Mensagem de vídeo';

  @override
  String get chatVoiceRecording => 'Gravando mensagem de voz';

  @override
  String get chatVoiceRecordingCancel => 'Cancelar';

  @override
  String get chatVoiceRecordingSend => 'Enviar';

  @override
  String get chatRecordingPermissionDenied =>
      'Permissão negada — ative o acesso ao microfone/câmera nas configurações do sistema';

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
    return 'Enviar para $name';
  }

  @override
  String get chatDropOverlayHint => 'Solte os arquivos aqui para enviá-los';

  @override
  String get chatMessageUnavailable =>
      'Esta mensagem não está mais disponível ou não pôde ser carregada.';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String chatUserFallback(int uid) {
    return 'Usuário $uid';
  }

  @override
  String chatGroupFallback(int gid) {
    return 'Grupo $gid';
  }

  @override
  String get previewFile => '[Arquivo]';

  @override
  String get previewVoice => '[Voz]';

  @override
  String get previewArchive => '[Arquivo compactado]';

  @override
  String get previewImage => '[Imagem]';

  @override
  String get previewReaction => '[Reação]';

  @override
  String errorPrefix(String message) {
    return 'Erro: $message';
  }

  @override
  String get errorRequestFailed => 'Falha na solicitação';

  @override
  String get authKickedFromOtherDevice =>
      'Sessão encerrada: sua conta acabou de entrar em outro dispositivo.';

  @override
  String get authAccountDeleted => 'Sua conta foi excluída.';

  @override
  String get authSessionEnded =>
      'Sua sessão foi encerrada. Faça login novamente.';

  @override
  String get chatListMarkRead => 'Marcar como lida';

  @override
  String get chatListMute => 'Silenciar';

  @override
  String get chatListUnmute => 'Reativar som';

  @override
  String get chatListHide => 'Ocultar';

  @override
  String get chatListLeave => 'Sair do canal';

  @override
  String get chatListMarkReadDone => 'Marcado como lida';

  @override
  String get chatListMuteDone => 'Silenciado';

  @override
  String get chatListUnmuteDone => 'Som reativado';

  @override
  String get chatListHideDone => 'Ocultado';

  @override
  String get chatListLeaveDone => 'Você saiu do canal';

  @override
  String chatListLeaveFailed(String error) {
    return 'Falha ao sair: $error';
  }

  @override
  String chatListMuteFailed(String error) {
    return 'Falha ao silenciar: $error';
  }

  @override
  String get chatListMarkReadFailed => 'Falha ao marcar como lida';

  @override
  String get createChannelTitle => 'Novo canal';

  @override
  String get createChannelNameLabel => 'Nome do canal';

  @override
  String get channelPublicLabel => 'Canal público';

  @override
  String get createChannelPublicAdminOnly =>
      'Somente administradores podem criar canais públicos';

  @override
  String get createChannelSubmit => 'Criar';

  @override
  String get createChannelNameRequired => 'Informe um nome para o canal';

  @override
  String get createChannelFailed => 'Falha ao criar o canal';

  @override
  String get channelSettingsTitle => 'Configurações do canal';

  @override
  String get channelUpdated => 'Canal atualizado';

  @override
  String get avatarUpdated => 'Avatar atualizado';

  @override
  String get channelVisibilityChanged => 'Visibilidade alterada';

  @override
  String get inviteLinkCopied => 'Link copiado';

  @override
  String get channelOverview => 'Visão geral';

  @override
  String get channelNameLabel => 'Nome';

  @override
  String get channelDescriptionLabel => 'Descrição';

  @override
  String get channelSaveChanges => 'Salvar alterações';

  @override
  String get channelAddMember => 'Adicionar membro';

  @override
  String get channelInviteLinkSection => 'Link de convite';

  @override
  String get channelGenerateInviteLink => 'Gerar link de convite';

  @override
  String get channelMuteLabel => 'Silenciar canal';

  @override
  String get channelLeaveConfirmBody =>
      'Tem certeza de que deseja sair deste canal?';

  @override
  String get channelDeleteTitle => 'Excluir canal';

  @override
  String get channelDeleteConfirmBody =>
      'Isso excluirá permanentemente o canal para todos os membros. Esta ação não pode ser desfeita.';

  @override
  String get actionLeave => 'Sair';

  @override
  String get accountEditNameTitle => 'Editar nome';

  @override
  String get accountNameLabel => 'Nome';

  @override
  String get accountNameUpdated => 'Nome atualizado';

  @override
  String get accountChangePasswordTitle => 'Alterar senha';

  @override
  String get accountCurrentPasswordLabel => 'Senha atual';

  @override
  String get accountNewPasswordLabel => 'Nova senha';

  @override
  String get accountPasswordChanged => 'Senha alterada';

  @override
  String get chatActionCopy => 'Copiar';

  @override
  String get chatActionForward => 'Encaminhar';

  @override
  String get chatActionSelect => 'Selecionar';

  @override
  String get chatCopiedToClipboard => 'Copiado para a área de transferência';

  @override
  String get chatForwardedMessagePreview => '[Mensagem encaminhada]';

  @override
  String get chatAutoDelete1Month => '1 mês (30 dias)';

  @override
  String get chatAutoDeleteWholeChannel => 'Canal inteiro';

  @override
  String get chatAutoDeleteChannelDescription =>
      'Excluir automaticamente as novas mensagens de todos após o tempo selecionado.';

  @override
  String get chatAutoDeletePersonalDescription =>
      'Excluir apenas minhas mensagens após o tempo selecionado.';

  @override
  String get chatAutoDeletePolicyDescription =>
      'O limite do canal vale para todos. A configuração pessoal pode excluir suas mensagens antes. Mensagens existentes mantêm o prazo original.';

  @override
  String get chatAutoDeleteUnsupported =>
      'O servidor não suporta esta opção. Atualize o servidor.';

  @override
  String get chatAutoDeleteCheckingSupport =>
      'Verificando suporte do servidor…';

  @override
  String get chatAutoDeleteTitle => 'Exclusão automática de mensagens';

  @override
  String chatExpiresTooltip(String duration) {
    return 'Desaparece $duration após o envio';
  }

  @override
  String get chatAutoDeleteOff => 'Desativado';

  @override
  String get chatAutoDelete5Min => '5 minutos';

  @override
  String get chatAutoDelete10Min => '10 minutos';

  @override
  String get chatAutoDelete1Hour => '1 hora';

  @override
  String get chatAutoDelete1Day => '1 dia';

  @override
  String get chatAutoDelete1Week => '1 semana';

  @override
  String get chatAutoDeleteSaved => 'Salvo';

  @override
  String get chatAutoDeleteSaveFailed => 'Falha ao salvar';

  @override
  String get forwardSheetTitle => 'Encaminhar para...';

  @override
  String get forwardMessageSent => 'Mensagem encaminhada';

  @override
  String forwardFailed(String error) {
    return 'Falha ao encaminhar: $error';
  }

  @override
  String get forwardNoConversations => 'Nenhuma conversa';

  @override
  String forwardSelectedCount(int count) {
    return '$count selecionada(s)';
  }

  @override
  String get archiveForwardedLabel => 'Mensagem(ns) encaminhada(s)';

  @override
  String get archiveLoadFailed => 'Falha ao carregar mensagem encaminhada';

  @override
  String get archiveTapToView => 'Toque para ver detalhes';

  @override
  String archiveViewAll(int count) {
    return 'Ver todas as $count mensagens';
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
  String get downloadInProgress => 'Baixando…';

  @override
  String get downloadSaving => 'Salvando…';

  @override
  String downloadSavedTo(String path) {
    return 'Salvo em $path';
  }

  @override
  String get appearanceFontSize => 'Tamanho do texto';

  @override
  String get appearanceFontSizeDescription =>
      'Deslize para ajustar o tamanho do texto em todo o app. As alterações são salvas automaticamente.';

  @override
  String get appearanceFontSizePreview =>
      'Escolha um tamanho confortável para ler e conversar.';

  @override
  String appearanceFontSizeDefault(int percent) {
    return '$percent% (Padrão)';
  }

  @override
  String appearanceFontSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get appearanceFontSizeReset => 'Restaurar padrão';

  @override
  String get appearanceFontSizeSaveFailed =>
      'Não foi possível salvar o tamanho do texto. Tente novamente.';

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
  String get appearanceFontFamily => 'Fonte';

  @override
  String get appearanceFontFamilySystem => 'Usar fonte do sistema';

  @override
  String get appearanceFontFamilyBundled => 'Fonte padrão do app';

  @override
  String get appearanceFontFamilySaveFailed =>
      'Não foi possível salvar a fonte. Tente novamente.';

  @override
  String get appearanceSystemFontUnavailable =>
      'Não foi possível ler a fonte do telefone. Usando a fonte padrão do sistema.';

  @override
  String get authPasswordChanged =>
      'Sua senha foi alterada. Faça login novamente.';
}
