class Messages {
  Messages({
      this.status, 
      this.data, 
      this.error,});

  Messages.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(MessageData.fromJson(v));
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
  List<MessageData>? data;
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

class MessageData {
  MessageData({
      this.id, 
      this.subject, 
      this.sentUser, 
      this.recievedUser, 
      this.message, 
      this.messages, 
      this.createdAt, 
      this.updatedAt,});

  MessageData.fromJson(dynamic json) {
    id = json['id'];
    subject = json['subject'];
    sentUser = json['sent_user'];
    recievedUser = json['recieved_user'];
    message = json['message'];
    if (json['messages'] != null) {
      messages = [];
      json['messages'].forEach((v) {
        messages?.add(Message.fromJson(v));
      });
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? subject;
  String? sentUser;
  String? recievedUser;
  String? message;
  List<Message>? messages;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['subject'] = subject;
    map['sent_user'] = sentUser;
    map['recieved_user'] = recievedUser;
    map['message'] = message;
    if (messages != null) {
      map['messages'] = messages?.map((v) => v.toJson()).toList();
    }
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}

class Message {
  Message({
      this.id, 
      this.conversationId, 
      this.sentUser, 
      this.recievedUser, 
      this.message, 
      this.createdAt, 
      this.updatedAt,});

  Message.fromJson(dynamic json) {
    id = json['id'];
    conversationId = json['conversation_id'];
    sentUser = json['sent_user'];
    recievedUser = json['recieved_user'];
    message = json['message'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? conversationId;
  String? sentUser;
  dynamic recievedUser;
  String? message;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['conversation_id'] = conversationId;
    map['sent_user'] = sentUser;
    map['recieved_user'] = recievedUser;
    map['message'] = message;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}