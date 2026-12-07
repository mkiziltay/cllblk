
import 'package:flutter/material.dart';

import '../services/call_blocker_service.dart';
import 'rule_form_screen.dart';

enum RuleFilter {
  all,
  active,
  inactive,
}

class RulesScreen extends StatefulWidget {
  const RulesScreen({super.key});

  @override
  State<RulesScreen> createState() => RulesScreenState();
}

class RulesScreenState extends State<RulesScreen> {
  List<Map<String, dynamic>> _rules = [];

  final Set<int> _selectedIds = {};

  final TextEditingController _searchController =
      TextEditingController();

  RuleFilter _filter = RuleFilter.all;

  bool _loading = true;
  bool _updating = false;

  @override
  void initState() {
    super.initState();
    _loadRules();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void refresh() {
    _loadRules();
  }

  Future<void> _loadRules() async {
    try {
      final rules = await CallBlockerService.getRules();

      if (!mounted) return;

      setState(() {
        _rules = rules;
        _selectedIds.removeWhere(
          (id) => !rules.any(
            (rule) => (rule['id'] as num).toInt() == id,
          ),
        );
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() => _loading = false);
      _showMessage('Kurallar yüklenemedi: $e');
    }
  }

  List<Map<String, dynamic>> get _filteredRules {
    final query = _searchController.text.trim().toLowerCase();

    return _rules.where((rule) {
      final isActive = rule['isActive'] as bool;

      final matchesFilter = switch (_filter) {
        RuleFilter.all => true,
        RuleFilter.active => isActive,
        RuleFilter.inactive => !isActive,
      };

      final searchableText = [
        rule['countryCode'],
        rule['numberPattern'],
        rule['description'],
      ].join(' ').toLowerCase();

      final matchesSearch =
          query.isEmpty || searchableText.contains(query);

      return matchesFilter && matchesSearch;
    }).toList();
  }

  Future<void> _toggleRule(int id, bool value) async {
    if (_updating) return;

    final index = _rules.indexWhere(
      (rule) => (rule['id'] as num).toInt() == id,
    );

    if (index == -1) return;

    final oldValue = _rules[index]['isActive'] as bool;

    setState(() {
      _rules[index] = {
        ..._rules[index],
        'isActive': value,
      };
      _updating = true;
    });

    try {
      await CallBlockerService.setRuleActive(id, value);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _rules[index] = {
          ..._rules[index],
          'isActive': oldValue,
        };
      });

      _showMessage('Durum güncellenemedi: $e');
    } finally {
      if (mounted) {
        setState(() => _updating = false);
      }
    }
  }

  Future<void> _editRule(Map<String, dynamic> rule) async {
    final updated = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => RuleFormScreen(
          existingRule: Map<String, dynamic>.from(rule),
        ),
      ),
    );

    if (updated == true) {
      await _loadRules();
    }
  }

  Future<void> _deleteRule(int id) async {
    try {
      await CallBlockerService.deleteRule(id);

      if (!mounted) return;

      setState(() {
        _rules.removeWhere(
          (rule) => (rule['id'] as num).toInt() == id,
        );
        _selectedIds.remove(id);
      });

      _showMessage('Kural silindi.');
    } catch (e) {
      if (!mounted) return;
      _showMessage('Silme başarısız: $e');
    }
  }

  void _toggleSelection(int id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _selectAllVisible() {
    final visibleIds = _filteredRules
        .map((rule) => (rule['id'] as num).toInt())
        .toSet();

    setState(() {
      if (visibleIds.isNotEmpty &&
          visibleIds.every(_selectedIds.contains)) {
        _selectedIds.removeAll(visibleIds);
      } else {
        _selectedIds.addAll(visibleIds);
      }
    });
  }

  Future<void> _bulkSetActive(bool isActive) async {
    if (_selectedIds.isEmpty || _updating) return;

    final ids = _selectedIds.toList();

    setState(() => _updating = true);

    try {
      await CallBlockerService.setRulesActive(ids, isActive);

      if (!mounted) return;

      setState(() {
        for (final rule in _rules) {
          final id = (rule['id'] as num).toInt();

          if (_selectedIds.contains(id)) {
            rule['isActive'] = isActive;
          }
        }

        _selectedIds.clear();
      });

      _showMessage(
        '${ids.length} kuralın durumu güncellendi.',
      );
    } catch (e) {
      if (!mounted) return;
      _showMessage('Toplu güncelleme başarısız: $e');
      await _loadRules();
    } finally {
      if (mounted) {
        setState(() => _updating = false);
      }
    }
  }

  Future<void> _bulkDelete() async {
    if (_selectedIds.isEmpty || _updating) return;

    final count = _selectedIds.length;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Toplu silme'),
          content: Text(
            '$count adet kural silinecek. '
            'Bu işlem geri alınamaz. Devam etmek istiyor musunuz?',
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, false),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, true),
              child: const Text('Sil'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    final ids = _selectedIds.toList();

    setState(() => _updating = true);

    try {
      await CallBlockerService.deleteRules(ids);

      if (!mounted) return;

      setState(() {
        _rules.removeWhere(
          (rule) =>
              _selectedIds.contains(
                (rule['id'] as num).toInt(),
              ),
        );
        _selectedIds.clear();
      });

      _showMessage('$count kural silindi.');
    } catch (e) {
      if (!mounted) return;
      _showMessage('Toplu silme başarısız: $e');
      await _loadRules();
    } finally {
      if (mounted) {
        setState(() => _updating = false);
      }
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget _buildFilter() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: SegmentedButton<RuleFilter>(
        segments: const [
          ButtonSegment(
            value: RuleFilter.all,
            label: Text('Tümü'),
          ),
          ButtonSegment(
            value: RuleFilter.active,
            label: Text('Aktif'),
          ),
          ButtonSegment(
            value: RuleFilter.inactive,
            label: Text('Pasif'),
          ),
        ],
        selected: {_filter},
        onSelectionChanged: (selection) {
          setState(() => _filter = selection.first);
        },
      ),
    );
  }

  Widget _buildBulkActions() {
    final visibleIds = _filteredRules
        .map((rule) => (rule['id'] as num).toInt())
        .toSet();

    final allVisibleSelected = visibleIds.isNotEmpty &&
        visibleIds.every(_selectedIds.contains);

    return Card(
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${_selectedIds.length} kural seçildi',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: _selectedIds.isEmpty
                      ? null
                      : () {
                          setState(() => _selectedIds.clear());
                        },
                  child: const Text('Seçimi temizle'),
                ),
              ],
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: _updating
                      ? null
                      : _selectAllVisible,
                  icon: Icon(
                    allVisibleSelected
                        ? Icons.deselect
                        : Icons.select_all,
                  ),
                  label: Text(
                    allVisibleSelected
                        ? 'Görünenleri bırak'
                        : 'Görünenleri seç',
                  ),
                ),
                FilledButton.tonalIcon(
                  onPressed: _selectedIds.isEmpty || _updating
                      ? null
                      : () => _bulkSetActive(true),
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Etkinleştir'),
                ),
                FilledButton.tonalIcon(
                  onPressed: _selectedIds.isEmpty || _updating
                      ? null
                      : () => _bulkSetActive(false),
                  icon: const Icon(Icons.pause_circle_outline),
                  label: const Text('Devre dışı'),
                ),
                FilledButton.tonalIcon(
                  onPressed: _selectedIds.isEmpty || _updating
                      ? null
                      : _bulkDelete,
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Sil'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredRules = _filteredRules;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Engelleme Kuralları'),
        actions: [
          IconButton(
            onPressed: _loadRules,
            icon: const Icon(Icons.refresh),
            tooltip: 'Yenile',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Kural, numara veya açıklama ara...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.clear),
                      ),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
          _buildFilter(),
          if (_selectedIds.isNotEmpty)
            _buildBulkActions(),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : filteredRules.isEmpty
                    ? Center(
                        child: Text(
                          _rules.isEmpty
                              ? 'Henüz engelleme kuralı eklenmemiş.'
                              : 'Aramanızla eşleşen kural bulunamadı.',
                        ),
                      )
                    : ListView.builder(
                        itemCount: filteredRules.length,
                        itemBuilder: (context, index) {
                          final rule = filteredRules[index];

                          final id =
                              (rule['id'] as num).toInt();

                          final isActive =
                              rule['isActive'] as bool;

                          final selected =
                              _selectedIds.contains(id);

                          return Card(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            child: ListTile(
                              key: ValueKey(id),
                              onLongPress: () =>
                                  _toggleSelection(id),
                              onTap: _selectedIds.isNotEmpty
                                  ? () => _toggleSelection(id)
                                  : () => _editRule(rule),
                              leading: _selectedIds.isNotEmpty
                                  ? Checkbox(
                                      value: selected,
                                      onChanged: (_) =>
                                          _toggleSelection(id),
                                    )
                                  : Icon(
                                      isActive
                                          ? Icons.shield
                                          : Icons.shield_outlined,
                                      color: isActive
                                          ? Colors.green
                                          : Colors.grey,
                                    ),
                              title: Text(
                                '${rule['countryCode']} / '
                                '${rule['numberPattern']}',
                              ),
                              subtitle: Text(
                                (rule['description'] as String)
                                        .isEmpty
                                    ? 'Açıklama yok'
                                    : rule['description'] as String,
                              ),
                              trailing: _selectedIds.isNotEmpty
                                  ? null
                                  : Row(
                                      mainAxisSize:
                                          MainAxisSize.min,
                                      children: [
                                        Switch(
                                          value: isActive,
                                          onChanged: _updating
                                              ? null
                                              : (value) =>
                                                  _toggleRule(
                                                    id,
                                                    value,
                                                  ),
                                        ),
                                        IconButton(
                                          icon: const Icon(
                                            Icons.delete_outline,
                                          ),
                                          onPressed: _updating
                                              ? null
                                              : () =>
                                                  _deleteRule(id),
                                        ),
                                      ],
                                    ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
