class Orders {
  Orders({
      this.status, 
      this.data, 
      this.error,});

  Orders.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(OrderData.fromJson(v));
      });
    }
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  List<OrderData>? data;
  List<dynamic>? error;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    if (error != null) {
      map['error'] = error?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class OrderData {
  OrderData({
      this.id, 
      this.number, 
      this.total, 
      this.status, 
      this.details, 
      this.createdAt, 
      this.updatedAt,});

  OrderData.fromJson(dynamic json) {
    id = json['id'];
    number = json['number'];
    total = json['total'];
    status = json['status'];
    details = json['details'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? number;
  String? total;
  String? status;
  String? details;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['number'] = number;
    map['total'] = total;
    map['status'] = status;
    map['details'] = details;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}