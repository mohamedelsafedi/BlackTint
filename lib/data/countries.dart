import '../config/dependency.dart';

class Countries {
  Countries({
      this.status, 
      this.data, 
      this.error,});

  Countries.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Country.fromJson(v));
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
  List<Country>? data;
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

  static Countries? getCountries(){
    try{
      return instance.get<Countries>();
    } catch(e){
      return null;
    }
  }

}

class Country {
  Country({
      this.id, 
      this.countryCode, 
      this.countryName, 
      this.tax, 
      this.status, 
      this.states,});

  Country.fromJson(dynamic json) {
    id = json['id'];
    countryCode = json['country_code'];
    countryName = json['country_name'];
    tax = json['tax']?.toString();
    status = json['status']?.toString();
    if (json['states'] != null) {
      states = [];
      json['states'].forEach((v) {
        states?.add(States.fromJson(v));
      });
    }
  }
  num? id;
  String? countryCode;
  String? countryName;
  String? tax;
  String? status;
  List<States>? states;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['country_code'] = countryCode;
    map['country_name'] = countryName;
    map['tax'] = tax;
    map['status'] = status;
    if (states != null) {
      map['states'] = states?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class States {
  States({
      this.id, 
      this.countryId, 
      this.state, 
      this.tax, 
      this.status, 
      this.ownerId, 
      this.cities,});

  States.fromJson(dynamic json) {
    id = json['id'];
    countryId = json['country_id']?.toString();
    state = json['state'];
    tax = json['tax']?.toString();
    status = json['status']?.toString();
    ownerId = json['owner_id']?.toString();
    if (json['cities'] != null) {
      cities = [];
      json['cities'].forEach((v) {
        cities?.add(Cities.fromJson(v));
      });
    }
  }
  num? id;
  String? countryId;
  String? state;
  String? tax;
  String? status;
  String? ownerId;
  List<Cities>? cities;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['country_id'] = countryId;
    map['state'] = state;
    map['tax'] = tax;
    map['status'] = status;
    map['owner_id'] = ownerId;
    if (cities != null) {
      map['cities'] = cities?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Cities {
  Cities({
      this.id, 
      this.stateId, 
      this.cityName, 
      this.status,});

  Cities.fromJson(dynamic json) {
    id = json['id'];
    stateId = json['state_id']?.toString();
    cityName = json['city_name'];
    status = json['status']?.toString();
  }
  num? id;
  String? stateId;
  String? cityName;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['state_id'] = stateId;
    map['city_name'] = cityName;
    map['status'] = status;
    return map;
  }

}