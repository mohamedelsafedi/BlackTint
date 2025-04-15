import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:phone_form_field/phone_form_field.dart';

import '../utils/dimension.dart';

Widget PhoneTextField(
    {required PhoneController controller,
    FocusNode? focusNode,
    String? label,
    Widget? prefixIcon,
    Widget? suffixIcon,
    int maxLine = 1,
    String? hint,
    bool isRequired = false,
    bool enable = true,
    bool borderEnable = true,
    Color? backgroundColor,
    double? borderRadius,
    bool labelAsTitle = false,
    TextAlign textAlign = TextAlign.left,
    bool autofocus = false,
    EdgeInsets? contentPadding,
    Color? borderColor,
    bool enableValidation = true,
    List<TextInputFormatter>? inputFormatters,
    FormFieldValidator<String>? validator,
    bool isLabelUpperCase = false,
    bool enabled = true,
    EdgeInsetsGeometry? labelPadding,
    TextStyle? labelStyle}) {
  return Theme(
    data: Theme.of(appContext).copyWith(
      textTheme: Theme.of(appContext).textTheme.copyWith(
            titleSmall: appTheme()
                .textTheme
                .headlineLarge!
                .copyWith(fontSize: 16.spMin, fontWeight: Dimension.textMedium),
            bodyMedium: appTheme()
                .textTheme
                .bodyLarge!
                .copyWith(fontWeight: Dimension.textRegular),
          ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Visibility(
            visible: labelAsTitle,
            child: Padding(
              padding: labelPadding ?? EdgeInsets.only(bottom: 10.r),
              child: Text(
                label != null
                    ? '${isLabelUpperCase ? label.toUpperCase() : label}${isRequired ? '*' : ''}'
                    : '',
                style: labelStyle ?? appTheme().textTheme.bodyLarge,
              ),
            )),
        PhoneFormField(
          controller: controller,
          initialValue: null,
          shouldFormat: true,
          defaultCountry: IsoCode.SA, // جرب استخدام IsoCode.SA بدلاً من '+966'
          focusNode: focusNode,
          autocorrect: false,
          cursorColor: AppColor.Primary,
          autofocus: autofocus,
          textAlign: textAlign,
          enabled: enabled,
          textInputAction: TextInputAction.done,
          inputFormatters: inputFormatters,
          style: appTheme()
              .textTheme
              .bodyLarge!
              .copyWith(fontSize: 16.spMin, fontWeight: Dimension.textRegular),
          countryCodeStyle: appTheme()
              .textTheme
              .bodyLarge!
              .copyWith(fontSize: 16.spMin, fontWeight: Dimension.textRegular),
          decoration: InputDecoration(
              filled: true,
              contentPadding: contentPadding ??
                  (!borderEnable
                      ? EdgeInsets.zero
                      : EdgeInsets.symmetric(horizontal: 16.r, vertical: 16.r)),
              fillColor: enable
                  ? backgroundColor ??
                      (!borderEnable
                          ? AppColor.TextFieldBackground
                          : AppColor.TextFieldBackground)
                  : Colors.transparent,
              enabledBorder: borderEnable
                  ? textFieldBorder(
                      borderRadius: borderRadius ?? 5.r,
                      borderColor: borderColor)
                  : roundedBorder(),
              focusedBorder: borderEnable
                  ? textFieldBorder(
                      borderRadius: borderRadius ?? 5.r,
                      borderColor: borderColor)
                  : roundedBorder(color: AppColor.Primary2),
              errorBorder: borderEnable
                  ? textFieldBorder(
                      isError: true,
                      borderRadius: borderRadius ?? 5.r,
                      borderColor: borderColor)
                  : roundedBorder(color: AppColor.Red),
              disabledBorder: borderEnable
                  ? textFieldBorder(
                      borderRadius: borderRadius ?? 5.r,
                      borderColor: borderColor)
                  : roundedBorder(),
              border: borderEnable
                  ? textFieldBorder(
                      borderRadius: borderRadius ?? 5.r,
                      borderColor: borderColor)
                  : roundedBorder(),
              labelText: labelAsTitle
                  ? null
                  : label != null
                      ? '$label${isRequired ? '*' : ''}'
                      : null,
              labelStyle: labelStyle ??
                  appTheme().textTheme.bodyLarge!.copyWith(
                      color: AppColor.Text_Color,
                      fontSize: 14.sp,
                      fontWeight: Dimension.textRegular),
              prefixIcon: prefixIcon,
              errorStyle: appTheme()
                  .textTheme
                  .bodyLarge!
                  .copyWith(fontSize: 10.spMin, color: AppColor.Red),
              hintText: hint,
              hintStyle: appTheme().textTheme.bodyLarge!.copyWith(
                  color: AppColor.Grey,
                  fontSize: 14.spMin,
                  fontWeight: Dimension.textRegular)),
          validator: PhoneValidator.compose([
            PhoneValidator.required(appContext),
            PhoneValidator.validMobile(appContext)
          ]),
          countrySelectorNavigator:
              const CountrySelectorNavigator.draggableBottomSheet(),
          showFlagInInput: true, // default
          flagSize: 16, // default
          autofillHints: const [
            AutofillHints.telephoneNumber
          ], // default to null
          autovalidateMode: AutovalidateMode.onUserInteraction, // default
        ),
      ],
    ),
  );
}
