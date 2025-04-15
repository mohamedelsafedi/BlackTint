import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/circular_progress.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/empty_page.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/transactions/data/transactions.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/transactions_bloc.dart';
import '../bloc/transactions_event.dart';
import '../bloc/transactions_state.dart';

class TransactionsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => TransactionsBloc()..add(InitEvent()),
      child: BlocBuilder<TransactionsBloc,TransactionsState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, TransactionsState state) {
    final bloc = BlocProvider.of<TransactionsBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage().transactions),
      body: state.transactions==null || state.pageState==PageState.Loading ? CircularProgress(
          height: 1.sh
      ) :  state.transactions!.data!.isEmpty ? EmptyPage(
        message: appLanguage().no_data_found.replaceAll('@', appLanguage().transactions.toLowerCase()),
        image: Assets.transactions,
      ) : ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: state.transactions!.data!.length,
        itemBuilder: (BuildContext context, int index){
          return ListAnimation(
              index: index,
              child: singleDeposit(state.transactions!.data![index],index)
          );
        },
      ),
    );
  }

  Widget singleDeposit(TransactionData data, int index) {
    return Card(
      elevation: Dimension.cardElevation,
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.all(16.r).copyWith(top: index == 0 ? 16.r : 0),
      color: AppColor.White,
      child: Container(
        padding: EdgeInsets.all(10.r),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Row(
                    children: [
                      Expanded(child: Text(data.txnid ?? '',style: appTheme().textTheme.headlineLarge,)),
                      10.horizontalSpace,
                      InkWell(
                        onTap: ()=>Helper.copyText(data.txnid!),
                        child: Icon(Icons.copy,color: AppColor.Primary,size: 18.r,),
                      )
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text('${getTypeSymbol(data.type!)}${data.currencySign ?? ''}${data.amount!}',style: appTheme().textTheme.bodyLarge!.copyWith(color: getTypeColor(data.type!)),textAlign: TextAlign.end,),
                ),
              ],
            ),
            5.verticalSpace,
            Row(
              children: [
                Expanded(
                  child: Text(data.method ?? '',style: appTheme().textTheme.bodyLarge,),
                ),
                Expanded(
                  child: Text(Helper.getFormatDate('dd MMM,yyyy',data.createdAt!),style: appTheme().textTheme.bodyLarge,textAlign: TextAlign.end,),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color getTypeColor(String type) {
    if(type.toLowerCase() == 'plus') {
      return AppColor.Green;
    } else {
      return AppColor.Red;
    }
  }

  String getTypeSymbol(String type) {
    if(type.toLowerCase() == 'plus') {
      return '+';
    } else {
      return '-';
    }
  }
}

