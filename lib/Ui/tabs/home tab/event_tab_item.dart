import 'package:evently/Utilis/app_color.dart';
 import 'package:flutter/material.dart';

class EventTabItem extends StatelessWidget {
  final bool isSelected;
  final String eventName;
  final Color? borderColor;
  final Color selectedBgColor;
 final TextStyle? selectedTextStyle;
 final TextStyle? unSelectedTextStyle;


  // String eventName;
  // bool isSelect;
   EventTabItem({super.key,
     required this.eventName,
     required this.isSelected,
     this.borderColor,
     required this.selectedBgColor,
     required this.selectedTextStyle,
     required this.unSelectedTextStyle
   });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: width*0.03,),
      margin: EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.02),
      decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(42)
       ,   color: isSelected? selectedBgColor:AppColor.transparentColor,
      // isSelected? Theme.of(context).focusColor: AppColor.transparentColor,
border: Border.all(width: 2,color: borderColor?? Theme.of(context).focusColor)
      ),
child: Text(eventName ,style:isSelected
    ? selectedTextStyle
    : unSelectedTextStyle,

// isSelected?Theme.of(context).textTheme.bodyMedium:AppStyle.bold16white,
),

    );
  }
}
