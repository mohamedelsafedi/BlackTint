import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:king_commerce/Widgets/circular_progress.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/product_details/view/attributes_view.dart';
import 'package:king_commerce/module/product_details/view/color_size.dart';
import 'package:king_commerce/module/product_details/view/comment_view.dart';
import 'package:king_commerce/module/product_details/view/counter_view.dart';
import 'package:king_commerce/module/product_details/view/details_view.dart';
import 'package:king_commerce/module/product_details/view/image_slider.dart';
import 'package:king_commerce/module/product_details/view/review_view.dart';
import 'package:king_commerce/module/product_details/view/section_view.dart';
import 'package:king_commerce/module/product_details/view/vendor_info.dart';
import 'package:king_commerce/module/product_details/view/whole_sell.dart';
import 'package:king_commerce/module/product_view/product_view_view.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/design_component.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/product_details_bloc.dart';
import '../bloc/product_details_event.dart';
import '../bloc/product_details_state.dart';

class Product_detailsPage extends StatefulWidget {
  @override
  State<Product_detailsPage> createState() => _Product_detailsPageState();
}

class _Product_detailsPageState extends State<Product_detailsPage> with AutomaticKeepAliveClientMixin{
  Product_detailsBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<Product_detailsBloc, Product_detailsState>(
      listener: (context, state) {},
      builder: (context, state) => Form(
        key: context.read<Product_detailsBloc>().formKey,
        child: _buildPage(context, state)
      ),
    );
  }

  Widget _buildPage(BuildContext context, Product_detailsState state) {
    bloc ??= BlocProvider.of<Product_detailsBloc>(context)..add(InitEvent(context: context));
    return Scaffold(
      appBar: DefaultAppbar(
        title: appLanguage(context).details,
      ),
      body: state.product!=null ? ListView(
        padding: EdgeInsets.zero,
        children: [
          16.verticalSpace,
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ImageSlider(state.product!),
                20.verticalSpace,
                DetailsView(state.product,state.inStock)
              ],
            ),
          ),
          const ColorSize(),
          const CounterView(),
          16.verticalSpace,
          if(state.product!.data!.estimatedShippingTime != null)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.r),
              child: RichText(
                text: TextSpan(
                  text: '${appLanguage(context).estimated_shipping_time}: ',
                  style: Theme.of(context).textTheme.bodyLarge,
                  children: <TextSpan>[
                    TextSpan(text: state.product!.data!.estimatedShippingTime ?? '', style: appTheme(context).textTheme.headlineMedium!,)
                  ],
                ),
              ),
            ),
          if(state.product!.data!.attributes!=null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                20.verticalSpace,
                Divider(thickness: 1,color: AppColor.Divider_Color,height: 1.r,),
                8.verticalSpace,
                SectionView(
                  appLanguage(context).attributes,
                  view: AttributesView(),
                ),
              ],
            ),
          8.verticalSpace,
          Divider(thickness: 1,color: AppColor.Divider_Color,height: 1.r,),
          8.verticalSpace,
          SectionView(
            appLanguage(context).description,
            view: Container(
              margin: EdgeInsets.only(bottom: 12.r),
              child: state.product?.data?.details!=null && state.product!.data!.details!.isNotEmpty ?
              HtmlWidget(state.product?.data?.details ?? "") :
              Container(
                decoration: DesignComponent.emptyDecoration(),
                padding: EdgeInsets.all(16.r),
                alignment: Alignment.center,
                child: Text(appLanguage(context).dont_have_description,style: appTheme(context).textTheme.bodyLarge,),
              ),
            ),
          ),
          8.verticalSpace,
          Divider(thickness: 1,color: AppColor.Divider_Color,height: 1.r,),
          8.verticalSpace,
          SectionView(
            appLanguage(context).return_policy,
            view: Container(
              margin: EdgeInsets.only(bottom: 12.r),
              child: state.product?.data?.policy!=null && state.product!.data!.policy!.isNotEmpty ?
              HtmlWidget(state.product?.data?.policy ?? "") :
              Container(
                decoration: DesignComponent.emptyDecoration(),
                padding: EdgeInsets.all(16.r),
                alignment: Alignment.center,
                child: Text(appLanguage(context).dont_have_return_policy,style: appTheme(context).textTheme.bodyLarge,),
              ),
            ),
          ),
          8.verticalSpace,
          Divider(thickness: 1,color: AppColor.Divider_Color,height: 1.r,),
          8.verticalSpace,
          SectionView(
            appLanguage(context).review,
            view: ReviewView(),
          ),
          8.verticalSpace,
          Divider(thickness: 1,color: AppColor.Divider_Color,height: 1.r,),
          8.verticalSpace,
          SectionView(
            appLanguage(context).comment,
            view: CommentView(),
          ),
          8.verticalSpace,
          Divider(thickness: 1,color: AppColor.Divider_Color,height: 1.r,),
          8.verticalSpace,
          SectionView(
              appLanguage(context).vendor_info,
              view: VendorInfo(state.product),
          ),
          if(state.product!.data!.wholeSellQuantity!.isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                8.verticalSpace,
                Divider(thickness: 1,color: AppColor.Divider_Color,height: 1.r,),
                8.verticalSpace,
                SectionView(
                  appLanguage(context).whole_sell,
                  view: WholeSell(state.product),
                ),
              ],
            ),
          8.verticalSpace,
          Divider(thickness: 1,color: AppColor.Divider_Color,height: 1.r,),
          8.verticalSpace,
          SectionView(
              appLanguage(context).related_products,
              margin: EdgeInsets.zero,
              view: Container(
                margin: EdgeInsets.only(bottom: 12.r),
                child: state.product!.data!.relatedProducts!.isNotEmpty ? StaggeredGridView.countBuilder(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: state.product!.data!.relatedProducts!.length ?? 0,
                  itemBuilder: (BuildContext context, int index) => SingleProduct(
                    product: state.product!.data!.relatedProducts![index],
                    index: index,
                  ),
                  staggeredTileBuilder: (int index) => const StaggeredTile.fit(2),
                  mainAxisSpacing: 10.0.r,
                  crossAxisSpacing: 10.0.r,
                ) : Container()
              ),
          ),
          Dimension.bottomSpace
        ],
      ) : CircularProgress(height: 1.sh),
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
