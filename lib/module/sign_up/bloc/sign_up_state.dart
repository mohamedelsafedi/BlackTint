import 'package:king_commerce/app_helper/enums.dart';

import '../../../data/countries.dart';

class SignUpState {
  bool rememberMe = true;
  PageState pageState;
  Countries countries = Countries.getCountries()!;
  Country? country;
  Cities? cities;
  States? states;


  SignUpState({this.rememberMe = true,this.pageState = PageState.Initial, this.country, this.cities, this.states});

  SignUpState init() {
    return SignUpState();
  }

  SignUpState clone({bool? rememberMe,PageState? state}) {
    
    return SignUpState(
      rememberMe: rememberMe ?? this.rememberMe,
      pageState: state ?? pageState,
      country: country,
      cities: cities,
      states: states
    );
  }
}
