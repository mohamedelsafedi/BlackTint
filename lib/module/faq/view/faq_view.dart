import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:king_commerce/Widgets/circular_progress.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/faq/data/faq.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/faq_bloc.dart';
import '../bloc/faq_event.dart';
import '../bloc/faq_state.dart';

class FaqPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => FaqBloc()..add(InitEvent()),
      child: BlocBuilder<FaqBloc,FaqState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, FaqState state) {
    final bloc = BlocProvider.of<FaqBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage(context).faq),
      body: state.faq==null ? CircularProgress(height: 1.sh) :
      ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: state.faq!.data!.length,
          itemBuilder: (context,index){
            return ListAnimation(
                child: faqItem(state.faq!.data![index],index),
                index: index
            );
          }
      ),
    );
  }

  Widget faqItem(FaqData data, int index) {
    return ExpansionTile(
      title: Text(data.title ?? '',style: TextStyle(fontSize: 16.spMin,fontWeight: Dimension.textMedium),),
      childrenPadding: EdgeInsets.symmetric(horizontal: 16.r),
      children: [
        HtmlWidget(
          data.details ?? '',
          textStyle: appTheme().textTheme.bodyLarge,
        ),
      ],
    );
  }
}

