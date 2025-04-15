import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/circular_progress.dart';
import 'package:king_commerce/Widgets/empty_view.dart';
import 'package:king_commerce/Widgets/grid_animation.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/data/category.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/category_bloc.dart';
import '../bloc/category_event.dart';
import '../bloc/category_state.dart';

class CategoryPage extends StatefulWidget {
  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> with AutomaticKeepAliveClientMixin{
  CategoryBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => CategoryBloc()..add(InitEvent()),
      child: BlocBuilder<CategoryBloc,CategoryState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, CategoryState state) {
    bloc ??= BlocProvider.of<CategoryBloc>(context);

    return Scaffold(
      body: state.category != null ? Row(
        children: [
          SizedBox(
            width: 0.3.sw,
            height: 1.sh,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: state.category?.data?.length ?? 0,
              padding: EdgeInsets.zero,
              itemBuilder: (listContext,index){
                return GridAnimation(
                  column: 1,
                  index: index,
                  child: singleCategory(state.category!.data![index],index)
                );
              },
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical:16.r,horizontal: 10.r),
                  child: Text(
                    state.category?.data?[state.selectedCategory].name ?? '',
                    style: appTheme(context).textTheme.headlineLarge,
                  ),
                ),
                Expanded(
                  child: state.category!.data![state.selectedCategory].subcategory!=null ? Container(
                    child: state.category!.data![state.selectedCategory].subcategory!.isNotEmpty ?
                    SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Card(
                            margin: EdgeInsets.all(10.r).copyWith(top: 0),
                            elevation: Dimension.cardElevation,
                            clipBehavior: Clip.antiAlias,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: state.category!.data![state.selectedCategory].subcategory!.length ?? 0,
                              padding: EdgeInsets.zero,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (listContext,index){
                                return ListAnimation(
                                    index: index,
                                    child: singleSubCategory(state.category!.data![state.selectedCategory].subcategory![index],index)
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ) : EmptyView(message: appLanguage(context).no_subcategories),
                  ) : CircularProgress(height: 1.sh),
                ),
              ],
            ),
          )
        ],
      ) : CircularProgress(height: 1.sh),
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;

  Widget singleCategory(CategoryData data, int index) {
    return Material(
      color: Colors.transparent,
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 12.r,vertical: 12.r).copyWith(
            top: index == 0 ? 12.r : 8.r
        ),
        clipBehavior: Clip.antiAlias,
        elevation: bloc!.state.selectedCategory == index ? 20 : 0,
        color: bloc!.state.selectedCategory == index ? AppColor.White : AppColor.Primary.withOpacity(0.1),
        child: InkWell(
          onTap: ()=> bloc!.add(ChangeCategoryEvent(data.subcategories!, index)),
          borderRadius: BorderRadius.circular(5.r),
          child: Column(
            children: [
              Container(
                height: 0.2.sw,
                width: 0.2.sw,
                padding: EdgeInsets.all(8.r),
                child: CachedImage(
                  imageUrl: data.icon ?? '',
                  height: 30.r,
                  width: 30.r,
                  color: AppColor.Primary,
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 12.r).copyWith(
                    bottom: 5.r
                ),
                child: Text(
                  data.name ?? '',
                  style: appTheme(context).textTheme.headlineMedium!.copyWith(
                      color: bloc!.state.selectedCategory == index ? AppColor.Primary : AppColor.Text_Color
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget singleSubCategory(Subcategory data, int index) {
    return ExpansionTile(
      title: InkWell(
        onTap: (){
          goToPage(Routes.SEARCH_PRODUCTS,arguments: <String,String>{
            AppConstant.category : bloc!.state.category!.data![bloc!.state.selectedCategory].id.toString(),
            AppConstant.subcategory : data.id.toString(),
          });
        },
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.r,horizontal: 16.r),
          child: Text(data.name!,style: appTheme(context).textTheme.bodyLarge!.copyWith(
              fontSize: 16.spMin,
              fontWeight: Dimension.textMedium
          ),),
        ),
      ),
      tilePadding: EdgeInsets.only(right: 16.r),
      onExpansionChanged: (state){
        if(state){
          bloc!.add(ChangeSubCategoryEvent(data.childCategories!,index));
        }
      },
      expandedAlignment: Alignment.centerLeft,
      children: [
        Container(
          color: AppColor.Primary.withOpacity(0.1),
          width: double.infinity,
          padding: EdgeInsets.all(10.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: data.childCategory==null ? [
              CircularProgress(height: 0.2.sh)
            ] : data.childCategory!.isNotEmpty ? data.childCategory!.asMap().map((index, value) => MapEntry(index,
                InkWell(
                  onTap: (){
                    goToPage(Routes.SEARCH_PRODUCTS,arguments: <String,String>{
                      AppConstant.category : bloc!.state.category!.data![bloc!.state.selectedCategory].id.toString(),
                      AppConstant.subcategory : data.id.toString(),
                      AppConstant.childcategory : value.id.toString(),
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.r,vertical: 12.r),
                    width: double.infinity,
                    child: Text(data.childCategory![index].name!.trim(),style: appTheme().textTheme.bodyLarge,),
                  ),
                )
            )).values.toList() : [
              EmptyView(message: appLanguage().no_child_categories,height: 0.2.sh)
            ]
          ),
        )
      ],
    );
  }
}

