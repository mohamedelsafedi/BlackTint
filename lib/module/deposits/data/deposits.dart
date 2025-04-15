class Deposits {
  Deposits({
      this.status, 
      this.data, 
      this.error,});

  Deposits.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(DepositData.fromJson(v));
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
  List<DepositData>? data;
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

class DepositData {
  DepositData({
      this.id, 
      this.userId, 
      this.depositNumber, 
      this.currency, 
      this.currencyCode, 
      this.amount, 
      this.currencyValue, 
      this.method, 
      this.txnid, 
      this.flutterId, 
      this.status, 
      this.createdAt, 
      this.updatedAt,
      this.paymentUrl,
  });

  DepositData.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    depositNumber = json['deposit_number'];
    currency = json['currency'];
    currencyCode = json['currency_code'];
    amount = json['amount'];
    currencyValue = json['currency_value'];
    method = json['method'];
    txnid = json['txnid'];
    flutterId = json['flutter_id'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    paymentUrl = json['payment_url'];
  }
  num? id;
  String? userId;
  dynamic depositNumber;
  String? currency;
  String? currencyCode;
  String? amount;
  String? currencyValue;
  String? method;
  String? txnid;
  String? flutterId;
  String? status;
  String? createdAt;
  String? updatedAt;
  String? paymentUrl;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['deposit_number'] = depositNumber;
    map['currency'] = currency;
    map['currency_code'] = currencyCode;
    map['amount'] = amount;
    map['currency_value'] = currencyValue;
    map['method'] = method;
    map['txnid'] = txnid;
    map['flutter_id'] = flutterId;
    map['status'] = status;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['payment_url'] = paymentUrl;
    return map;
  }

}