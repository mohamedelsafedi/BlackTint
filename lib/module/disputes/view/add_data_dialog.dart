import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/disputes/bloc/disputes_bloc.dart';
import 'package:king_commerce/module/disputes/bloc/disputes_event.dart';
import 'package:king_commerce/module/disputes/bloc/disputes_state.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/dimension.dart';

class AddDataDialog extends StatelessWidget {

  TextEditingController subject = TextEditingController();
  TextEditingController message = TextEditingController();
  TextEditingController orderNumber = TextEditingController();
  GlobalKey<FormState> formKey=GlobalKey();

  DisputesBloc bloc;
  AddDataDialog(this.bloc, {super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DisputesBloc, DisputesState>(
      bloc: bloc,
      builder: (context, state) {
        return Form(
          key: formKey,
          child: ListView(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            children: [
              if(state.isDisputes)
                Column(
                  children: [
                    DefaultTextField(
                      controller: orderNumber,
                      label: appLanguage(context).order_number
                    ),
                    16.verticalSpace,
                  ],
                ),
              DefaultTextField(
                controller: subject,
                label: appLanguage(context).subject
              ),
              16.verticalSpace,
              DefaultTextField(
                controller: message,
                label: appLanguage(context).message
              ),
              16.verticalSpace,
              DefaultButton(
                isLoading: state.newDataDialogLoading,
                onTap: (){
                  if(formKey.currentState!.validate()){
                    bloc.add(SendNewDataEvent(
                        {
                          AppConstant.type: state.isDisputes ? AppConstant.Dispute : AppConstant.Ticket,
                          AppConstant.order_number: orderNumber.text,
                          AppConstant.subject: subject.text,
                          AppConstant.message: message.text,
                        }
                    ));
                  }
                },
                child: Text(appLanguage(context).send_message,style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.White),),
              ),
              Dimension.bottomSpace
            ],
          ),
        );
      },
    );
  }
}
