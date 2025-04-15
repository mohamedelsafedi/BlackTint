abstract class DepositsEvent {}

class InitEvent extends DepositsEvent {}
class AddDepositEvent extends DepositsEvent {
  Map<String,String> body;

  AddDepositEvent(this.body);
}