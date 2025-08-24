import 'package:king_commerce/data/auth.dart';

abstract class MyAccountEvent {}

class InitEvent extends MyAccountEvent {}
class DeleteAccountEvent extends MyAccountEvent {}   // ✅ جديد
class LogoutEvent extends MyAccountEvent {}
class SetAuthData extends MyAccountEvent {
  Auth auth;
  SetAuthData(this.auth);
}