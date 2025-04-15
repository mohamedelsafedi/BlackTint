class Deal {
  Deal({
      this.status, 
      this.data, 
      this.error,});

  Deal.fromJson(dynamic json) {
    status = json['status'];
    data = json['data'] != null ? DealData.fromJson(json['data']) : null;
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  DealData? data;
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

class DealData {
  DealData({
      this.title, 
      this.dealDetails, 
      this.time, 
      this.image, 
      this.link,});

  DealData.fromJson(dynamic json) {
    title = json['title'];
    dealDetails = json['deal_details'];
    time = json['time'];
    image = json['image'];
    link = json['link'];
  }
  String? title;
  String? dealDetails;
  String? time;
  String? image;
  dynamic link;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = title;
    map['deal_details'] = dealDetails;
    map['time'] = time;
    map['image'] = image;
    map['link'] = link;
    return map;
  }

}