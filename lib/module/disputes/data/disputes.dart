class Disputes {
  Disputes({
      this.status, 
      this.data, 
      this.error,});

  Disputes.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(DisputeData.fromJson(v));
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
  List<DisputeData>? data;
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

class DisputeData {
  DisputeData({
      this.id, 
      this.userId, 
      this.subject, 
      this.message, 
      this.type, 
      this.orderNumber, 
      this.messages, 
      this.createdAt, 
      this.updatedAt,});

  DisputeData.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    subject = json['subject'];
    message = json['message'];
    type = json['type'];
    orderNumber = json['order_number'];
    if (json['messages'] != null) {
      messages = [];
      json['messages'].forEach((v) {
        messages?.add(Messages.fromJson(v));
      });
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? userId;
  String? subject;
  String? message;
  String? type;
  String? orderNumber;
  List<Messages>? messages;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['subject'] = subject;
    map['message'] = message;
    map['type'] = type;
    map['order_number'] = orderNumber;
    if (messages != null) {
      map['messages'] = messages?.map((v) => v.toJson()).toList();
    }
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}

class Messages {
  Messages({
      this.id, 
      this.userId, 
      this.conversationId, 
      this.message, 
      this.createdAt, 
      this.updatedAt,});

  Messages.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'].toString();
    conversationId = json['conversation_id'];
    message = json['message'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? userId;
  String? conversationId;
  String? message;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['conversation_id'] = conversationId;
    map['message'] = message;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}