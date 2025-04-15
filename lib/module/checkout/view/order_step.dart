import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/theme/app_color.dart';

class OrderStep extends StatelessWidget {
  String? image,index,title;
  bool? isSelected;


  OrderStep({this.image, this.index, this.title, this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: CustomPaint(
              size: Size(0.32.sw,50.h), //You can Replace this with your desired WIDTH and HEIGHT
              painter: RPSCustomPainter(color: isSelected! ? AppColor.Primary : const Color(0xFFDEE0E4)),
            ),
          ),
          Positioned(
            right: 16.r,
            child: SvgPicture.asset(image!,height: 20.r,width: 20.r,color: isSelected! ? AppColor.White.withOpacity(0.3) : AppColor.Grey.withOpacity(0.6),),
          ),
          Positioned(
            left: 20.w,
            right: 16.w,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r)
                  ),
                  color: AppColor.Text_Color,
                  elevation: 10,
                  margin: EdgeInsets.only(right: 5.r),
                  clipBehavior: Clip.antiAlias,
                  child: Container(
                    height: 22.r,
                    width: 22.r,
                    alignment: Alignment.center,
                    child: Text(index!,style: appTheme(context).textTheme.headlineSmall!.copyWith(color: AppColor.White),),
                  ),
                ),
                Text(title!,style: appTheme(context).textTheme.headlineSmall!.copyWith(color: isSelected! ?  AppColor.White : AppColor.Text_Color,),)
              ],
            ),
          )
        ],
      ),
    );
  }



}
class RPSCustomPainter extends CustomPainter{

  Color? color;


  RPSCustomPainter({this.color});

  @override
  void paint(Canvas canvas, Size size) {



    Paint paint_0 = new Paint()
      ..color = color ?? AppColor.Primary
      ..style = PaintingStyle.fill
      ..strokeWidth = 1.0;


    Path path_0 = Path();
    path_0.moveTo(size.width*0.10,size.height*0.50);
    path_0.lineTo(0,0);
    path_0.lineTo(size.width*0.90,0);
    path_0.lineTo(size.width,size.height*0.50);
    path_0.lineTo(size.width*0.90,size.height);
    path_0.lineTo(0,size.height);
    path_0.lineTo(size.width*0.10,size.height*0.50);
    path_0.close();

    canvas.drawPath(path_0, paint_0);


  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }

}
