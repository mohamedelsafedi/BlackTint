class Withdraw {
  Withdraw({
      this.status, 
      this.data, 
      this.error,});

  Withdraw.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(WithdrawData.fromJson(v));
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
  List<WithdrawData>? data;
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

class WithdrawData {
  WithdrawData({
      this.id, 
      this.amount, 
      this.method, 
      this.accEmail, 
      this.iban, 
      this.country, 
      this.accName, 
      this.address, 
      this.swift, 
      this.reference, 
      this.status,});

  WithdrawData.fromJson(dynamic json) {
    id = json['id'];
    amount = json['amount'];
    method = json['method'];
    accEmail = json['acc_email'];
    iban = json['iban'];
    country = json['country'];
    accName = json['acc_name'];
    address = json['address'];
    swift = json['swift'];
    reference = json['reference'];
    status = json['status'];
  }
  num? id;
  String? amount;
  String? method;
  String? accEmail;
  String? iban;
  String? country;
  String? accName;
  String? address;
  String? swift;
  String? reference;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['amount'] = amount;
    map['method'] = method;
    map['acc_email'] = accEmail;
    map['iban'] = iban;
    map['country'] = country;
    map['acc_name'] = accName;
    map['address'] = address;
    map['swift'] = swift;
    map['reference'] = reference;
    map['status'] = status;
    return map;
  }

}