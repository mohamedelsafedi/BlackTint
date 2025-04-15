class Transactions {
  Transactions({
      this.status, 
      this.data, 
      this.error,});

  Transactions.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(TransactionData.fromJson(v));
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
  List<TransactionData>? data;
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

class TransactionData {
  TransactionData({
      this.id, 
      this.userId, 
      this.rewardPoint, 
      this.rewardDolar, 
      this.txnNumber, 
      this.amount, 
      this.currencySign, 
      this.currencyCode, 
      this.currencyValue, 
      this.method, 
      this.txnid, 
      this.details, 
      this.type, 
      this.createdAt, 
      this.updatedAt,});

  TransactionData.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    rewardPoint = json['reward_point'];
    rewardDolar = json['reward_dolar'];
    txnNumber = json['txn_number'];
    amount = json['amount'];
    currencySign = json['currency_sign'];
    currencyCode = json['currency_code'];
    currencyValue = json['currency_value'];
    method = json['method'];
    txnid = json['txnid'];
    details = json['details'];
    type = json['type'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? userId;
  String? rewardPoint;
  String? rewardDolar;
  String? txnNumber;
  String? amount;
  String? currencySign;
  String? currencyCode;
  String? currencyValue;
  String? method;
  String? txnid;
  String? details;
  String? type;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['reward_point'] = rewardPoint;
    map['reward_dolar'] = rewardDolar;
    map['txn_number'] = txnNumber;
    map['amount'] = amount;
    map['currency_sign'] = currencySign;
    map['currency_code'] = currencyCode;
    map['currency_value'] = currencyValue;
    map['method'] = method;
    map['txnid'] = txnid;
    map['details'] = details;
    map['type'] = type;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}