// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'ஹாபிட் வாலெட் லைட்';

  @override
  String get transactions => 'பரிவர்த்தனைகள்';

  @override
  String get monthlySummary => 'மாதச் சுருக்கம்';

  @override
  String get addTransaction => 'பரிவர்த்தனை சேர்க்க';

  @override
  String get editTransaction => 'பரிவர்த்தனை திருத்தம்';

  @override
  String get categoryBreakdown => 'வகை வாரியாக';

  @override
  String items(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உருப்புகள்',
      one: '1 உருப்பு',
    );
    return '$_temp0';
  }
}
