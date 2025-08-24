import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
// import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:king_commerce/Widgets/circle_button.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/Widgets/phone_textfield.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/app_helper/validator.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/design_component.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../../../Widgets/default_dropdown.dart';
import '../../../data/countries.dart';
import '../bloc/sign_up_bloc.dart';
import '../bloc/sign_up_event.dart';
import '../bloc/sign_up_state.dart';

class SignUpPage extends StatefulWidget {
  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  SignUpBloc? bloc;

  // PhoneNumber _phoneNumber =
  //     PhoneNumber(isoCode: 'SA'); // السعودية بشكل افتراضي
  TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => SignUpBloc()..add(InitEvent(context)),
      child: BlocBuilder<SignUpBloc, SignUpState>(
          builder: (context, state) => Form(
                key: context.read<SignUpBloc>().formKey,
                child: _buildPage(context, state),
              )),
    );
  }

  Widget _buildPage(BuildContext context, SignUpState state) {
    bloc ??= BlocProvider.of<SignUpBloc>(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: Dimension.appbarHeight,
              alignment: Alignment.centerLeft,
              child: IconButton(
                  onPressed: () {
                    if (bloc!.arguments != null) {
                      backPage();
                    } else {
                      goAndRemoveAllPages(Routes.MAIN_PAGE);
                    }
                  },
                  icon: Icon(
                    Icons.close,
                    color: AppColor.Grey,
                  )),
            ),
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 16.r),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      16.verticalSpace,
                      Text(
                        '${appLanguage(context).lets_get_started}!',
                        style: appTheme(context)
                            .textTheme
                            .headlineLarge!
                            .copyWith(fontSize: 26.spMin),
                      ),
                      Text(
                        appLanguage(context).sign_up_and_we_will_continue,
                        style: appTheme(context)
                            .textTheme
                            .bodyLarge!
                            .copyWith(color: AppColor.Grey),
                      ),
                      30.verticalSpace,
                      DefaultTextField(
                        controller: bloc!.name,
                        label: appLanguage(context).name,
                        hint: appLanguage(context).name,
                        labelAsTitle: true,
                        prefixIcon: Icon(
                          Icons.person_outline_rounded,
                          color: AppColor.Grey,
                        ),
                      ),
                      16.verticalSpace,
                      DefaultTextField(
                        controller: bloc!.email,
                        label: appLanguage(context).email,
                        hint: appLanguage(context).email,
                        labelAsTitle: true,
                        textInputType: TextInputType.emailAddress,
                        validator: Validator.emailValidator,
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          color: AppColor.Grey,
                        ),
                      ),
                      // 16.verticalSpace,
                      // PhoneTextField(
                      //   controller: bloc!.phoneController,
                      //   label: appLanguage(context).phone_number,
                      //   hint: appLanguage(context).phone_number,
                      //   labelAsTitle: true,
                      //   prefixIcon: Icon(Icons.phone_outlined,color: AppColor.Grey,)

                      // ),
                      // InternationalPhoneNumberInput(
                        
                      //   onInputChanged: (PhoneNumber number) {
                      //     setState(() {
                      //       _phoneNumber = number;
                      //       // bloc!.phone.text = number.phoneNumber.toString();
                          
                      //     });
                      //   },
                      //   initialValue: _phoneNumber,
                      //   textFieldController: bloc!.phone,
                      //   inputDecoration: InputDecoration(
                      //     hintText: 'Enter phone number',
                      //     border: OutlineInputBorder(),
                      //   ),
                      //   // selectorConfig: SelectorConfig(
                      //   //   selectorType: PhoneInputSelectorType.DIALOG,
                      //   //   showFlags: true,
                      //   // ),
                      //   hintText: "Enter phone number",
                      //   formatInput: true,
                      //   autoValidateMode: AutovalidateMode.onUserInteraction,
                      // ),
                      16.verticalSpace,
                      DefaultDropDown<Country>(
                        selectedItem: state.country,
                        hint: appLanguage(context).country,
                        itemAsString: (item) => item.countryName ?? '',
                        items: state.countries.data ?? [],
                        compareFn: (c1, c2) => c1.id == c2.id,
                        onChanged: (data) {
                          log("data : ${data?.countryName}");
                          state.country = data;
                          state.cities = null;
                          state.states = null;
                          bloc!.emit(state.clone());
                        },
                      ),
                      if (state.country != null)
                        Column(
                          children: [
                            16.verticalSpace,
                            DefaultDropDown<States>(
                              selectedItem: state.states,
                              hint: appLanguage(context).state,
                              itemAsString: (item) => item.state ?? '',
                              items: state.country!.states ?? [],
                              compareFn: (c1, c2) => c1.id == c2.id,
                              onChanged: (data) {
                                state.states = data;
                                state.cities = null;
                                bloc!.emit(state.clone());
                              },
                            ),
                          ],
                        ),
                      if (state.states != null)
                        Column(
                          children: [
                            16.verticalSpace,
                            // DefaultDropDown<Cities>(
                            //   selectedItem: state.cities,
                            //   hint: appLanguage(context).city,
                            //   itemAsString: (item)=> item.cityName ?? '',
                            //   items: state.states!.cities ?? [],
                            //   compareFn: (c1, c2)=> c1.id == c2.id,
                            //   onChanged: (data){
                            //     state.cities = data;
                            //     bloc!.emit(state.clone());
                            //   },
                            // ),
                          ],
                        ),
                      16.verticalSpace,
                      DefaultTextField(
                        controller: bloc!.address,
                        label: appLanguage(context).address,
                        hint: appLanguage(context).address,
                        labelAsTitle: true,
                        prefixIcon: Icon(
                          Icons.location_on_outlined,
                          color: AppColor.Grey,
                        ),
                      ),
                      16.verticalSpace,
                      DefaultTextField(
                        controller: bloc!.password,
                        label: appLanguage(context).password,
                        hint: appLanguage(context).password,
                        labelAsTitle: true,
                        obscureText: true,
                        prefixIcon: Icon(
                          Icons.lock_outline_rounded,
                          color: AppColor.Grey,
                        ),
                      ),
                      16.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            appLanguage(context).remember_me,
                            style: appTheme(context)
                                .textTheme
                                .headlineLarge!
                                .copyWith(fontWeight: Dimension.textMedium),
                          ),
                          Spacer(),
                          CupertinoSwitch(
                              value: state.rememberMe,
                              onChanged: (value) =>
                                  bloc!.add(RememberMe(value)))
                        ],
                      ),
                      // Container(
                      //   width: 0.7.sw,
                      //   margin: EdgeInsets.symmetric(vertical: 20.r),
                      //   child: Row(
                      //     children: [
                      //       Expanded(child: Divider(thickness: 1,height: 1,color: AppColor.Grey,)),
                      //       Padding(
                      //         padding:  EdgeInsets.symmetric(horizontal: 10.r),
                      //         child: Text(appLanguage(context).or,style: appTheme(context).textTheme.headlineLarge!.copyWith(fontSize: 18.spMin,fontWeight: Dimension.textMedium,color: AppColor.Grey),),
                      //       ),
                      //       Expanded(child: Divider(thickness: 1,height: 1,color: AppColor.Grey,)),
                      //     ],
                      //   ),
                      // ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Card(
                          //   shape: RoundedRectangleBorder(
                          //     borderRadius: BorderRadius.circular(40.r)
                          //   ),
                          //   elevation: 10,
                          //   clipBehavior: Clip.antiAlias,
                          //   child: SizedBox(
                          //     width: 44.r,
                          //     height: 44.r,
                          //     child: CircleButton(
                          //       loading: false,
                          //       onTap: (){},
                          //       child: Padding(
                          //         padding: EdgeInsets.all(8.r),
                          //         child: SvgPicture.asset(Assets.facebook,height: 20.r,width: 20.r,)
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          // 20.horizontalSpace,
                          // Card(
                          //   shape: RoundedRectangleBorder(
                          //     borderRadius: BorderRadius.circular(40.r)
                          //   ),
                          //   elevation: 10,
                          //   clipBehavior: Clip.antiAlias,
                          //   child: SizedBox(
                          //     width: 44.r,
                          //     height: 44.r,
                          //     child: CircleButton(
                          //       loading: false,
                          //       onTap: (){},
                          //       child: Padding(
                          //         padding: EdgeInsets.all(8.r),
                          //         child: SvgPicture.asset(Assets.google,height: 20.r,width: 20.r,)
                          //       ),
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                      20.verticalSpace,
                      DefaultButton(
                        onTap: () => bloc!.add(SubmitData()),
                        isLoading: state.pageState == PageState.Loading,
                        child: Text(
                          appLanguage().sign_up,
                          style: appTheme().textTheme.headlineLarge!.copyWith(
                              color: AppColor.White, fontSize: 18.spMin),
                        ),
                      ),
                      16.verticalSpace,
                      RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                              text:
                                  '${appLanguage(context).already_have_an_account} ',
                              style: appTheme(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(color: AppColor.Grey, height: 1.5),
                              children: [
                                TextSpan(
                                    style: appTheme(context)
                                        .textTheme
                                        .headlineSmall!
                                        .merge(DesignComponent.textUnderline(
                                            color: AppColor.Text_Color)),
                                    text: appLanguage(context).sign_in,
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        goAndReplacePage(Routes.SIGN_IN,
                                            arguments: bloc!.arguments);
                                      })
                              ])),
                      Dimension.bottomSpace
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
