import 'package:king_commerce/app_helper/enums.dart';

class SignInState {
  bool rememberMe = true;
  PageState pageState;


  SignInState({this.rememberMe = true,this.pageState = PageState.Initial});

  SignInState init() {
    return SignInState();
  }

  SignInState clone({bool? rememberMe,PageState? state}) {
    return SignInState(
      rememberMe: rememberMe ?? this.rememberMe,
      pageState: state ?? pageState
    );
  }
}
