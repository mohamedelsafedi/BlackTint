import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/circular_progress.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/default_dialog.dart';
import 'package:king_commerce/Widgets/empty_page.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/deposits/data/deposits.dart';
import 'package:king_commerce/module/deposits/view/add_deposit.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/deposits_bloc.dart';
import '../bloc/deposits_event.dart';
import '../bloc/deposits_state.dart';

class DepositsPage extends StatelessWidget {
  DepositsBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => DepositsBloc()..add(InitEvent()),
      child: BlocBuilder<DepositsBloc,DepositsState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, DepositsState state) {
    bloc ??= BlocProvider.of<DepositsBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage().deposit),
      body: state.deposits==null || state.pageState==PageState.Loading ? CircularProgress(
          height: 1.sh
      ) :  state.deposits!.data!.isEmpty ? EmptyPage(
        message: appLanguage().no_data_found.replaceAll('@', appLanguage().deposit.toLowerCase()),
        image: Assets.emptyDeposit,
      ) : ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: state.deposits!.data!.length,
        itemBuilder: (BuildContext context, int index){
          return ListAnimation(
              index: index,
              child: singleDeposit(state.deposits!.data![index],index)
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: ()=> addDeposit(context),
        label: Text(appLanguage(context).deposit,style: Theme.of(context).textTheme.headlineLarge!.copyWith(color: AppColor.White),),
        icon: Icon(Icons.add_circle_outline_outlined,color: AppColor.White,),
        backgroundColor: AppColor.Primary,
      ),
    );
  }

  Widget singleDeposit(DepositData data, int index) {
    return Card(
      elevation: Dimension.cardElevation,
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.all(16.r).copyWith(top: index == 0 ? 16.r : 0),
      color: AppColor.White,
      child: Container(
        padding: EdgeInsets.all(10.r),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 5.r,
                margin: EdgeInsets.only(right: 10.r),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    color: getStatusColor(data.status!)
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Row(
                            children: [
                              Text('#${data.depositNumber ?? ' '}',style: appTheme().textTheme.headlineLarge,),
                              10.horizontalSpace,
                              InkWell(
                                onTap: ()=>Helper.copyText(data.depositNumber ?? ''),
                                child: Icon(Icons.copy,color: AppColor.Primary,size: 18.r,),
                              )
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text('${data.currencyCode!}${data.amount!}',style: appTheme().textTheme.bodyLarge!.copyWith(color: AppColor.Primary),textAlign: TextAlign.end,),
                        ),
                      ],
                    ),
                    5.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: data.method!=null ? Text(data.method ?? '',style: appTheme().textTheme.bodyLarge,) :
                          Row(
                            children: [
                              ElevatedButton(
                                onPressed: ()=>bloc!.goForPayment(data.paymentUrl ?? ''),
                                style: ButtonStyle(
                                  minimumSize: const MaterialStatePropertyAll<Size>(Size.zero),
                                  backgroundColor: MaterialStatePropertyAll<Color>(AppColor.Primary),
                                  padding: MaterialStatePropertyAll<EdgeInsetsGeometry>(EdgeInsets.symmetric(horizontal: 16.r,vertical: 8.r))
                                ),
                                child: Text(appLanguage().pay_now,style: appTheme().textTheme.headlineSmall!.copyWith(
                                  color: AppColor.White,
                                  fontWeight: Dimension.textMedium
                                ),)
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Text(Helper.getFormatDate('dd MMM,yyyy',data.createdAt!),style: appTheme().textTheme.bodyLarge,textAlign: TextAlign.end,),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color getStatusColor(String status) {
    if(status.toInt==0) {
      return Colors.amberAccent;
    } else if(status.toInt==1) {
      return Colors.teal;
    } else {
      return Colors.redAccent;
    }
  }

  void addDeposit(BuildContext context)async{
    var data = await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context){
          return DefaultDialog(
            title: appLanguage(context).deposit,
            barrierDismissible: false,
            child: AddDeposit(bloc!),
          );
        }
    );
    if(data!=null) {
      //provider.getData();
    }
  }
}

