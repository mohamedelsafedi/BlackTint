import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/Widgets/dialog_button.dart';
import 'package:king_commerce/config/dependency.dart';
import 'package:king_commerce/data/currencies.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/deposits/bloc/deposits_bloc.dart';
import 'package:king_commerce/module/deposits/bloc/deposits_event.dart';
import 'package:king_commerce/module/deposits/bloc/deposits_state.dart';
import 'package:king_commerce/utils/app_constant.dart';
class AddDeposit extends StatelessWidget {
  DepositsBloc bloc;

  AddDeposit(this.bloc);

  GlobalKey<FormState> formKey=GlobalKey();
  TextEditingController amount=TextEditingController();
  

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DepositsBloc, DepositsState>(
      bloc: bloc,
      builder: (context, state) {
        return AbsorbPointer(
          absorbing: state.addDepositLoading,
          child: Form(
            key: formKey,
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              children: [
                DefaultTextField(
                  controller: amount,
                  label: appLanguage().amount,
                  textInputType: const TextInputType.numberWithOptions(decimal: true,),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                ),
                16.verticalSpace,
                DialogButton(
                  isLoading:state.addDepositLoading,
                  onTap: (state){
                    if(!state){
                      Navigator.pop(context);
                    } else {
                      if(formKey.currentState!.validate()){
                        CurrencyData cd = instance.get<CurrencyData>();
                        bloc.add(AddDepositEvent(
                            {
                              AppConstant.amount:amount.text,
                              AppConstant.currency_code:cd.name!
                            }
                        ));
                      }
                    }
                  },
                  positiveButton: appLanguage(context).submit,
                  negativeButton: appLanguage(context).cancel
                ),
              ],
            ),
          ),
        );
      },
    );
  }

}
