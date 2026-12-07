
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ayarlar')),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.backup_outlined),
            title: Text('Yedekleme ve geri yükleme'),
            subtitle: Text('Yerel yedekleme işlemleri'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Uygulama hakkında'),
            subtitle: Text('CallBlocker'),
          ),
        ],
      ),
    );
  }
}
