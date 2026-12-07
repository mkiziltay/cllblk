
class CountryData {
  final String name;
  final String dialCode;

  const CountryData({
    required this.name,
    required this.dialCode,
  });
}

const List<CountryData> supportedCountries = [
  CountryData(name: 'Türkiye', dialCode: '+90'),
  CountryData(name: 'Amerika Birleşik Devletleri', dialCode: '+1'),
  CountryData(name: 'Birleşik Krallık', dialCode: '+44'),
  CountryData(name: 'Almanya', dialCode: '+49'),
  CountryData(name: 'Fransa', dialCode: '+33'),
  CountryData(name: 'İtalya', dialCode: '+39'),
  CountryData(name: 'İspanya', dialCode: '+34'),
  CountryData(name: 'Hollanda', dialCode: '+31'),
  CountryData(name: 'Belçika', dialCode: '+32'),
  CountryData(name: 'Avusturya', dialCode: '+43'),
  CountryData(name: 'İsviçre', dialCode: '+41'),
  CountryData(name: 'Rusya', dialCode: '+7'),
  CountryData(name: 'Azerbaycan', dialCode: '+994'),
  CountryData(name: 'Gürcistan', dialCode: '+995'),
  CountryData(name: 'Yunanistan', dialCode: '+30'),
  CountryData(name: 'Bulgaristan', dialCode: '+359'),
  CountryData(name: 'Romanya', dialCode: '+40'),
  CountryData(name: 'Polonya', dialCode: '+48'),
  CountryData(name: 'Portekiz', dialCode: '+351'),
  CountryData(name: 'Kanada', dialCode: '+1'),
  CountryData(name: 'Avustralya', dialCode: '+61'),
  CountryData(name: 'Japonya', dialCode: '+81'),
  CountryData(name: 'Çin', dialCode: '+86'),
  CountryData(name: 'Hindistan', dialCode: '+91'),
  CountryData(name: 'Birleşik Arap Emirlikleri', dialCode: '+971'),
  CountryData(name: 'Suudi Arabistan', dialCode: '+966'),
  CountryData(name: 'İran', dialCode: '+98'),
  CountryData(name: 'Brezilya', dialCode: '+55'),
  CountryData(name: 'Meksika', dialCode: '+52'),
  CountryData(name: 'Güney Kore', dialCode: '+82'),
  CountryData(name: 'Ukrayna', dialCode: '+380'),
];
