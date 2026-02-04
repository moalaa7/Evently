import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:evently/provider/theme_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeSheet extends StatelessWidget {

  const ThemeSheet({super.key});

  @override
  Widget build(BuildContext context) {
    var themeprovider = Provider.of<ThemeProvider>(context);
    return Column(
      children: [
        ListTile(
          title: Text('Light', style: themeprovider.appTheme==ThemeMode.light?

          AppStyle.bold20primary:Theme.of(context).textTheme.headlineLarge, ),
          trailing:
          themeprovider.appTheme==ThemeMode.light?
          Icon(Icons.check_circle, color: AppColor.primaryLightColor,):SizedBox(),
          onTap: ()async{


            SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setString('themeMode', 'light'); // Use 'light' not localized string
            themeprovider.changeTheme(ThemeMode.light);
            Navigator.pop(context);
          },
        ),
        ListTile(
          title: Text('Dark',style: themeprovider.appTheme==ThemeMode.dark?

          AppStyle.bold20primary:Theme.of(context).textTheme.headlineLarge, ),
          trailing:
          themeprovider.appTheme==ThemeMode.dark?
          Icon(Icons.check_circle , color: AppColor.primaryLightColor,):SizedBox(),
          onTap: ()async{
            SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setString('themeMode', 'dark'); // Use 'light' not localized string
            themeprovider.changeTheme(ThemeMode.dark);
            Navigator.pop(context);
          },),

      ],
    );
  }
}
