import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/app_settings.dart';
import 'package:king_commerce/data/auth.dart';

class ChangePointState {
  bool submitLoading;
  PageState pageState;
  Auth? auth = Auth.getAuth();
  AppSettings? appSettings = AppSettings.getSettings();


  ChangePointState({
    this.submitLoading = false,
    this.pageState = PageState.Loading,
  });

  ChangePointState init() {
    return ChangePointState();
  }

  ChangePointState clone({
    bool? submitLoading,
    PageState? pageState,
  }) {
    return ChangePointState(
      submitLoading: submitLoading ?? this.submitLoading,
      pageState: pageState ?? this.pageState,
    );
  }
}
