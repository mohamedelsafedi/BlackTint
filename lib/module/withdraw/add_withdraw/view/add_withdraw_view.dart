import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/circular_progress.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/withdraw/add_withdraw/data/gateways.dart';
import 'package:king_commerce/theme/app_color.dart';

import '../bloc/add_withdraw_bloc.dart';
import '../bloc/add_withdraw_event.dart';
import '../bloc/add_withdraw_state.dart';

class AddWithdrawPage extends StatelessWidget {
  AddWithdrawBloc? bloc;
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AddWithdrawBloc()..add(InitEvent(context)),
      child: BlocBuilder<AddWithdrawBloc,AddWithdrawState>(builder: (context,state) => _buildPage(context)),
    );
  }

  Widget _buildPage(BuildContext context) {
    bloc ??= BlocProvider.of<AddWithdrawBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage(context).add_withdraw),
      body: Form(
        key: bloc!.formKey,
        child: mainView(context)
      ),
    );
  }

  Widget mainView(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      padding: EdgeInsets.only(left: 10.r,right: 10.r),
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical:10.r),
          child: RichText(
            text: TextSpan(
                style: Theme.of(context).textTheme.headlineLarge,
                text: '${appLanguage(context).current_amount} : ',
                children: [
                  TextSpan(
                    style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.Green),
                    text: (bloc!.myAccountBloc?.state.auth?.data?.user?.affilateIncome ?? '0').priceWith2Decimal
                  )
                ]
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.r),
          margin: EdgeInsets.only(bottom: 10.r),
          height: 50,
          decoration: BoxDecoration(
              color: AppColor.Background,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(width: 2,color: AppColor.TextFieldBorder)
          ),
          child: bloc!.state.gateways!=null ? DropdownButton<GatewayData>(
            value: bloc!.state.selectedGateway,
            isExpanded: true,
            style: Theme.of(context).textTheme.bodyLarge,
            underline: Container(),
            onChanged: (GatewayData? newValue) => bloc!.add(SetGatewayEvent(newValue!)),
            hint: Text(appLanguage(context).select_an_option,style: appTheme(context).textTheme.bodyLarge!.copyWith(color: AppColor.Grey),),
            items: (bloc!.state.gateways?.data ?? [])
                .map<DropdownMenuItem<GatewayData>>((GatewayData value) {
              return DropdownMenuItem<GatewayData>(
                value: value,
                child: Text(value.name ?? ''),
              );
            }).toList(),
          ) : CircularProgress(),
        ),
        bloc!.state.selectedGateway!=null ? ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: bloc!.state.selectedGateway?.data?.length,
          itemBuilder: (context,index){
            return ListAnimation(
              index: index,
              child: Container(
                margin: EdgeInsets.only(bottom: 10.r),
                child: DefaultTextField(
                  controller: bloc!.fields[index],
                  label: bloc!.state.selectedGateway!.data![index].label,
                  textInputType: getTextInputType(bloc!.state.selectedGateway!.data![index].type!),
                  enableValidation: ! bloc!.state.selectedGateway!.data![index].label!.toLowerCase().contains('optional')
                ),
              ),
            );
          },
        ) : Container(),
        Visibility(
          visible: bloc!.state.selectedGateway!=null,
          child: DefaultButton(
            isLoading: bloc!.state.submitLoading,
            onTap: ()=> bloc!.add(SubmitWithdrawEvent()),
            child: Text(appLanguage(context).withdraw,style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.White),)
          )
        ),
        0.1.verticalSpace
      ],
    );
  }
  TextInputType getTextInputType(String type) {
    switch(type.toLowerCase()){
      case 'text' :
        return TextInputType.text;
      case 'textarea' :
        return TextInputType.text;
      case 'number':
        return TextInputType.number;
      default :
        return TextInputType.text;
    }
  }
}

