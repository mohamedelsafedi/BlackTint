import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../main.dart';
import '../theme/app_color.dart';
import 'default_textfield.dart';
enum BorderType {roundedBorder, underlineBorder, none}
class DefaultDropDown<T> extends StatelessWidget {
  final DropdownSearchItemAsString<T>? itemAsString;
  final T? selectedItem;
  final List<T> items;
  final DropdownSearchCompareFn<T>? compareFn;
  final String? label,hint;
  final ValueChanged<T?>? onChanged;
  final Color? backgroundColor;
  final BorderType borderType;

  const DefaultDropDown({
    this.itemAsString,
    this.selectedItem,
    this.items = const [],
    this.compareFn,
    this.hint,
    this.label,
    this.onChanged,
    this.backgroundColor,
    this.borderType = BorderType.none,
    Key? key
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownSearch<T>(
      dropdownButtonProps: DropdownButtonProps(
        icon: const Icon(Icons.keyboard_arrow_down_rounded),
        constraints: BoxConstraints(
          maxHeight: 0.5.sh,
        ),
      ),
      popupProps: PopupProps.menu(
        fit: FlexFit.loose,
        menuProps: MenuProps(
          backgroundColor: AppColor.White,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.r),),
        ),
        showSelectedItems: true,
        
        itemBuilder: (context, item, isSelected) {
          String value = itemAsString!=null ? itemAsString!(item) : item.toString();
          String last = itemAsString!=null ? itemAsString!(items.last) : item.toString();
          return Column(
            children: [
              ListTile(title: Text(value,
                style: appTheme(context).textTheme.bodyLarge!.copyWith(color: isSelected ? AppColor.Button_Color : AppColor.Button_Color2),)
              ),
              Visibility(
                visible: value != last,
                child: Container(
                  color: AppColor.TextFieldBackground,
                  width: double.infinity,
                  margin: REdgeInsets.symmetric(horizontal: 16),
                  height: 1,
                ),
              )
            ],
          );
        },
      ),
      items: items,
      selectedItem:  selectedItem,
      itemAsString: itemAsString,
      compareFn: compareFn,
      dropdownDecoratorProps: dropdownDecoration2(
        hint: hint ?? label ?? '',
        label: label,
        backgroundColor: backgroundColor,
        borderType: borderType
      ),
      onChanged: onChanged,
      validator: (value) {
        if (value == null) {
          return '${label ?? hint}${appLanguage(context).required}';
        } else {
          return null;
        }
      },
    );
  }
}
