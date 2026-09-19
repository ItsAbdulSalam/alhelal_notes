import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleCubit extends Cubit<Locale> {
  static const String _prefKey = 'selected_locale';

  LocaleCubit() : super(_getDeviceLocale()) {
    loadSavedLocale();
  }

  // 1. تحديد لغة الجهاز الافتراضية عند أول تشغيل
  static Locale _getDeviceLocale() {
    final deviceCode = ui.PlatformDispatcher.instance.locale.languageCode;
    if (deviceCode == 'ar' || deviceCode == 'tr') {
      return Locale(deviceCode);
    }
    return const Locale('en');
  }

  // 2. تحميل اللغة المحفوظة إن وجدت، وإلا اعتماد لغة الجهاز
  Future<void> loadSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final savedCode = prefs.getString(_prefKey);

    if (savedCode != null) {
      emit(Locale(savedCode));
    } else {
      emit(_getDeviceLocale());
    }
  }

  // 3. حفظ وتغيير اللغة يدوياً من الإعدادات
  Future<void> changeLocale(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, languageCode);
    emit(Locale(languageCode));
  }
}