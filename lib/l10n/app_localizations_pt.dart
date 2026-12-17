// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'CallBlocker';

  @override
  String get home => 'Início';

  @override
  String get rules => 'Regras de bloqueio';

  @override
  String get history => 'Chamadas bloqueadas';

  @override
  String get settings => 'Configurações';

  @override
  String get allowedNumbers => 'Números permitidos';

  @override
  String get quickActions => 'Ações rápidas';

  @override
  String get addRule => 'Adicionar nova regra de bloqueio';

  @override
  String get addRuleSubtitle => 'Criar um novo padrão de número';

  @override
  String get addAllowedNumber => 'Adicionar número';

  @override
  String get blockingRules => 'Regras de bloqueio';

  @override
  String get blockedCalls => 'Chamadas bloqueadas';

  @override
  String get allowedNumbersCount => 'Números permitidos';

  @override
  String get refresh => 'Atualizar';

  @override
  String get save => 'Salvar';

  @override
  String get delete => 'Excluir';

  @override
  String get cancel => 'Cancelar';

  @override
  String get edit => 'Editar';

  @override
  String get search => 'Pesquisar';

  @override
  String get all => 'Todos';

  @override
  String get active => 'Ativo';

  @override
  String get inactive => 'Inativo';

  @override
  String get description => 'Descrição';

  @override
  String get countryRegion => 'País / Região';

  @override
  String get numberPattern => 'Padrão do número';

  @override
  String get saveChanges => 'Salvar alterações';

  @override
  String get saving => 'Salvando...';

  @override
  String get dataManagement => 'GERENCIAMENTO DE DADOS';

  @override
  String get application => 'APLICATIVO';

  @override
  String get createBackup => 'Criar backup';

  @override
  String get restoreBackup => 'Restaurar backup';

  @override
  String get about => 'Sobre o aplicativo';

  @override
  String get navigationHome => 'Início';

  @override
  String get navigationRules => 'Regras';

  @override
  String get navigationHistory => 'Histórico';

  @override
  String get navigationSettings => 'Configurações';

  @override
  String get permissionChecking => 'Verificando permissões...';

  @override
  String get contactsPermissionRequired => 'Permissão de contatos necessária';

  @override
  String get contactsPermissionDescription =>
      'A permissão de contatos é necessária para que o filtro de chamadas funcione corretamente em dispositivos com dois chips.';

  @override
  String get grantContactsPermission => 'Conceder permissão de contatos';

  @override
  String get phonePermissionRequired =>
      'Permissão de estado do telefone necessária';

  @override
  String get phonePermissionDescription =>
      'A permissão de estado do telefone é necessária para verificar as informações das assinaturas SIM em dispositivos com dois chips.';

  @override
  String get grantPhonePermission => 'Conceder permissão de estado do telefone';

  @override
  String get processing => 'Processando...';

  @override
  String get blockingEnabled => 'Bloqueio de chamadas ativado';

  @override
  String get blockingEnabledDescription =>
      'A permissão de contatos e a função de filtragem de chamadas do Android estão ativadas.';

  @override
  String get blockingNotEnabled =>
      'O bloqueio de chamadas ainda não está ativado';

  @override
  String get blockingNotEnabledDescription =>
      'A permissão de contatos foi concedida. Ative a função de filtragem de chamadas do Android para usar o bloqueio de chamadas.';

  @override
  String get enableBlocking => 'Ativar bloqueio de chamadas';

  @override
  String get addAllowedNumberSubtitle =>
      'Gerencie números confiáveis e exclua-os do bloqueio.';

  @override
  String get contactsExplanationTitle => 'Permissão de contatos necessária';

  @override
  String get contactsExplanation =>
      'O CallBlocker precisa da permissão de contatos para funcionar corretamente com o mecanismo de filtragem de chamadas do Android em dispositivos com dois chips.';

  @override
  String get continueButton => 'Continuar';

  @override
  String get notNow => 'Agora não';

  @override
  String get roleExplanationTitle => 'Ativar bloqueio de chamadas';

  @override
  String get roleExplanation =>
      'O CallBlocker precisa da função de filtragem de chamadas do Android para verificar as chamadas recebidas de acordo com suas regras de bloqueio.';

  @override
  String get contactsPermissionGranted =>
      'A permissão de contatos foi ativada com sucesso.';

  @override
  String get contactsPermissionDenied =>
      'A permissão de contatos não foi ativada.';

  @override
  String get phonePermissionGranted =>
      'A permissão de estado do telefone foi ativada com sucesso.';

  @override
  String get phonePermissionDenied =>
      'A permissão de estado do telefone não foi ativada.';

  @override
  String get roleGranted =>
      'A função de filtragem de chamadas foi ativada com sucesso.';

  @override
  String get roleDenied => 'A função de filtragem de chamadas não foi ativada.';

  @override
  String get dataLoadError => 'Falha ao carregar os dados';

  @override
  String get permissionCheckError => 'Falha ao verificar as permissões';

  @override
  String get roleCheckError =>
      'Falha ao verificar a função de filtragem de chamadas';

  @override
  String get permissionRequestError => 'Falha ao solicitar permissão';

  @override
  String get contactsPermissionError =>
      'Falha ao obter a permissão de contatos';

  @override
  String get phonePermissionError =>
      'Falha ao obter a permissão de estado do telefone';

  @override
  String get rulesSearchHint => 'Pesquisar regras, números ou descrições...';

  @override
  String get noRulesYet => 'Nenhuma regra de bloqueio foi adicionada ainda.';

  @override
  String get noMatchingRules =>
      'Nenhuma regra correspondente à sua pesquisa foi encontrada.';

  @override
  String get noDescription => 'Sem descrição';

  @override
  String selectedRules(int count) {
    return '$count regras selecionadas';
  }

  @override
  String get clearSelection => 'Limpar seleção';

  @override
  String get selectVisible => 'Selecionar visíveis';

  @override
  String get deselectVisible => 'Desmarcar visíveis';

  @override
  String get enable => 'Ativar';

  @override
  String get disable => 'Desativar';

  @override
  String get bulkDelete => 'Excluir selecionadas';

  @override
  String bulkDeleteConfirmation(int count) {
    return '$count regras serão excluídas. Esta ação não pode ser desfeita. Deseja continuar?';
  }

  @override
  String get ruleDeleted => 'Regra excluída.';

  @override
  String rulesDeleted(int count) {
    return '$count regras excluídas.';
  }

  @override
  String ruleStatusUpdated(int count) {
    return 'Status atualizado para $count regras.';
  }

  @override
  String rulesLoadError(Object error) {
    return 'Falha ao carregar as regras: $error';
  }

  @override
  String ruleUpdateError(Object error) {
    return 'Falha ao atualizar o status: $error';
  }

  @override
  String ruleDeleteError(Object error) {
    return 'Falha ao excluir a regra: $error';
  }

  @override
  String bulkUpdateError(Object error) {
    return 'Falha na atualização em lote: $error';
  }

  @override
  String bulkDeleteError(Object error) {
    return 'Falha na exclusão em lote: $error';
  }

  @override
  String historyLoadError(Object error) {
    return 'Falha ao carregar o histórico de chamadas: $error';
  }

  @override
  String get unknownDate => 'Data desconhecida';

  @override
  String get deleteCallTitle => 'Excluir registro de chamada';

  @override
  String get deleteCallConfirmation =>
      'Deseja excluir este registro de chamada bloqueada?';

  @override
  String get deleteAllHistoryTitle => 'Excluir todo o histórico';

  @override
  String get deleteAllHistoryConfirmation =>
      'Todos os registros de chamadas bloqueadas serão excluídos permanentemente. Tem certeza?';

  @override
  String get callDeleted => 'Registro de chamada excluído.';

  @override
  String callDeleteError(Object error) {
    return 'Falha ao excluir o registro: $error';
  }

  @override
  String get allHistoryDeleted => 'Todo o histórico de chamadas foi apagado.';

  @override
  String historyDeleteError(Object error) {
    return 'Falha ao apagar o histórico: $error';
  }

  @override
  String get deleteAllHistory => 'Excluir todo o histórico';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get noBlockedCalls => 'Ainda não há chamadas bloqueadas.';

  @override
  String get unknownNumber => 'Número desconhecido';

  @override
  String matchedRule(Object description) {
    return 'Regra: $description';
  }

  @override
  String get deleteRecord => 'Excluir registro';

  @override
  String get patternEmpty => 'O padrão do número não pode estar vazio.';

  @override
  String get selectCountry => 'Selecione um país.';

  @override
  String get invalidPattern => 'Somente números e o símbolo * são permitidos.';

  @override
  String get patternTooShort => 'O padrão deve conter pelo menos 3 caracteres.';

  @override
  String get ruleUpdated => 'Regra atualizada com sucesso.';

  @override
  String get ruleSaved => 'Regra salva com sucesso.';

  @override
  String get operationFailed => 'Não foi possível concluir a operação.';

  @override
  String get unexpectedError => 'Erro inesperado';

  @override
  String get editBlockingRule => 'Editar regra de bloqueio';

  @override
  String get newBlockingRule => 'Nova regra de bloqueio';

  @override
  String get editRuleDescription =>
      'Edite as informações da regra de bloqueio existente.';

  @override
  String get createRuleDescription =>
      'Crie um padrão para os números de telefone que deseja bloquear.';

  @override
  String get wildcardDescription => 'O símbolo * representa qualquer dígito.';

  @override
  String get example => 'Exemplo';

  @override
  String get ruleDescription => 'Descrição da regra';

  @override
  String get ruleDescriptionHint => 'Por exemplo: Ligações indesejadas';

  @override
  String get saveRule => 'Salvar regra';

  @override
  String get numbersLoadError => 'Falha ao carregar os números';

  @override
  String get allowedNumberDeleted => 'Número permitido excluído.';

  @override
  String get numberDeleteError => 'Falha ao excluir o número';

  @override
  String get deleteAllNumbers => 'Excluir todos os números';

  @override
  String get deleteAllNumbersConfirmation =>
      'Todos os números permitidos serão excluídos. Esta ação não pode ser desfeita.';

  @override
  String get deleteAll => 'Excluir tudo';

  @override
  String get allAllowedNumbersDeleted =>
      'Todos os números permitidos foram excluídos.';

  @override
  String get deleteNumber => 'Excluir número';

  @override
  String deleteNumberConfirmation(String description) {
    return 'Deseja remover $description da lista de números permitidos?';
  }

  @override
  String get noAllowedNumbers => 'Ainda não há números permitidos.';

  @override
  String get addTrustedNumbersDescription =>
      'Você pode adicionar seus números confiáveis.';

  @override
  String get allowedNumber => 'Número permitido';

  @override
  String get numberPatternEmpty => 'O padrão do número não pode estar vazio.';

  @override
  String get countrySelectionRequired => 'Selecione um país.';

  @override
  String get invalidNumberPattern =>
      'Somente números e o símbolo * são permitidos.';

  @override
  String get numberPatternTooShort =>
      'O padrão deve conter pelo menos 3 caracteres.';

  @override
  String get allowedNumberSaved => 'Número permitido salvo com sucesso.';

  @override
  String get saveFailed => 'Falha ao salvar.';

  @override
  String get addAllowedNumberDescription =>
      'Digite um número de telefone que deseja excluir das regras de bloqueio de chamadas.';

  @override
  String get wildcardUsage => 'Uso do caractere curinga';

  @override
  String get numberDescription => 'Descrição do número';

  @override
  String get numberDescriptionHint =>
      'Exemplo: Família, Trabalho, Pessoa importante';

  @override
  String get saveNumber => 'Salvar número';

  @override
  String get backupOptions => 'Opções de backup';

  @override
  String get includeCallHistory => 'Incluir histórico de chamadas';

  @override
  String get includeCallHistoryDescription =>
      'Os registros de chamadas bloqueadas também serão incluídos no backup.';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get backupCompleted => 'Backup concluído com sucesso.';

  @override
  String get backupCancelled => 'Backup cancelado.';

  @override
  String get backupFailed => 'Falha ao criar o backup';

  @override
  String get restoreBackupConfirmation => 'Restaurar backup?';

  @override
  String get restoreBackupWarning =>
      'As regras de bloqueio e os números permitidos existentes serão substituídos pelos dados do backup. Se o backup incluir o histórico de chamadas, ele também será substituído. Esta ação não pode ser desfeita. Deseja continuar?';

  @override
  String get backupRestored => 'Backup restaurado com sucesso.';

  @override
  String get restoreCancelled => 'Restauração cancelada.';

  @override
  String get restoreFailed => 'Falha ao restaurar o backup';

  @override
  String get createBackupDescription =>
      'Faça backup das suas regras e dos seus números.';

  @override
  String get restoreBackupDescription =>
      'Restaure um backup criado anteriormente.';
}
