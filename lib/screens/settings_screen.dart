
import 'package:callblocker/services/call_blocker_service.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _includeBlockedCalls = true;
  bool _isProcessing = false;

  Future<void> _showBackupOptions() async {
    final includeHistory = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Yedekleme seçenekleri'),
              content: CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Arama geçmişini dahil et'),
                subtitle: const Text(
                  'Engellenen arama kayıtları da yedeklenir.',
                ),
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
                  child: const Text('İptal'),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.pop(
                      dialogContext,
                      _includeBlockedCalls,
                    );
                  },
                  child: const Text('Devam et'),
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

    try {
      final success =
          await CallBlockerService.createBackupDocument(
        includeBlockedCalls: includeHistory,
      );

      if (!mounted) return;

      if (success) {
        _showMessage('Yedekleme başarıyla tamamlandı.');
      } else {
        _showMessage('Yedekleme iptal edildi.');
      }
    } catch (e) {
      if (mounted) {
        _showMessage('Yedekleme başarısız: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }

  
Future<void> _restoreBackup() async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Yedeği geri yükle?'),
      content: const Text(
        'Mevcut engelleme kuralları ve izin verilen '
        'numaralar yedekteki verilerle değiştirilecek. '
        'Yedekte arama geçmişi varsa o da değiştirilecek. '
        'Bu işlem geri alınamaz. Devam etmek istiyor musunuz?',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('İptal'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text('Geri yükle'),
        ),
      ],
    ),
  );

  if (confirmed != true || !mounted) return;

  setState(() => _isProcessing = true);

  try {
    final success =
        await CallBlockerService.restoreBackupDocument();

    if (!mounted) return;

    _showMessage(
      success
          ? 'Yedek başarıyla geri yüklendi.'
          : 'Geri yükleme iptal edildi.',
    );
  } catch (e) {
    if (mounted) {
      _showMessage('Geri yükleme başarısız: $e');
    }
  } finally {
    if (mounted) {
      setState(() => _isProcessing = false);
    }
  }
}

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ayarlar'),
      ),
      body: ListView(
        children: [
          const ListTile(
            title: Text(
              'VERİ YÖNETİMİ',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.backup_outlined),
            title: const Text('Yedek oluştur'),
            subtitle: const Text(
              'Kurallarınızı ve numaralarınızı yedekleyin.',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: _isProcessing ? null : _showBackupOptions,
          ),
          ListTile(
            leading: const Icon(Icons.restore_outlined),
            title: const Text('Yedeği geri yükle'),
            subtitle: const Text(
              'Daha önce oluşturduğunuz yedeği yükleyin.',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: _isProcessing ? null : _restoreBackup,
          ),
          const Divider(),
          const ListTile(
            title: Text(
              'UYGULAMA',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Uygulama hakkında'),
            subtitle: Text('CallBlocker'),
          ),
        ],
      ),
    );
  }
}
