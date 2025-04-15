import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/data/page_settings.dart';

class ContactUsState {
  Auth? auth = Auth.getAuth();
  PageSettings? pageSettings = PageSettings.getData();
  PageState pageState;


  ContactUsState({this.pageState = PageState.Initial});

  ContactUsState init() {
    return ContactUsState();
  }

  ContactUsState clone({PageState? pageState}) {
    return ContactUsState(
      pageState: pageState ?? this.pageState
    );
  }
}
