import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/call_blocker_service.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Map<String, dynamic>> blockedCalls = [];
  Map<String, String> contactNames = {};

  bool isLoading = true;
  String? errorMessage;

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    loadBlockedCalls();
  }

  Future<void> loadBlockedCalls() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final calls = await CallBlockerService.getBlockedCalls();

      final phoneNumbers = calls
          .map((call) => call['phoneNumber']?.toString() ?? '')
          .where((number) => number.isNotEmpty)
          .toSet()
          .toList();

      Map<String, String> names = {};

      try {
        final hasPermission = await CallBlockerService.hasContactsPermission();

        if (hasPermission) {
          names = await CallBlockerService.getContactNames(phoneNumbers);
        }
      } catch (_) {
        // Rehber erişimi başarısız olsa bile geçmiş gösterilmeye devam eder.
      }

      if (!mounted) return;

      setState(() {
        blockedCalls = calls;
        contactNames = names;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = l10n.historyLoadError(e.toString());
        isLoading = false;
      });
    }
  }

  String formatTimestamp(dynamic timestamp) {
    if (timestamp == null) return l10n.unknownDate;

    final date = DateTime.fromMillisecondsSinceEpoch(
      (timestamp as num).toInt(),
    );

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();

    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');

    return '$day.$month.$year - $hour:$minute';
  }

  Future<bool> confirmAction({
    required String title,
    required String message,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: Text(
                l10n.delete,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  Future<void> deleteCall(int id) async {
    final confirmed = await confirmAction(
      title: l10n.deleteCallTitle,
      message: l10n.deleteCallConfirmation,
    );

    if (!confirmed || !mounted) return;

    try {
      await CallBlockerService.deleteBlockedCall(id);

      if (!mounted) return;

      await loadBlockedCalls();

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.callDeleted)));
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.callDeleteError(e.toString()))),
      );
    }
  }

  Future<void> deleteAllCalls() async {
    if (blockedCalls.isEmpty) return;

    final confirmed = await confirmAction(
      title: l10n.deleteAllHistoryTitle,
      message: l10n.deleteAllHistoryConfirmation,
    );

    if (!confirmed || !mounted) return;

    try {
      await CallBlockerService.deleteAllBlockedCalls();

      if (!mounted) return;

      await loadBlockedCalls();

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.allHistoryDeleted)));
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.historyDeleteError(e.toString()))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.history),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.green),
            tooltip: l10n.refresh,
            onPressed: loadBlockedCalls,
          ),
          if (blockedCalls.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep,color: Colors.red),
              tooltip: l10n.deleteAllHistory,
              onPressed: deleteAllCalls,
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: _buildBody(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(errorMessage!, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: loadBlockedCalls,
              child: Text(l10n.retry),
            ),
          ],
        ),
      );
    }

    if (blockedCalls.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.history, size: 60, color: Colors.green),
            const SizedBox(height: 12),
            Text(l10n.noBlockedCalls),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: loadBlockedCalls,
      child: ListView.builder(
        itemCount: blockedCalls.length,
        itemBuilder: (context, index) {
          final call = blockedCalls[index];

          final id = (call['id'] as num).toInt();

          final phoneNumber =
              call['phoneNumber']?.toString() ?? l10n.unknownNumber;

          final description = call['matchedRuleDescription']?.toString() ?? '';

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 4,
              ),
              leading: const Icon(Icons.block, color: Colors.red),
              title: Text(
                contactNames[phoneNumber] ?? phoneNumber,
                style: const TextStyle(fontWeight: FontWeight.bold),
                softWrap: true,
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (contactNames.containsKey(phoneNumber)) Text(phoneNumber),
                  const SizedBox(height: 4),
                  Text(formatTimestamp(call['callTimestamp'])),
                  if (description.isNotEmpty)
                    Text(l10n.matchedRule(description), softWrap: true),
                ],
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                tooltip: l10n.deleteRecord,
                onPressed: () => deleteCall(id),
              ),
            ),
          );
        },
      ),
    );
  }
}
