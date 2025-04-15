import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:king_commerce/Widgets/circle_button.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/app_helper/validator.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/design_component.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/sign_in_bloc.dart';
import '../bloc/sign_in_event.dart';
import '../bloc/sign_in_state.dart';

class SignInPage extends StatelessWidget {
  SignInBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => SignInBloc()..add(InitEvent(context)),
      child: BlocBuilder<SignInBloc, SignInState>(
          builder: (context, state) => Form(
                key: context.read<SignInBloc>().formKey,
                child: _buildPage(context, state),
              )),
    );
  }

  Widget _buildPage(BuildContext context, SignInState state) {
    bloc ??= BlocProvider.of<SignInBloc>(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: Dimension.appbarHeight,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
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
                  const Spacer(),
                  TextButton(
                      onPressed: () => goToPage(Routes.RESET_PASSWORD),
                      child: Text(
                        '${appLanguage(context).forgot_your_password}?',
                        style: appTheme(context).textTheme.bodyMedium!.merge(
                            DesignComponent.textUnderline(
                                color: AppColor.Grey)),
                      )),
                  8.horizontalSpace
                ],
              ),
            ),
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 16.r),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      16.verticalSpace,
                      Text(
                        '${appLanguage(context).welcome}!',
                        style: appTheme(context)
                            .textTheme
                            .headlineLarge!
                            .copyWith(fontSize: 26.spMin),
                      ),
                      Text(
                        appLanguage(context).please_enter_your_data_to_continue,
                        style: appTheme(context)
                            .textTheme
                            .bodyLarge!
                            .copyWith(color: AppColor.Grey),
                      ),
                      30.verticalSpace,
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
                      Container(
                        width: 0.7.sw,
                        margin: EdgeInsets.symmetric(vertical: 20.r),
                        child: Row(
                          children: [
                            Expanded(
                                child: Divider(
                              thickness: 1,
                              height: 1,
                              color: AppColor.Grey,
                            )
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.r),
                              child: Text(
                                appLanguage(context).or,
                                style: appTheme(context)
                                    .textTheme
                                    .headlineLarge!
                                    .copyWith(
                                        fontSize: 18.spMin,
                                        fontWeight: Dimension.textMedium,
                                        color: AppColor.Grey),
                              ),
                            ),
                            Expanded(
                                child: Divider(
                              thickness: 1,
                              height: 1,
                              color: AppColor.Grey,
                            )),
                          ],
                        ),
                      ),
                    
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Card(
                          //   shape: RoundedRectangleBorder(
                          //       borderRadius: BorderRadius.circular(40.r)),
                          //   elevation: 10,
                          //   clipBehavior: Clip.antiAlias,
                          //   child: SizedBox(
                          //     width: 44.r,
                          //     height: 44.r,
                          //     child: CircleButton(
                          //       loading: false,
                          //       onTap: () {},
                          //       child: Padding(
                          //           padding: EdgeInsets.all(8.r),
                          //           child: SvgPicture.asset(
                          //             Assets.facebook,
                          //             height: 20.r,
                          //             width: 20.r,
                          //           )),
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
                          appLanguage().login,
                          style: appTheme().textTheme.headlineLarge!.copyWith(
                              color: AppColor.White, fontSize: 18.spMin),
                        ),
                      ),
                      16.verticalSpace,
                      RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                              text:
                                  '${appLanguage(context).dont_have_an_account} ',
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
                                    text: appLanguage(context).sign_up,
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        goAndReplacePage(Routes.SIGN_UP,
                                            arguments: bloc!.arguments);
                                      })
                              ])),
                      Dimension.bottomSpace
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 0.7.sw,
              child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                      text: appLanguage(context).terms_and_conditions_message,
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
                            text: appLanguage(context).terms_and_conditions,
                            recognizer: TapGestureRecognizer()..onTap = () {})
                      ])),
            ),
            16.verticalSpace
          ],
        ),
      ),
    );
  }
}
