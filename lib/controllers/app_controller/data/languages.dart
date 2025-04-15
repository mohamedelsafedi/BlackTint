import 'dart:ui';

import 'package:king_commerce/app_helper/assets.dart';

class Languages {
  Locale locale;
  String name, flag;

  Languages({required this.locale, required this.name, required this.flag});

  static List<Languages> get languages => [
    Languages(locale: const Locale('en'), name: 'English', flag: Assets.en),
    Languages(locale: const Locale('bn'), name: 'বাংলা', flag: Assets.bn),
  ];
}