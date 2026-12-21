/// Fixed choices offered in onboarding and settings.
library;

class Region {
  const Region(this.code, this.name, this.currency, this.services);
  final String code;
  final String name;
  final String currency;

  /// Shown first in this region.
  final List<String> services;
}

const _global = ['Netflix', 'Prime Video', 'Apple TV', 'Disney+'];

const regions = [
  Region('IN', 'India', '₹', [
    'Netflix',
    'Prime Video',
    'JioHotstar',
    'SonyLIV',
    'ZEE5',
    'Apple TV',
  ]),
  Region('US', 'United States', r'$', [
    ..._global,
    'HBO Max',
    'Hulu',
    'Paramount+',
    'Peacock',
  ]),
  Region('GB', 'United Kingdom', '£', [..._global, 'NOW', 'Paramount+']),
  Region('CA', 'Canada', r'$', [..._global, 'Crave', 'Paramount+']),
  Region('AU', 'Australia', r'$', [..._global, 'Stan', 'Binge']),
  Region('DE', 'Germany', '€', [..._global, 'WOW']),
  Region('FR', 'France', '€', [..._global, 'Canal+']),
  Region('ES', 'Spain', '€', [..._global, 'Movistar Plus+']),
  Region('BR', 'Brazil', r'R$', [..._global, 'Globoplay']),
  Region('JP', 'Japan', '¥', [..._global, 'U-NEXT']),
  Region('KR', 'South Korea', '₩', [..._global, 'TVING']),
];

Region regionFor(String code) =>
    regions.firstWhere((r) => r.code == code, orElse: () => regions.first);

const audioLanguages = [
  'Hindi',
  'English',
  'Tamil',
  'Telugu',
  'Gujarati',
  'Malayalam',
  'Kannada',
  'Bengali',
  'Marathi',
  'Japanese',
  'Korean',
  'Spanish',
  'French',
  'German',
];
