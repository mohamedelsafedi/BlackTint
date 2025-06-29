// 


class Countries {
  Countries({
    this.status,
    this.data,
    this.error,
  });

  bool? status;
  List<CountryData>? data;
  List<dynamic>? error;

  Countries.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(CountryData.fromJson(v));
      });
    }
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    if (error != null) {
      map['error'] = error;
    }
    return map;
  }
}
class CountryData {
  CountryData({
    this.id,
    this.countryCode,
    this.countryName,
    this.tax,
    this.status,
    this.states,
  });

  num? id;
  String? countryCode;
  String? countryName;
  String? tax;
  String? status;
  List<States>? states;

  CountryData.fromJson(dynamic json) {
    id = json['id'];
    countryCode = json['country_code']?.toString();
    countryName = json['country_name']?.toString();
    tax = json['tax']?.toString();
    status = json['status']?.toString();
    if (json['states'] != null) {
      states = [];
      json['states'].forEach((v) {
        states?.add(States.fromJson(v));
      });
    }
  }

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
    this.cities,
  });

  num? id;
  String? countryId;
  String? state;
  String? tax;
  String? status;
  String? ownerId;
  List<City>? cities;

  States.fromJson(dynamic json) {
    id = json['id'];
    countryId = json['country_id']?.toString();
    state = json['state']?.toString();
    tax = json['tax']?.toString();
    status = json['status']?.toString();
    ownerId = json['owner_id']?.toString();
    if (json['cities'] != null) {
      cities = [];
      json['cities'].forEach((v) {
        cities?.add(City.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['country_id'] = countryId;
    map['state'] = state;
    map['tax'] = tax;
    map['status'] = status;
    map['owner_id'] = ownerId;
    if (cities != null) {
      map['cities'] = cities?.map((e) => e.toJson()).toList();
    }
    return map;
  }
}
class City {
  City({
    this.id,
    this.stateId,
    this.cityName,
    this.status,
  });

  num? id;
  String? stateId;
  String? cityName;
  String? status;

  City.fromJson(dynamic json) {
    id = json['id'];
    stateId = json['state_id']?.toString();
    cityName = json['city_name']?.toString();
    status = json['status']?.toString();
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['state_id'] = stateId;
    map['city_name'] = cityName;
    map['status'] = status;
    return map;
  }
}
