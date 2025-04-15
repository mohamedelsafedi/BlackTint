import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/utils/dimension.dart';

class SectionView extends StatefulWidget {
  final String title;
  final Widget view;
  final EdgeInsetsGeometry? margin;
  const SectionView(this.title,{required this.view, this.margin,Key? key}) : super(key: key);

  @override
  State<SectionView> createState() => _SectionViewState();
}

class _SectionViewState extends State<SectionView> with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(widget.title,style: appTheme(context).textTheme.headlineLarge!.copyWith(
          fontSize: 18.spMin,
          fontWeight: Dimension.textMedium
      ),),
      initiallyExpanded: true,
      maintainState: true,
      tilePadding: EdgeInsets.symmetric(horizontal: 16.r),
      childrenPadding: widget.margin ?? EdgeInsets.symmetric(horizontal: 16.r),
      children: [
        widget.view
      ],
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
