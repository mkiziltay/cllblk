import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/country_data.dart';
import '../services/call_blocker_service.dart';
import '../l10n/app_localizations.dart';

class AllowedNumberFormScreen extends StatefulWidget {
  const AllowedNumberFormScreen({super.key});

  @override
  State<AllowedNumberFormScreen> createState() =>
      _AllowedNumberFormScreenState();
}

class _AllowedNumberFormScreenState extends State<AllowedNumberFormScreen> {
  final _patternController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _selectedCountryCode = '+90';
  String _selectedIsoCode = 'TR';
  bool _isSaving = false;

  @override
  void dispose() {
    _patternController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _saveNumber() async {
    if (_isSaving) return;

    final l10n = AppLocalizations.of(context)!;
    final pattern = _patternController.text.trim();

    if (pattern.isEmpty) {
      _showMessage(l10n.numberPatternEmpty);
      return;
    }

    if (_selectedIsoCode.isEmpty) {
      _showMessage(l10n.countrySelectionRequired);
      return;
    }

    if (!RegExp(r'^[0-9*]+$').hasMatch(pattern)) {
      _showMessage(l10n.invalidNumberPattern);
      return;
    }

    if (pattern.length < 3) {
      _showMessage(l10n.numberPatternTooShort);
      return;
    }

    setState(() => _isSaving = true);

    try {
      await CallBlockerService.addAllowedNumber(
        countryCode: _selectedCountryCode,
        isoCode: _selectedIsoCode,
        numberPattern: pattern,
        description: _descriptionController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.allowedNumberSaved)));

      Navigator.pop(context, true);
    } on PlatformException catch (e) {
      if (!mounted) return;

      _showMessage(e.message ?? l10n.saveFailed);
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
      appBar: AppBar(title: Text(l10n.addAllowedNumber)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(l10n.addAllowedNumberDescription),

              const SizedBox(height: 24),

              DropdownButtonFormField<String>(
                initialValue: _selectedIsoCode,
                decoration: InputDecoration(
                  labelText: l10n.countryRegion,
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
                  hintText: '532*******',
                  prefixIcon: const Icon(Icons.phone),
                  border: const OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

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
                    const Text('532*******'),
                    const Text('***123****'),
                    const Text('********5860'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _descriptionController,
                maxLength: 100,
                decoration: InputDecoration(
                  labelText: l10n.numberDescription,
                  hintText: l10n.numberDescriptionHint,
                  prefixIcon: const Icon(Icons.description_outlined),
                  border: const OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _isSaving ? null : _saveNumber,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save),
                  label: Text(_isSaving ? l10n.saving : l10n.saveNumber),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
