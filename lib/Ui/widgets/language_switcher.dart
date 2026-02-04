import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently/Utilis/app_assets.dart';
import 'package:evently/Utilis/app_color.dart';
import 'package:evently/provider/languge_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_switch/flutter_advanced_switch.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageSwitcher extends StatefulWidget {
  double? width;
  double? height;

  LanguageSwitcher({super.key, this.height, this.width});

  @override
  State<LanguageSwitcher> createState() => _LanguageSwitcherState();
}

class _LanguageSwitcherState extends State<LanguageSwitcher> {
  final _controller = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<LanguageProvider>(context);
    return AnimatedToggleSwitch<String>.rolling(
      current: languageProvider.selectedLanguage,
      values: ['en', 'ar'],
      onChanged: (value) {
        if (value == 'ar')
       {   languageProvider.changeLanguage('ar');
      } else{
                languageProvider.changeLanguage('en');
      }},
      iconList: [
        Image.asset(AppAsset.us),
        Image.asset(AppAsset.eg),
      ],
      height: 40,
      indicatorSize: Size(40, 40),
      style: ToggleStyle(
          backgroundColor: AppColor.transparentColor,
          indicatorColor: AppColor.primaryLightColor
          ,
          borderColor: AppColor.primaryLightColor),
    );

    //
    //   AdvancedSwitch(
    //   onChanged: (value)async {
    //
    //    if(value==true){
    //      SharedPreferences prefs = await SharedPreferences.getInstance();
    //
    //     await prefs.setString(
    //       'language',
    //       'en',
    //     );
    //     languageprovider.changeLanguage('en');}else if(value==false) {
    //      SharedPreferences prefs = await SharedPreferences.getInstance();
    //
    //     await prefs.setString(
    //       'language',
    //       'ar',
    //     );
    //     languageprovider.changeLanguage('ar');
    //    }
    //
    //   },
    //
    //   controller: _controller,
    //   activeColor: AppColor.primaryLightColor,
    //   inactiveColor: AppColor.primaryLightColor,
    //
    //   borderRadius: BorderRadius.all(const Radius.circular(50)),
    //   width: widget.width ?? 100,
    //   height: widget.height ?? 50,
    //   enabled: true,
    //   thumb: ValueListenableBuilder(
    //     valueListenable: _controller,
    //     builder: (_, value, __) {
    //       return Image.asset(
    //         value ? AppAsset.us : AppAsset.eg,
    //         fit: BoxFit.fill,
    //       );
    //     },
    //   ),
    // );

    //
    //   AdvancedSwitch(
    //
    //
    //     controller: _controller,
    //
    //     // activeImage: AssetImage(AppAsset.eg),
    //     // inactiveImage: AssetImage('assets/images/off.png'),
    //     borderRadius: BorderRadius.all(const Radius.circular(50)),
    //     width: width??100,
    //     height: height??50,
    //     enabled: true,
    //     disabledOpacity: 0,
    //   thumb: Row(
    //     children: [
    //       Image.asset(AppAsset.eg, fit: BoxFit.fill,),
    //       Spacer()
    //     ,
    //       Image.asset(AppAsset.us, fit: BoxFit.fill,),
    //     ],
    //   )
    //
    //   //
    //   // _controller==true?Image.asset(AppAsset.eg, height: double.infinity, width: double.infinity,):
    //   // Image.asset(AppAsset.us, fit: BoxFit.fill,) ,
    //
    // );
  }
}
