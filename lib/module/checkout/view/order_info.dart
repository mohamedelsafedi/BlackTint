import 'package:country_pickers/countries.dart';
import 'package:country_pickers/country.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/checkout/bloc/checkout_bloc.dart';
import 'package:king_commerce/module/checkout/bloc/checkout_state.dart';
import 'package:king_commerce/module/checkout/data/countries.dart';
import 'package:king_commerce/theme/app_color.dart';

import '../../../Widgets/default_dropdown.dart';
import '../bloc/checkout_event.dart';

class OrderInfo extends StatefulWidget {
  @override
  _OrderInfoState createState() => _OrderInfoState();
}

class _OrderInfoState extends State<OrderInfo> {
  CheckoutBloc? bloc;
  
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckoutBloc, CheckoutState>(
      builder: (context, state) {
        bloc ??= BlocProvider.of<CheckoutBloc>(context);
        return Form(
          key: bloc!.formKeys[0],
          child: ListView(
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(horizontal: 16.r),
            children: [
              Text(appLanguage(context).personal_information,style: appTheme(context).textTheme.headlineMedium,),
              16.verticalSpace,
              DefaultTextField(
                controller: bloc!.name,
                label: appLanguage(context).name,
              ),
              16.verticalSpace,
              DefaultTextField(
                controller: bloc!.email,
                label: appLanguage(context).email,
                textInputType: TextInputType.emailAddress
              ),
              16.verticalSpace,
              DefaultTextField(
                controller: bloc!.phone,
                label: appLanguage(context).phone_number,
                textInputType: TextInputType.phone,
              ),
              16.verticalSpace,
              Text(appLanguage(context).billing_details,style: appTheme(context).textTheme.headlineMedium,),
              16.verticalSpace,
              DropdownSearch<String>(
                dropdownButtonProps: DropdownButtonProps(
                  color: AppColor.Text_Color,
                ),
                popupProps: PopupProps.menu(
                  fit: FlexFit.loose,
                  menuProps: MenuProps(
                    backgroundColor: AppColor.White,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.r),),
                  ),
                  showSelectedItems: true,
                  itemBuilder: (contest, item, isSelected) {
                    return Column(
                      children: [
                        ListTile(
                            title: Text(item,
                              style: appTheme(context).textTheme.bodyLarge!.copyWith(
                                  color: isSelected ? AppColor.Primary : AppColor.Text_Color),)
                        ),
                        Divider(
                          color: AppColor.Grey,
                          thickness:1,
                          height: 1,
                        )
                      ],
                    );
                  },
                ),
                items: state.ways,
                selectedItem: state.selectedShipping,
                dropdownDecoratorProps:DropDownDecoratorProps(
                  dropdownSearchDecoration: dropdownDecoration(
                    appLanguage().shipping,
                    hint: appLanguage(context).select_an_option
                  ),
                ),
                onChanged: (value) => bloc!.add(ChangeShippingTypeEvent(value ?? '')),
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return '${appLanguage(context).shipping}${appLanguage(context).required}';
                  } else {
                    return null;
                  }
                },
              ),
              16.verticalSpace,
              DefaultTextField(
                  controller: bloc!.address,
                  label: appLanguage(context).address,
              ),
              if(state.countries != null)
                Column(
                  children: [
                    16.verticalSpace,
                    DefaultDropDown<CountryData>(
                      selectedItem: state.selectedCountry,
                      hint: appLanguage(context).country,
                      itemAsString: (item)=> item.countryName ?? '',
                      items: state.countries!.data ?? [],
                      compareFn: (c1, c2)=> c1.id == c2.id,
                      onChanged: (data){
                        state.selectedCountry = data;
                        state.state = null;
                        state.city = null;
                        bloc!.emit(state.clone());
                      },
                    ),
                  ],
                ),
              if(state.selectedCountry != null)
                Column(
                  children: [
                    16.verticalSpace,
                    DefaultDropDown<States>(
                      selectedItem: state.state,
                      hint: appLanguage(context).state,
                      itemAsString: (item)=> item.state ?? '',
                      items: state.selectedCountry!.states ?? [],
                      compareFn: (c1, c2)=> c1.id == c2.id,
                      onChanged: (data){
                        state.state = data;
                        state.city = null;
                        bloc!.emit(state.clone());
                      },
                    ),
                  ],
                ),
              if(state.state != null)
                Column(
                  children: [
                    16.verticalSpace,
                    DefaultDropDown<City>(
                      selectedItem: state.city,
                      hint: appLanguage(context).city,
                      items: state.state!.cities ?? [],
                      itemAsString: (item)=> item.cityName ?? '',
                      compareFn: (c1, c2)=> c1.id == c2.id,
                      onChanged: (data){
                        state.city = data;
                        bloc!.emit(state.clone());
                      },
                    ),
                  ],
                ),
              16.verticalSpace,
              DefaultTextField(
                  controller: bloc!.postalCode,
                  label: appLanguage(context).zip_code,
              ),
              10.verticalSpace,
              Row(
                children: [
                  Checkbox(
                    value: state.enableShipping,
                    onChanged: (state)=> bloc!.add(ChangeShippingEvent(state!)),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap
                  ),
                  Text(appLanguage().ship_to_a_different_address,style: appTheme(context).textTheme.headlineMedium,),
                ],
              ),
              10.verticalSpace,
              Visibility(
                visible: state.enableShipping,
                child: shippingDetails()
              )
            ],
          ),
        );
      },
    );
  }

  shippingDetails() {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      children: [
        DefaultTextField(
          controller: bloc!.shippingName,
          label: appLanguage().name,
        ),
        16.verticalSpace,
        DefaultTextField(
            controller: bloc!.shippingEmail,
            label: appLanguage().email,
            textInputType: TextInputType.emailAddress,
        ),
        16.verticalSpace,
        DefaultTextField(
            controller: bloc!.shippingPhone,
            label: appLanguage().phone_number,
            textInputType: TextInputType.phone,
        ),
        16.verticalSpace,
        DefaultTextField(
          controller: bloc!.shippingAddress,
          label: appLanguage().address,
        ),
        16.verticalSpace,
        DropdownSearch<Country>(
          dropdownButtonProps: DropdownButtonProps(
            color: AppColor.Text_Color,
            constraints: BoxConstraints(
              maxHeight: 0.5.sh
            )
          ),
          popupProps: PopupProps.menu(
            fit: FlexFit.loose,
            menuProps: MenuProps(
              backgroundColor: AppColor.White,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.r),),
            ),
            showSearchBox: true,
            showSelectedItems: true,
            itemBuilder: (contest, item, isSelected) {
              return Column(
                children: [
                  ListTile(title: Text(item.name,
                    style: appTheme(context).textTheme.bodyLarge!.copyWith(color: isSelected ? AppColor.Primary : AppColor.Text_Color),)
                  ),
                  Divider(
                    color: AppColor.Grey,
                    thickness:1,
                    height: 1,
                  )
                ],
              );
            },
          ),
          items: countryList,
          selectedItem:  bloc!.state.selectedShippingCountry,
          itemAsString: (item) => item.name,
          compareFn: (item, selectedItem) => item.phoneCode == selectedItem.phoneCode,
          dropdownDecoratorProps:DropDownDecoratorProps(
            dropdownSearchDecoration: dropdownDecoration(
                appLanguage().country,
                hint: appLanguage(context).select_your_country
            ),
          ),
          onChanged: (value) => bloc!.add(ChangeShippingCountryEvent(value!)),
          validator: (value) {
            if (value == null) {
              return '${appLanguage(context).country}${appLanguage(context).required}';
            } else {
              return null;
            }
          },
        ),
        16.verticalSpace,
        DefaultTextField(
          controller: bloc!.shippingState,
          label: appLanguage().state,
        ),
        16.verticalSpace,
        DefaultTextField(
          controller: bloc!.shippingCity,
          label: appLanguage().city,
        ),
        16.verticalSpace,
        DefaultTextField(
          controller: bloc!.shippingPostalCode,
          label: appLanguage().zip_code,
        ),
      ],
    );
  }
}
