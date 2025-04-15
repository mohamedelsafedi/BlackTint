import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/config/dependency.dart';
import 'package:king_commerce/main.dart';

class Auth {
  Auth({
      this.status, 
      this.data, 
      this.error,});

  Auth.fromJson(dynamic json) {
    status = json['status'];
    data = json['data'] != null ? AuthData.fromJson(json['data']) : null;
    if (json['error'] != null) {
      error = [];
      try{
        json['error'].forEach((v) {
          error?.add(v);
        });
      } catch(e){
        error?.add(appLanguage().somethingWentWrong);
      }
    }
  }
  bool? status;
  AuthData? data;
  var error;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    if (error != null) {
      map['error'] = error;
    }
    return map;
  }

  static Auth? getAuth(){
    try{
      return instance.get<Auth>();
    } catch(e){
      return null;
    }
  }

}

class AuthData {
  AuthData({
      this.token, 
      this.user,});

  AuthData.fromJson(dynamic json) {
    token = json['token'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }
  String? token;
  User? user;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['token'] = token;
    if (user != null) {
      map['user'] = user?.toJson();
    }
    return map;
  }

}

class User {
  User({
      this.id, 
      this.fullName, 
      this.phone, 
      this.email, 
      this.fax, 
      this.propic, 
      this.zipCode, 
      this.city, 
      this.country, 
      this.cityId,
      this.stateId,
      this.address,
      this.balance, 
      this.reword,
      this.emailVerified,
      this.affilateCode, 
      this.affilateIncome, 
      this.affilateLink,
      this.ban,});

  User.fromJson(dynamic json) {
    id = json['id'];
    fullName = json['full_name'];
    phone = json['phone'];
    email = json['email'];
    fax = json['fax'];
    propic = json['propic'];
    zipCode = json['zip_code'];
    city = json['city'];
    cityId = json['city_id'];
    stateId = json['state_id'];
    country = json['country'];
    address = json['address'];
    balance = json['balance'];
    reword = json['reword'];
    emailVerified = json['email_verified'];
    affilateCode = json['affilate_code'];
    affilateIncome = json['affilate_income'];
    affilateLink = json['affilate_link'];
    ban = json['ban'];
  }
  num? id;
  String? fullName;
  String? phone;
  String? email;
  String? fax;
  String? propic;
  String? zipCode;
  String? city;
  String? cityId;
  String? stateId;
  String? country;
  String? address;
  String? balance;
  String? reword;
  String? emailVerified;
  String? affilateCode;
  String? affilateLink;
  String? affilateIncome;
  String? ban;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['full_name'] = fullName;
    map['phone'] = phone;
    map['email'] = email;
    map['fax'] = fax;
    map['propic'] = propic;
    map['zip_code'] = zipCode;
    map['city'] = city;
    map['city_id'] = cityId;
    map['state_id'] = stateId;
    map['country'] = country;
    map['address'] = address;
    map['balance'] = balance;
    map['reword'] = reword;
    map['email_verified'] = emailVerified;
    map['affilate_code'] = affilateCode;
    map['affilate_link'] = affilateLink;
    map['affilate_income'] = affilateIncome;
    map['ban'] = ban;
    return map;
  }

}