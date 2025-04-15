import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/auth.dart';

import '../../data/countries.dart';

class MyProfileState {
  Auth? auth;
  PageState pageState;
  Countries countries = Countries.getCountries()!;
  Country? country;
  Cities? cities;
  States? states;


  MyProfileState({this.pageState = PageState.Initial,this.auth, this.country, this.cities, this.states});

  MyProfileState init() {
    return MyProfileState(
      auth: Auth.getAuth()
    );
  }

  MyProfileState clone({PageState? pageState,Auth? auth,Country? country, Cities? cities, States? states}) {
    return MyProfileState(
      pageState: pageState ?? this.pageState,
      auth: auth ?? this.auth,
      states: states ?? this.states,
      cities: cities ?? this.cities,
      country: country ?? this.country
    );
  }
}
