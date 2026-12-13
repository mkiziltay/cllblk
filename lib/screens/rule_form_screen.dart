import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/country_data.dart';
import '../services/call_blocker_service.dart';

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

      // Eski Türkiye kayıtlarını otomatik tanı.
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

    final pattern = _patternController.text.trim();

    if (pattern.isEmpty) {
      _showMessage('Numara şablonu boş olamaz.');
      return;
    }
    if (_selectedIsoCode.isEmpty) {
      _showMessage('Lütfen ülke seçimini yapın.');
      return;
    }

    if (!RegExp(r'^[0-9*]+$').hasMatch(pattern)) {
      _showMessage('Yalnızca rakam ve * kullanabilirsiniz.');
      return;
    }

    if (pattern.length < 3) {
      _showMessage('Şablon en az 3 karakter olmalıdır.');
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

      _showMessage(
        _isEditing
            ? 'Kural başarıyla güncellendi.'
            : 'Kural başarıyla kaydedildi.',
      );

      Navigator.pop(context, true);
    } on PlatformException catch (e) {
      if (!mounted) return;

      _showMessage(e.message ?? 'İşlem gerçekleştirilemedi.');
    } catch (e) {
      if (!mounted) return;

      _showMessage('Beklenmeyen hata: $e');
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
    final seenCodes = <String>{};

    final dropdownCountries = supportedCountries
        .where((country) => seenCodes.add(country.dialCode))
        .toList();

    // Daha önce kaydedilmiş ancak listede bulunmayan
    // bir ülke kodu varsa mevcut seçimi koru.
    if (!seenCodes.contains(_selectedCountryCode)) {
      dropdownCountries.add(
        CountryData(
          name: 'Diğer ülke',
          dialCode: _selectedCountryCode,
          isoCode: _selectedIsoCode,
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? 'Engelleme Kuralını Düzenle' : 'Yeni Engelleme Kuralı',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            _isEditing ? 'Mevcut engelleme kuralının bilgilerini düzenleyin.' : 'Engellemek istediğiniz telefon numarası için bir şablon oluşturun.',
          ),

          const SizedBox(height: 24),

          DropdownButtonFormField<String>(
            initialValue: _selectedIsoCode.isEmpty ? null : _selectedIsoCode,
            decoration: const InputDecoration(
              labelText: 'Ülke / Bölge',
              hintText: 'Ülke seçin',
              prefixIcon: Icon(Icons.public),
              border: OutlineInputBorder(),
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
            decoration: const InputDecoration(
              labelText: 'Numara şablonu',
              hintText: '850*******',
              prefixIcon: Icon(Icons.phone),
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Joker karakter kullanımı',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 6),
                Text('* işareti herhangi bir rakamı temsil eder.'),
                Text('Örnek: 850*******'),
                Text('Örnek: ***903****'),
                Text('Örnek: ********5860'),
              ],
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: _descriptionController,
            maxLength: 100,
            decoration: const InputDecoration(
              labelText: 'Kural açıklaması',
              hintText: 'Örneğin: İstenmeyen çağrılar',
              prefixIcon: Icon(Icons.description_outlined),
              border: OutlineInputBorder(),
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
                    ? 'Kaydediliyor...'
                    : _isEditing
                    ? 'Değişiklikleri Kaydet'
                    : 'Kuralı Kaydet',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
