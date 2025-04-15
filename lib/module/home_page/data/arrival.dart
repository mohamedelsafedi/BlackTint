class Arrival {
  Arrival({
      this.status, 
      this.data, 
      this.error,});

  Arrival.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(ArrivalData.fromJson(v));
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
  List<ArrivalData>? data;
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

class ArrivalData {
  ArrivalData({
      this.id, 
      this.title, 
      this.header, 
      this.photo, 
      this.upSale, 
      this.url, 
      this.createdAt, 
      this.updatedAt,});

  ArrivalData.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    header = json['header'];
    photo = json['photo'];
    upSale = json['up_sale'];
    url = json['url'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? title;
  String? header;
  String? photo;
  String? upSale;
  String? url;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['header'] = header;
    map['photo'] = photo;
    map['up_sale'] = upSale;
    map['url'] = url;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}