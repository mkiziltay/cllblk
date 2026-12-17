
import 'package:flutter/material.dart';

import '../services/call_blocker_service.dart';
import '../l10n/app_localizations.dart';
import 'allowed_number_form_screen.dart';

class AllowedNumbersScreen extends StatefulWidget {
  const AllowedNumbersScreen({super.key});

  @override
  State<AllowedNumbersScreen> createState() => _AllowedNumbersScreenState();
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
      final numbers = await CallBlockerService.getAllowedNumbers();

      if (!mounted) return;

      setState(() {
        _numbers = numbers;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() => _loading = false);
      _showMessage('${AppLocalizations.of(context)!.numbersLoadError}: $e');
    }
  }

  Future<void> _deleteNumber(int id) async {
    final l10n = AppLocalizations.of(context)!;

    try {
      await CallBlockerService.deleteAllowedNumber(id);

      if (!mounted) return;

      setState(() {
        _numbers.removeWhere((number) => number['id'] == id);
      });

      _showMessage(l10n.allowedNumberDeleted);
    } catch (e) {
      if (!mounted) return;
      _showMessage('${l10n.numberDeleteError}: $e');
    }
  }

  Future<void> _deleteAllNumbers() async {
    final l10n = AppLocalizations.of(context)!;

    if (_numbers.isEmpty || _deletingAll) return;

    final approved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteAllNumbers),
        content: Text(l10n.deleteAllNumbersConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.deleteAll),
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

      _showMessage(l10n.allAllowedNumbersDeleted);
    } catch (e) {
      if (!mounted) return;
      _showMessage('${l10n.numberDeleteError}: $e');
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
    final l10n = AppLocalizations.of(context)!;

    final approved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteNumber),
        content: Text(l10n.deleteNumberConfirmation(description)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.delete),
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
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.allowedNumbers),
        actions: [
          if (_numbers.isNotEmpty)
            IconButton(
              onPressed: _deletingAll ? null : _deleteAllNumbers,
              tooltip: l10n.deleteAll,
              icon: const Icon(Icons.delete_sweep_outlined),
            ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add),
        label: Text(l10n.addAllowedNumber),
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: RefreshIndicator(
            onRefresh: _loadNumbers,
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : _numbers.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(
                            height: MediaQuery.sizeOf(context).height * 0.12,
                          ),
                          const Icon(
                            Icons.contact_phone_outlined,
                            size: 70,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 20),
                          Center(
                            child: Text(
                              l10n.noAllowedNumbers,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                              ),
                              child: Text(
                                l10n.addTrustedNumbersDescription,
                                textAlign: TextAlign.center,
                              ),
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
                            margin: const EdgeInsets.symmetric(
                              horizontal: 0,
                              vertical: 4,
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 4,
                              ),
                              leading: const CircleAvatar(
                                child: Icon(Icons.verified_user_outlined),
                              ),
                              title: Text(
                                '$countryCode $pattern',
                                softWrap: true,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                description.isEmpty
                                    ? l10n.allowedNumber
                                    : description,
                                softWrap: true,
                              ),
                              trailing: IconButton(
                                tooltip: l10n.delete,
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
        ),
      ),
    );
  }
}
