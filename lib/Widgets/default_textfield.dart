import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../../main.dart';
import 'default_dropdown.dart';

class DefaultTextField extends StatefulWidget {
  const DefaultTextField(
      {required this.controller,
        this.focusNode,
        this.label,
        this.backgroundColor,
        this.prefixIcon,
        this.suffixIcon,
        this.suffix,
        this.maxLine = 1,
        this.textInputType = TextInputType.text,
        this.obscureText = false,
        this.hint,
        this.enable = true,
        this.onTap,
        this.isRequired = false,
        this.borderEnable = true,
        this.borderRadius,
        this.labelAsTitle = false,
        this.textAlign = TextAlign.left,
        this.autofocus = false,
        this.contentPadding,
        this.borderColor,
        this.enableValidation = true,
        this.inputFormatters,
        this.validator,
        this.isLabelUpperCase = false,
        this.labelPadding,
        this.labelStyle});
  final TextEditingController controller;
  final FocusNode? focusNode;
  final String? label;
  final Color? backgroundColor;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Widget? suffix;
  final int maxLine;
  final TextInputType textInputType;
  final bool obscureText;
  final String? hint;
  final bool enable;
  final GestureTapCallback? onTap;
  final bool isRequired;
  final bool borderEnable;
  final double? borderRadius;
  final bool labelAsTitle;
  final TextAlign textAlign;
  final bool autofocus;
  final EdgeInsets? contentPadding;
  final Color? borderColor;
  final bool enableValidation;
  final List<TextInputFormatter>? inputFormatters;
  final FormFieldValidator<String>? validator;
  final bool isLabelUpperCase;
  final EdgeInsetsGeometry? labelPadding;
  final TextStyle? labelStyle;

  @override
  State<DefaultTextField> createState() => _DefaultTextFieldState();
}

class _DefaultTextFieldState extends State<DefaultTextField> with AutomaticKeepAliveClientMixin{
  final ValueNotifier<bool> suffixVisibility = ValueNotifier(false);
  @override
  void initState() {
    suffixVisibility.value = widget.obscureText;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Visibility(
            visible: widget.labelAsTitle,
            child: Padding(
              padding: widget.labelPadding ?? EdgeInsets.only(bottom: 10.r),
              child: Text(
                widget.label != null ? '${widget.isLabelUpperCase ? widget.label?.toUpperCase() : widget.label}${widget.isRequired ? '*' : ''}' : '',
                style: widget.labelStyle ?? appTheme().textTheme.bodyLarge,
              ),
            )),
        GestureDetector(
          onTap: widget.onTap,
          child: AbsorbPointer(
            absorbing: widget.onTap != null,
            child: ValueListenableBuilder<bool>(
              valueListenable: suffixVisibility,
              builder: (context, value, child) {
                return TextFormField(
                  style: appTheme()
                      .textTheme
                      .bodyLarge!
                      .copyWith(color: widget.enable ? AppColor.Text_Color : AppColor.Grey, fontSize: 14.sp),
                  controller: widget.controller,
                  focusNode: widget.focusNode,
                  autocorrect: false,
                  keyboardType: widget.textInputType,
                  cursorColor: AppColor.Primary,
                  autofocus: widget.autofocus,
                  maxLines: widget.maxLine,
                  enabled: widget.enable,
                  obscureText: value,
                  enableSuggestions: false,
                  obscuringCharacter: '＊',
                  textAlign: widget.textAlign,
                  textInputAction: TextInputAction.done,
                  inputFormatters: widget.inputFormatters,
                  /*
                    textInputType: TextInputType.numberWithOptions(decimal: true,),
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                  */
                  validator: widget.enableValidation
                      ? widget.validator ??
                          (String? value) {
                        if (value == null || value.isEmpty) {
                          if (widget.focusNode != null) {
                            widget.focusNode?.requestFocus();
                          }
                          return widget.label != null
                              ? '${widget.label}${appLanguage().required}'
                              : appLanguage().required.replaceAll(appLanguage().required.split(' ')[1], '');
                        } else {
                          return null;
                        }
                      }
                      : null,
                  decoration: InputDecoration(
                      filled: true,
                      contentPadding: widget.contentPadding ?? (!widget.borderEnable ? EdgeInsets.zero : EdgeInsets.symmetric(horizontal: 16.r, vertical: 16.r)),
                      fillColor: widget.enable
                          ? widget.backgroundColor ?? (!widget.borderEnable ? AppColor.TextFieldBackground : AppColor.TextFieldBackground)
                          : Colors.transparent,
                      enabledBorder: widget.borderEnable ? textFieldBorder(borderRadius: widget.borderRadius ?? 5.r, borderColor: widget.borderColor) : roundedBorder(),
                      focusedBorder: widget.borderEnable
                          ? textFieldBorder(borderRadius: widget.borderRadius ?? 5.r, borderColor: widget.borderColor)
                          : roundedBorder(color: AppColor.Primary2),
                      errorBorder: widget.borderEnable
                          ? textFieldBorder(isError: true, borderRadius: widget.borderRadius ?? 5.r, borderColor: widget.borderColor)
                          : roundedBorder(color: AppColor.Red),
                      disabledBorder: widget.borderEnable ? textFieldBorder(borderRadius: widget.borderRadius ?? 5.r, borderColor: widget.borderColor) : roundedBorder(),
                      border: widget.borderEnable ? textFieldBorder(borderRadius: widget.borderRadius ?? 5.r, borderColor: widget.borderColor) : roundedBorder(),
                      labelText: widget.labelAsTitle
                          ? null
                          : widget.label != null
                          ? '${widget.label}${widget.isRequired ? '*' : ''}'
                          : null,
                      labelStyle: widget.labelStyle ??
                          appTheme().textTheme.bodyLarge!.copyWith(color: AppColor.Text_Color, fontSize: 14.sp, fontWeight: Dimension.textRegular),
                      errorStyle: appTheme().textTheme.bodyLarge!.copyWith(fontSize: 10.spMin, color: AppColor.Red),
                      suffixIcon: widget.obscureText
                          ? InkWell(
                          onTap: () => suffixVisibility.value = !suffixVisibility.value,
                          borderRadius: BorderRadius.circular(30.r),
                          child: Icon(
                            value ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                            color: AppColor.Grey,
                          ))
                          : widget.suffixIcon,
                      suffix: widget.suffix,
                      hintText: widget.hint,
                      prefixIcon: widget.prefixIcon,
                      hintStyle: appTheme().textTheme.bodyLarge!.copyWith(color: AppColor.Grey.withOpacity(0.5))),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}

textFieldBorder({bool isError = false, double? borderRadius, Color? borderColor}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(borderRadius ?? 5.r),
    borderSide: BorderSide(width: 1, color: isError ? AppColor.Red : borderColor ?? AppColor.TextFieldBackground),
  );
}

roundedBorder({Color? color, double? borderRadius}) => UnderlineInputBorder(
  borderSide: BorderSide(
    color: color ?? AppColor.TextFieldBackground,
    width: 1,
  ),
  borderRadius: BorderRadius.circular(borderRadius ?? 5.r),
);
InputBorder underLineBorder({bool isError = false, double? borderRadius, Color? borderColor}) {
  return UnderlineInputBorder(
    borderSide: BorderSide(
        width: 1,
        color: borderColor ?? const Color(0xFFE7E7E7)
    ),
  );
}

InputDecoration dropdownDecoration(String label, {bool borderEnable = true, EdgeInsetsGeometry? padding,String? hint}) {
  return InputDecoration(
      labelText: label,
      hintText: hint ?? label ?? '',
      labelStyle: appTheme().textTheme.bodyLarge,
      fillColor: AppColor.TextFieldBackground,
      enabledBorder: borderEnable ? textFieldBorder(borderColor: AppColor.Grey) : InputBorder.none,
      border: borderEnable ? textFieldBorder(borderColor: AppColor.Grey) : InputBorder.none,
      focusedBorder: borderEnable ? textFieldBorder(borderColor: AppColor.Grey) : InputBorder.none,
      errorStyle: appTheme().textTheme.bodyLarge!.copyWith(fontSize: 10.spMin, color: AppColor.Red),
      contentPadding: padding ?? EdgeInsets.all(16.r).copyWith(bottom: 0, top: 2));
}

DropDownDecoratorProps dropdownDecoration2({String? label, BorderType borderType = BorderType.none, EdgeInsetsGeometry? padding,String? hint, double? borderRadius, Color? backgroundColor}) {
  return DropDownDecoratorProps(
    dropdownSearchDecoration: InputDecoration(
        labelText: label,
        hintText: hint,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 16.r),
        filled: true,
        fillColor: backgroundColor ?? AppColor.TextFieldBackground,
        border: getDropdownBorder(borderType: borderType,borderRadius: borderRadius),
        focusedBorder: getDropdownBorder(borderType: borderType,borderRadius: borderRadius, borderColor: AppColor.Text_Color),
        enabledBorder: getDropdownBorder(borderType: borderType,borderRadius: borderRadius),
        errorBorder: getDropdownBorder(borderType: borderType,borderRadius: borderRadius, isError: true),
        labelStyle: appTheme().textTheme.bodyLarge!.copyWith(color: AppColor.Text_Color, fontSize: 14.spMin),
        hintStyle: appTheme().textTheme.bodyLarge!.copyWith(color: AppColor.Grey, fontSize: 14.spMin),
        iconColor: AppColor.Icon_Color,
        suffixIconColor: AppColor.Icon_Color
    ),
  );
}
InputBorder getDropdownBorder({required BorderType borderType,bool isError = false, Color? color,required double? borderRadius, Color? borderColor}){
  switch(borderType){
    case BorderType.none:
      return roundedBorder(borderRadius: borderRadius);
    case BorderType.roundedBorder:
      return textFieldBorder(borderRadius: borderRadius, borderColor: borderColor, isError: isError);
    case BorderType.underlineBorder:
      return underLineBorder(borderRadius: borderRadius, borderColor: borderColor, isError: isError);
  }
}
