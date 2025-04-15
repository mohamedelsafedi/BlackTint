class Coupon {
  Coupon({
      this.status, 
      this.data, 
      this.error,});

  Coupon.fromJson(dynamic json) {
    status = json['status'];
    data = json['data'] != null ? CouponData.fromJson(json['data']) : null;
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  CouponData? data;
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

class CouponData {
  CouponData({
      this.id, 
      this.code, 
      this.type, 
      this.price, 
      this.times, 
      this.used, 
      this.status, 
      this.startDate, 
      this.endDate, 
      this.couponType, 
      this.category, 
      this.subCategory, 
      this.childCategory,});

  CouponData.fromJson(dynamic json) {
    id = json['id'];
    code = json['code'];
    type = json['type'];
    price = json['price'];
    times = json['times'];
    used = json['used'];
    status = json['status'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    couponType = json['coupon_type'];
    category = json['category'];
    subCategory = json['sub_category'];
    childCategory = json['child_category'];
  }
  num? id;
  String? code;
  String? type;
  String? price;
  dynamic times;
  String? used;
  String? status;
  String? startDate;
  String? endDate;
  String? couponType;
  String? category;
  dynamic subCategory;
  dynamic childCategory;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['code'] = code;
    map['type'] = type;
    map['price'] = price;
    map['times'] = times;
    map['used'] = used;
    map['status'] = status;
    map['start_date'] = startDate;
    map['end_date'] = endDate;
    map['coupon_type'] = couponType;
    map['category'] = category;
    map['sub_category'] = subCategory;
    map['child_category'] = childCategory;
    return map;
  }

}