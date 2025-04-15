import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/Widgets/phone_textfield.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../../Widgets/default_dropdown.dart';
import '../../data/countries.dart';
import 'my_profile_bloc.dart';
import 'my_profile_event.dart';
import 'my_profile_state.dart';

class MyProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => MyProfileBloc()..add(InitEvent()),
      child: BlocConsumer<MyProfileBloc, MyProfileState>(
        listener: (context, state) {},
        builder: (context, state) => Form(
          key: context.read<MyProfileBloc>().formKey,
          child: _buildPage(context, state),
        ),
      ),
    );
  }

  Widget _buildPage(BuildContext context, MyProfileState state) {
    final bloc = BlocProvider.of<MyProfileBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(
        title: appLanguage(context).my_profile,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.r),
        children: [
          30.verticalSpace,
          Text(
            appLanguage(context).personal_information,
            style: appTheme(context).textTheme.headlineMedium,
          ),
          20.verticalSpace,
          DefaultTextField(
            controller: bloc.name,
            label: appLanguage(context).name,
          ),
          20.verticalSpace,
          DefaultTextField(
            controller: bloc.email,
            label: appLanguage(context).email,
            enable: false,
          ),
          20.verticalSpace,
          PhoneTextField(
            controller: bloc.phoneController,
            label: appLanguage(context).phone_number,
          ),
          20.verticalSpace,
          DefaultTextField(
            controller: bloc.fax,
            label: appLanguage(context).fax,
          ),
          20.verticalSpace,
          DefaultTextField(
            controller: bloc.zipCode,
            label: appLanguage(context).zip_code,
          ),
          20.verticalSpace,
          DefaultDropDown<Country>(
            selectedItem: state.country,
            label: appLanguage(context).country,
            itemAsString: (item)=> item.countryName ?? '',
            items: state.countries.data ?? [],
            compareFn: (c1, c2)=> c1.id == c2.id,
            onChanged: (data){
              state.country = data;
              state.cities = null;
              state.states = null;
              bloc.emit(state.clone());
            },
          ),
          if(state.country != null)
            Column(
              children: [
                20.verticalSpace,
                DefaultDropDown<States>(
                  selectedItem: state.states,
                  label: appLanguage(context).state,
                  itemAsString: (item)=> item.state ?? '',
                  items: state.country!.states ?? [],
                  compareFn: (c1, c2)=> c1.id == c2.id,
                  onChanged: (data){
                    state.states = data;
                    state.cities = null;
                    bloc.emit(state.clone());
                  },
                ),
              ],
            ),
          if(state.states != null)
            Column(
              children: [
                20.verticalSpace,
                DefaultDropDown<Cities>(
                  selectedItem: state.cities,
                  label: appLanguage(context).city,
                  itemAsString: (item)=> item.cityName ?? '',
                  items: state.states!.cities ?? [],
                  compareFn: (c1, c2)=> c1.id == c2.id,
                  onChanged: (data){
                    state.cities = data;
                    bloc.emit(state.clone());
                  },
                ),
              ],
            ),
          20.verticalSpace,
          DefaultTextField(
            controller: bloc.address,
            label: appLanguage().address,
          ),
          20.verticalSpace,
          DefaultButton(
            backgroundColor: AppColor.Background,
            borderColor: AppColor.Primary,
            buttonType: ButtonType.BORDER,
            onTap: () {
              goToPage(Routes.CHANGE_PASSWORD);
            },
            child: Text(
              appLanguage().change_password,
              style: appTheme().textTheme.labelLarge!.copyWith(color: AppColor.Primary),
            ),
          ),
          20.verticalSpace,
          DefaultButton(
            isLoading: bloc.state.pageState == PageState.Loading,
            onTap: () => bloc.add(SubmitEvent()),
            child: Text(
              appLanguage().save_change,
              style: appTheme().textTheme.labelLarge!.copyWith(color: AppColor.White),
            ),
          ),
          Dimension.bottomSpace
        ],
      ),
    );
  }
}
