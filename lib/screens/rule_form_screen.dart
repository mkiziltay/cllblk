import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/country_data.dart';
import '../services/call_blocker_service.dart';
import '../l10n/app_localizations.dart';

class RuleFormScreen extends StatefulWidget {
  final Map<String, dynamic>? existingRule;

  const RuleFormScreen({super.key, this.existingRule});

  @override
  State<RuleFormScreen> createState() => _RuleFormScreenState();
}

class _RuleFormScreenState extends State<RuleFormScreen> {
  final _patternController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _selectedCountryCode = '+90';
  String _selectedIsoCode = 'TR';
  bool _isSaving = false;

  bool get _isEditing => widget.existingRule != null;

  @override
  void initState() {
    super.initState();

    final rule = widget.existingRule;

    if (rule != null) {
      _selectedCountryCode = rule['countryCode'] as String;
      _selectedIsoCode = rule['isoCode'] as String? ?? '';

      if (_selectedIsoCode.isEmpty && _selectedCountryCode == '+90') {
        _selectedIsoCode = 'TR';
      }

      _patternController.text = rule['numberPattern'] as String;
      _descriptionController.text = rule['description'] as String? ?? '';
    }
  }

  @override
  void dispose() {
    _patternController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _saveRule() async {
    if (_isSaving) return;

    final l10n = AppLocalizations.of(context)!;
    final pattern = _patternController.text.trim();

    if (pattern.isEmpty) {
      _showMessage(l10n.patternEmpty);
      return;
    }

    if (_selectedIsoCode.isEmpty) {
      _showMessage(l10n.selectCountry);
      return;
    }

    if (!RegExp(r'^[0-9*]+$').hasMatch(pattern)) {
      _showMessage(l10n.invalidPattern);
      return;
    }

    if (pattern.length < 3) {
      _showMessage(l10n.patternTooShort);
      return;
    }

    setState(() => _isSaving = true);

    try {
      if (_isEditing) {
        final rule = widget.existingRule!;

        await CallBlockerService.updateRule(
          id: (rule['id'] as num).toInt(),
          countryCode: _selectedCountryCode,
          isoCode: _selectedIsoCode,
          numberPattern: pattern,
          description: _descriptionController.text.trim(),
          isActive: rule['isActive'] as bool? ?? true,
          createdAt: (rule['createdAt'] as num).toInt(),
        );
      } else {
        await CallBlockerService.addRule(
          countryCode: _selectedCountryCode,
          isoCode: _selectedIsoCode,
          numberPattern: pattern,
          description: _descriptionController.text.trim(),
        );
      }

      if (!mounted) return;

      _showMessage(_isEditing ? l10n.ruleUpdated : l10n.ruleSaved);

      Navigator.pop(context, true);
    } on PlatformException catch (e) {
      if (!mounted) return;
      _showMessage(e.message ?? l10n.operationFailed);
    } catch (e) {
      if (!mounted) return;
      _showMessage('${l10n.unexpectedError}: $e');
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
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
      appBar: AppBar(
        title: Text(_isEditing ? l10n.editBlockingRule : l10n.newBlockingRule),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                _isEditing
                    ? l10n.editRuleDescription
                    : l10n.createRuleDescription,
              ),

              const SizedBox(height: 24),

              DropdownButtonFormField<String>(
                initialValue: _selectedIsoCode.isEmpty
                    ? null
                    : _selectedIsoCode,
                decoration: InputDecoration(
                  labelText: l10n.countryRegion,
                  hintText: l10n.selectCountry,
                  prefixIcon: const Icon(Icons.public),
                  border: const OutlineInputBorder(),
                ),
                isExpanded: true,
                items: supportedCountries.map((country) {
                  return DropdownMenuItem<String>(
                    value: country.isoCode,
                    child: Text(
                      '${country.name} (${country.dialCode})',
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }).toList(),
                onChanged: _isSaving
                    ? null
                    : (value) {
                        if (value == null) return;

                        final country = supportedCountries.firstWhere(
                          (country) => country.isoCode == value,
                        );

                        setState(() {
                          _selectedIsoCode = country.isoCode;
                          _selectedCountryCode = country.dialCode;
                        });
                      },
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _patternController,
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9*]')),
                ],
                decoration: InputDecoration(
                  labelText: l10n.numberPattern,
                  hintText: '850*******',
                  prefixIcon: const Icon(Icons.phone),
                  border: const OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.wildcardUsage,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(l10n.wildcardDescription),
                    Text('${l10n.example}: 850*******'),
                    Text('${l10n.example}: ***903****'),
                    Text('${l10n.example}: ********5860'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _descriptionController,
                maxLength: 100,
                decoration: InputDecoration(
                  labelText: l10n.ruleDescription,
                  hintText: l10n.ruleDescriptionHint,
                  prefixIcon: const Icon(Icons.description_outlined),
                  border: const OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _isSaving ? null : _saveRule,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(_isEditing ? Icons.save : Icons.add),
                  label: Text(
                    _isSaving
                        ? l10n.saving
                        : _isEditing
                        ? l10n.saveChanges
                        : l10n.saveRule,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
