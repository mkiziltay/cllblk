import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/country_data.dart';
import '../services/call_blocker_service.dart';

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
      await CallBlockerService.addAllowedNumber(
        countryCode: _selectedCountryCode,
        isoCode: _selectedIsoCode,
        numberPattern: pattern,
        description: _descriptionController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('İzin verilen numara başarıyla kaydedildi.'),
        ),
      );

      Navigator.pop(context, true);
    } on PlatformException catch (e) {
      if (!mounted) return;

      _showMessage(e.message ?? 'Kayıt gerçekleştirilemedi.');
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
      appBar: AppBar(title: const Text('İzin Verilen Numara Ekle')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Arama engelleme kurallarından muaf tutmak '
            'istediğiniz telefon numarasını tanımlayın.',
          ),

          const SizedBox(height: 24),

          DropdownButtonFormField<String>(
            initialValue: _selectedIsoCode,
            decoration: const InputDecoration(
              labelText: 'Ülke / Bölge',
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
              labelText: 'Telefon numarası şablonu',
              hintText: '532*******',
              prefixIcon: Icon(Icons.phone),
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 12),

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
                Text('Örnek: 532*******'),
                Text('Örnek: ***123****'),
                Text('Örnek: ********5860'),
              ],
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: _descriptionController,
            maxLength: 100,
            decoration: const InputDecoration(
              labelText: 'Numara açıklaması',
              hintText: 'Örneğin: Aile, İş, Önemli kişi',
              prefixIcon: Icon(Icons.description_outlined),
              border: OutlineInputBorder(),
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
              label: Text(_isSaving ? 'Kaydediliyor...' : 'Numarayı Kaydet'),
            ),
          ),
        ],
      ),
    );
  }
}
