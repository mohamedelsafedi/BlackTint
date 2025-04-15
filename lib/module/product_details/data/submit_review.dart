import 'package:king_commerce/data/product_details.dart';

class SubmitReview {
  SubmitReview({
      this.status, 
      this.data, 
      this.error,});

  SubmitReview.fromJson(dynamic json) {
    status = json['status'];
    data = json['data'] != null ? Reviews.fromJson(json['data']) : null;
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  Reviews? data;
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
