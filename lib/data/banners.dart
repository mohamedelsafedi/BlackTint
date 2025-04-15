class Banners {
  Banners({
      this.status, 
      this.data, 
      this.error,});

  Banners.fromJson(dynamic json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  Data? data;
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

class Data {
  Data({
      this.image, 
      this.title, 
      this.text, 
      this.link,});

  Data.fromJson(dynamic json) {
    image = json['image'];
    title = json['title'];
    text = json['text'];
    link = json['link'];
  }
  String? image;
  String? title;
  String? text;
  String? link;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['image'] = image;
    map['title'] = title;
    map['text'] = text;
    map['link'] = link;
    return map;
  }

}