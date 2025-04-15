class TopicBanners {
  TopicBanners({
      this.status, 
      this.data, 
      this.error,});

  TopicBanners.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(TopicBannerData.fromJson(v));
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
  List<TopicBannerData>? data;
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

class TopicBannerData {
  TopicBannerData({
      this.id, 
      this.image, 
      this.link, 
      this.title, 
      this.text,});

  TopicBannerData.fromJson(dynamic json) {
    id = json['id'];
    image = json['image'];
    link = json['link'];
    title = json['title'];
    text = json['text'];
  }
  num? id;
  String? image;
  String? link;
  String? title;
  String? text;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['image'] = image;
    map['link'] = link;
    map['title'] = title;
    map['text'] = text;
    return map;
  }

}