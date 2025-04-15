import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_bloc.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_event.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_state.dart';
import 'package:king_commerce/theme/app_color.dart';

class AttributesView extends StatelessWidget {
  Product_detailsBloc? bloc;
  AttributesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bloc ??= BlocProvider.of<Product_detailsBloc>(context);
    return BlocBuilder<Product_detailsBloc,Product_detailsState>(builder: (context,state){
      return ListView.builder(
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: state.product!.data!.attributes!.name!.length,
        itemBuilder: (context,index){
          return ListAnimation(
              child: attributesItem(state.product!.data!.attributes!.name![index],index),
              index: index
          );
        },
      );
    });
  }

  Widget attributesItem(String name,int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(name.replaceAll('_', ' ').toUpperCase(),style: appTheme().textTheme.headlineMedium!.copyWith(color: AppColor.Grey),),
        Container(
          padding: EdgeInsets.only(top: 10.r,bottom: 5.r),
          child:ListView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: bloc!.state.product?.data?.attributes?.attribute?[index].values?.length ?? 0,
            itemBuilder: (context,position){
              return ListAnimation(child: InkWell(
                onTap: ()=>bloc!.add(ChangeAttributesEvent(index, position)),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 5.r),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(bloc!.state.product!.data!.attributes!.attribute![index].selected![position] ? Icons.radio_button_checked : Icons.radio_button_off,color: AppColor.Primary,),
                      10.horizontalSpace,
                      Expanded(child: Text('${bloc!.state.product!.data!.attributes!.attribute![index].values![position]} + ${bloc!.state.product!.data!.attributes!.attribute![index].prices![position].price}',style: Theme.of(context).textTheme.bodyLarge,))
                    ],
                  ),
                ),
              ),index: index);
            },
          ),
        )
      ],
    );
  }
}
