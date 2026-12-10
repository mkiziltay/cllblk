
import 'package:flutter/material.dart';
import '../services/call_blocker_service.dart';
import 'allowed_number_form_screen.dart';

class AllowedNumbersScreen extends StatefulWidget {
  const AllowedNumbersScreen({super.key});

  @override
  State<AllowedNumbersScreen> createState() =>
      _AllowedNumbersScreenState();
}

class _AllowedNumbersScreenState extends State<AllowedNumbersScreen> {
  List<Map<String, dynamic>> _numbers = [];
  bool _loading = true;
  bool _deletingAll = false;

  @override
  void initState() {
    super.initState();
    _loadNumbers();
  }

  Future<void> _loadNumbers() async {
    try {
      final numbers =
          await CallBlockerService.getAllowedNumbers();

      if (!mounted) return;

      setState(() {
        _numbers = numbers;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() => _loading = false);
      _showMessage('Numaralar yüklenemedi: $e');
    }
  }

  Future<void> _deleteNumber(int id) async {
    try {
      await CallBlockerService.deleteAllowedNumber(id);

      if (!mounted) return;

      setState(() {
        _numbers.removeWhere((number) => number['id'] == id);
      });

      _showMessage('İzin verilen numara silindi.');
    } catch (e) {
      _showMessage('Numara silinemedi: $e');
    }
  }

  Future<void> _deleteAllNumbers() async {
    if (_numbers.isEmpty || _deletingAll) return;

    final approved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tüm numaraları sil'),
        content: const Text(
          'İzin verilen bütün numaralar silinecek. '
          'Bu işlem geri alınamaz.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Tümünü Sil'),
          ),
        ],
      ),
    );

    if (approved != true || !mounted) return;

    setState(() => _deletingAll = true);

    try {
      await CallBlockerService.deleteAllAllowedNumbers();

      if (!mounted) return;

      setState(() => _numbers.clear());

      _showMessage('Bütün izin verilen numaralar silindi.');
    } catch (e) {
      _showMessage('Numaralar silinemedi: $e');
    } finally {
      if (mounted) {
        setState(() => _deletingAll = false);
      }
    }
  }

  Future<void> _openAddScreen() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => const AllowedNumberFormScreen(),
      ),
    );

    if (result == true) {
      await _loadNumbers();
    }
  }

  Future<void> _confirmDelete(int id, String description) async {
    final approved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Numarayı sil'),
        content: Text(
          '$description izin verilenler listesinden silinsin mi?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sil'),
          ),
        ],
      ),
    );

    if (approved == true && mounted) {
      await _deleteNumber(id);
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
        title: const Text('İzin Verilen Numaralar'),
        actions: [
          if (_numbers.isNotEmpty)
            IconButton(
              onPressed: _deletingAll ? null : _deleteAllNumbers,
              tooltip: 'Tümünü sil',
              icon: const Icon(Icons.delete_sweep_outlined),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add),
        label: const Text('Numara Ekle'),
      ),
      body: RefreshIndicator(
        onRefresh: _loadNumbers,
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _numbers.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(height: 140),
                      Icon(
                        Icons.contact_phone_outlined,
                        size: 70,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: Text(
                          'Henüz izin verilen numara yok.',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      Center(
                        child: Text(
                          'Güvenilir numaralarınızı ekleyebilirsiniz.',
                        ),
                      ),
                    ],
                  )
                : ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 90),
                    itemCount: _numbers.length,
                    itemBuilder: (context, index) {
                      final number = _numbers[index];

                      final id = (number['id'] as num).toInt();
                      final countryCode =
                          number['countryCode'] as String;
                      final pattern =
                          number['numberPattern'] as String;
                      final description =
                          number['description'] as String? ?? '';

                      return Card(
                        child: ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.verified_user_outlined),
                          ),
                          title: Text(
                            '$countryCode $pattern',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            description.isEmpty
                                ? 'İzin verilen numara'
                                : description,
                          ),
                          trailing: IconButton(
                            tooltip: 'Sil',
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                            ),
                            onPressed: () => _confirmDelete(
                              id,
                              description.isEmpty
                                  ? '$countryCode $pattern'
                                  : description,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
