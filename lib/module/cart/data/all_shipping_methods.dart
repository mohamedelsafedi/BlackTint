import 'package:king_commerce/module/cart/data/shipping_methods.dart';

class AllShippingMethods {
  AllShippingMethods({
      this.status, 
      this.data, 
      this.error,});

  AllShippingMethods.fromJson(dynamic json) {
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
    if (data != null) {
      map['data'] = data?.toJson();
    }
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
    if (json['shipping'] != null) {
      shipping = [];
      json['shipping'].forEach((v) {
        shipping?.add(ShipData.fromJson(v));
      });
    }
    if (json['packaging'] != null) {
      packaging = [];
      json['packaging'].forEach((v) {
        packaging?.add(ShipData.fromJson(v));
      });
    }
  }
  List<ShipData>? shipping;
  List<ShipData>? packaging;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (shipping != null) {
      map['shipping'] = shipping?.map((v) => v.toJson()).toList();
    }
    if (packaging != null) {
      map['packaging'] = packaging?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}
