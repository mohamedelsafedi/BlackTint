import 'package:king_commerce/data/app_settings.dart';
import 'package:king_commerce/data/auth.dart';

class MyAccountState {
  Auth? auth;
  AppSettings? appSettings = AppSettings.getSettings();


  MyAccountState({this.auth});

  MyAccountState init() {
    auth = Auth.getAuth();
    return MyAccountState(auth: auth);
  }

  MyAccountState clone({Auth? auth}) {
    return MyAccountState(
      auth: auth ?? this.auth,
    );
  }
}
