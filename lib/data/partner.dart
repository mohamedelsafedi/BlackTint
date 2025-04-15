class Partner {
  Partner({
      this.status, 
      this.data, 
      this.error,});

  Partner.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(PartnerData.fromJson(v));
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
  List<PartnerData>? data;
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

class PartnerData {
  PartnerData({
      this.id, 
      this.image, 
      this.link,});

  PartnerData.fromJson(dynamic json) {
    id = json['id'];
    image = json['image'];
    link = json['link'];
  }
  num? id;
  String? image;
  String? link;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['image'] = image;
    map['link'] = link;
    return map;
  }

}