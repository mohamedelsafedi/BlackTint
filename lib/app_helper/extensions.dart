import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/config/dependency.dart';
import 'package:king_commerce/data/currencies.dart';
import 'package:king_commerce/theme/app_color.dart';

extension StringExtensions on String {
  get png => '$this.png';
  get jpg => '$this.jpg';
  get svg => '$this.svg';
  get gif => '$this.gif';

  String get price {
    CurrencyData data = instance.get<CurrencyData>();
    return '${data.sign}${actualPrice.toStringAsFixed(1)}';
  }

  String get priceWith2Decimal {
    CurrencyData data = instance.get<CurrencyData>();
    return '${data.sign}${actualPrice.toStringAsFixed(2)}';
  }

  String get currency {
    CurrencyData data = instance.get<CurrencyData>();
    return '${data.sign}$this';
  }

  double get actualPrice {
    CurrencyData data = instance.get<CurrencyData>();
    return data.value!.toDouble * toDouble;
  }

  int get toInt {
    try {
      return int.parse(this);
    } catch(e) {
      return toDouble.round();
    }
  }

  double get toDouble {
    try{
      return double.parse(this);
    } catch(e){
      return 0.0;
    }
  }

  List<String> get toList {
    List<String> list = [];
    try {
      json.decode(this).forEach((v) {
        list.add(v.toString());
      });
    } catch(e) {
      list.add(this);
    }
    return list;
  }

  Color get toColor {
    return AppColor.getColorFromColorCode(this);
  }
}

extension EnumExtension on ProductHighlight {
  String get getKey {
    switch(this){
      case ProductHighlight.newArrival:
        return 'latest';
      case ProductHighlight.trending:
        return 'trending';
      case ProductHighlight.bestSelling:
        return 'best';
      case ProductHighlight.popular:
        return 'featured';
      default:
        return '';
    }
  }
}