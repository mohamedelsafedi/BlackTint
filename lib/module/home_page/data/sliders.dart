class Sliders {
  Sliders({
      this.status, 
      this.data, 
      this.error,});

  Sliders.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(SliderData.fromJson(v));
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
  List<SliderData>? data;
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

class SliderData {
  SliderData({
      this.id, 
      this.subtitle, 
      this.title, 
      this.smallText, 
      this.image, 
      this.redirectUrl, 
      this.createdAt, 
      this.updatedAt,});

  SliderData.fromJson(dynamic json) {
    id = json['id'];
    subtitle = json['subtitle'];
    title = json['title'];
    smallText = json['small_text'];
    image = json['image'];
    redirectUrl = json['redirect_url'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? subtitle;
  String? title;
  String? smallText;
  String? image;
  String? redirectUrl;
  dynamic createdAt;
  dynamic updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['subtitle'] = subtitle;
    map['title'] = title;
    map['small_text'] = smallText;
    map['image'] = image;
    map['redirect_url'] = redirectUrl;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}