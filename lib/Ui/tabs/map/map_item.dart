import 'package:evently/Utilis/app_style.dart';
import 'package:evently/models/event.dart';
import 'package:flutter/material.dart';

class MapItem extends StatelessWidget {

final Event event;
MapItem({super.key, required this.event});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      height: height*0.12,
      width: width*0.8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border.all(color: Theme.of(context).primaryColor)
      ),
child:
      Row(
        children: [
         Container(
           // height: height*0.3,
      width: width*0.3,
      margin: EdgeInsets.symmetric(
      horizontal: width * 0.02, vertical: height * 0.01),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
            fit: BoxFit.fill,
            image:AssetImage(event.image)
        ),
      ),),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(event.title, style: AppStyle.bold16primary)
                ,Text(event.address??"",style: Theme.of(context).textTheme.labelSmall,)
              ],
            ),
          )
        ],
      ),
    );
  }
}
