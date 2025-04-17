import 'package:king_commerce/app_helper/extensions.dart';

class ShippingMethods {
  ShippingMethods({
      this.status, 
      this.data, 
      this.error,});

  ShippingMethods.fromJson(dynamic json) {
    status = json['status'];
    data = json['data'] != null ? ShippingData.fromJson(json['data']) : null;
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  ShippingData? data;
  List<dynamic>? error;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    if (error != null) {
      map['error'] = error?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class ShippingData {
  ShippingData({
      this.shipping, 
      this.packaging,});

  ShippingData.fromJson(dynamic json) {
    if(json['shipping'] != null){
      shipping = {};
      Map<String, dynamic> data = json['shipping'];
      for (var element in data.keys) {
        List<ShipData> sd = [];
        data[element].forEach((v) {
          sd.add(ShipData.fromJson(v));
        });
        shipping![element.toString().toInt.toString()] = sd;
      }
    }
    if(json['packaging'] != null){
      packaging = {};
      Map<String, dynamic> data = json['packaging'];
      for (var element in data.keys) {
        List<ShipData> sd = [];
        data[element].forEach((v) {
          sd.add(ShipData.fromJson(v));
        });
        packaging![element.toString().toInt.toString()] = sd;
      }
    }
  }
  Map<String, List<ShipData>>? shipping;
  Map<String, List<ShipData>>? packaging;

}

class ShipData {
ShipData({
      this.id, 
      this.userId, 
      this.title, 
      this.subtitle, 
      this.price,});

ShipData.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id']?.toString() ?? '';
    title = json['title']?.toString() ?? '';
    subtitle = json['subtitle']?.toString() ?? '';
    price = json['price']?.toString() ?? '';
  }
  num? id;
  String? userId;
  String? title;
  String? subtitle;
  String? price;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['title'] = title;
    map['subtitle'] = subtitle;
    map['price'] = price;
    return map;
  }

}
