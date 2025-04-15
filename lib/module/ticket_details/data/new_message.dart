import 'package:king_commerce/module/disputes/data/disputes.dart';

class NewMessage {
  NewMessage({
      this.status, 
      this.data, 
      this.error,});

  NewMessage.fromJson(dynamic json) {
    status = json['status'];
    data = json['data'] != null ? Messages.fromJson(json['data']) : null;
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  Messages? data;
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
