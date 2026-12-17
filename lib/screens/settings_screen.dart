import 'package:callblocker/services/call_blocker_service.dart';
import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _includeBlockedCalls = true;
  bool _isProcessing = false;

  Future<void> _showBackupOptions() async {
    final l10n = AppLocalizations.of(context)!;

    final includeHistory = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(l10n.backupOptions),
              content: CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.includeCallHistory),
                subtitle: Text(l10n.includeCallHistoryDescription),
                value: _includeBlockedCalls,
                onChanged: (value) {
                  setDialogState(() {
                    _includeBlockedCalls = value ?? false;
                  });
                },
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(l10n.cancel),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.pop(dialogContext, _includeBlockedCalls);
                  },
                  child: Text(l10n.continueLabel),
                ),
              ],
            );
          },
        );
      },
    );

    if (includeHistory == null) return;

    await _createBackup(includeHistory);
  }

  Future<void> _createBackup(bool includeHistory) async {
    setState(() => _isProcessing = true);

    final l10n = AppLocalizations.of(context)!;

    try {
      final success = await CallBlockerService.createBackupDocument(
        includeBlockedCalls: includeHistory,
      );

      if (!mounted) return;

      _showMessage(success ? l10n.backupCompleted : l10n.backupCancelled);
    } catch (e) {
      if (mounted) {
        _showMessage('${l10n.backupFailed}: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }

  Future<void> _restoreBackup() async {
    final l10n = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.restoreBackupConfirmation),
        content: Text(l10n.restoreBackupWarning),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.restoreBackup),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _isProcessing = true);

    try {
      final success = await CallBlockerService.restoreBackupDocument();

      if (!mounted) return;

      _showMessage(success ? l10n.backupRestored : l10n.restoreCancelled);
    } catch (e) {
      if (mounted) {
        _showMessage('${l10n.restoreFailed}: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            children: [
              if (_isProcessing) const LinearProgressIndicator(),

              ListTile(
                title: Text(
                  l10n.dataManagement,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              ListTile(
                leading: const Icon(Icons.backup_outlined),
                title: Text(l10n.createBackup),
                subtitle: Text(l10n.createBackupDescription),
                trailing: const Icon(Icons.chevron_right),
                onTap: _isProcessing ? null : _showBackupOptions,
              ),

              ListTile(
                leading: const Icon(Icons.restore_outlined),
                title: Text(l10n.restoreBackup),
                subtitle: Text(l10n.restoreBackupDescription),
                trailing: const Icon(Icons.chevron_right),
                onTap: _isProcessing ? null : _restoreBackup,
              ),

              const Divider(),

              ListTile(
                title: Text(
                  l10n.application,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(l10n.about),
                subtitle: const Text('CallBlocker'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
