import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:evently/models/event.dart';
import 'package:evently/provider/eventlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../provider/user_provider.dart';

class EventItems extends StatelessWidget {

 final  Event event;
  EventItems({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    var eventListProvider = Provider.of<EventlistProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
height: height*0.3,
      margin: EdgeInsets.symmetric(
          horizontal: width * 0.02, vertical: height * 0.01),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          fit: BoxFit.fill,
          image:AssetImage(event.image)
      ),

    ),
    child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.001),
            margin: EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.01),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Theme.of(context).scaffoldBackgroundColor,
            ),
            child: Column(
              children: [
                Text(event.dateTime.day.toString(),style: AppStyle.bold14primary,),
                Text(
                    DateFormat('MMM').format(event.dateTime)
                    ,style: AppStyle.bold14primary),
              ]
            ),
          ),Spacer(),
          Container(margin: EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.01),
            padding:EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.01),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Theme.of(context).scaffoldBackgroundColor,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(event.title,
                  style: Theme.of(context).textTheme.labelSmall,)),
                IconButton( onPressed: (){
                  eventListProvider.updateIsFavorite(event, userProvider.currentUser!.id);
                },icon: Icon(event.isFavorite?Icons.favorite: Icons.favorite_border,color: AppColor.primaryLightColor,)  )
              ],
            ),
          )
      ],
    ),
    );
  }
}
