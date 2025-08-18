import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';

class LocalizationHelper {
  static AppLocalizations? _localizations;
  
  static void setLocalizations(AppLocalizations localizations) {
    _localizations = localizations;
  }
  
  static AppLocalizations? get localizations => _localizations;
  
  static String getString(BuildContext context, String Function(AppLocalizations) getter, {String fallback = ''}) {
    try {
      final loc = AppLocalizations.of(context);
      if (loc != null) {
        return getter(loc);
      }
      
      // Fallback to stored localizations
      if (_localizations != null) {
        return getter(_localizations!);
      }
      
      return fallback;
    } catch (e) {
      return fallback;
    }
  }
}
