import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently/Ui/widgets/language_switcher.dart';
import 'package:evently/Utilis/app_assets.dart';
import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_routes.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/languge_provider.dart';
import 'package:evently/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class IntroductionScreen extends StatelessWidget {


  const IntroductionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    var themeProvider = Provider.of<ThemeProvider>(context);
    var languageProvider = Provider.of<LanguageProvider>(context);

    return Scaffold(
      //backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Image.asset(AppAsset.intrologo),
        centerTitle: true,
        //backgroundColor: AppColors.whiteColor,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: height * .02,
              ),
              Image.asset(
                AppAsset.intro_img1,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              SizedBox(
                height: height * .03,
              ),
              Text(
                AppLocalizations.of(context)!.on_boarding_title1,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              SizedBox(
                height: height * .03,
              ),
              Text(
                AppLocalizations.of(context)!.on_boarding_desc1,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(
                height: height * .03,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppLocalizations.of(context)!.language,
                    style: AppStyle.bold20primary,
                  ),
                  LanguageSwitcher(height: height * 0.05, width: width * 0.2),



                ],
              ),
              SizedBox(
                height: 16,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppLocalizations.of(context)!.theme,
                    style: AppStyle.bold20primary,
                  ),
                  AnimatedToggleSwitch<ThemeMode>.rolling(
                    current: themeProvider.appTheme,
                    values: [ThemeMode.light, ThemeMode.dark],
                    onChanged: (value) {
                      themeProvider.changeTheme(value);


                      child:
                      themeProvider.appTheme == ThemeMode.light
                          ? getSelectedItemWidget(
                          AppLocalizations.of(context)!.light)
                          : getUnSelectedItemWidget(
                          AppLocalizations.of(context)!.light);
                      // themeProvider.changeTheme(ThemeMode.dark);
                    },
                    iconList: [
                      Icon(Icons.light_mode,
                          color: themeProvider.appTheme == ThemeMode.dark
                              ? AppColor.whiteColor
                              : null),
                      Icon(Icons.nightlight,
                          color: themeProvider.appTheme == ThemeMode.light
                              ? AppColor.whiteColor
                              : null),
                    ],

                    height: 40,
                    indicatorSize: Size(40, 40),
                    style: ToggleStyle(
                        backgroundColor: AppColor.transparentColor,
                        indicatorColor: AppColor.primaryLightColor,
                        borderColor: AppColor.primaryLightColor),
                  )

                ],
              ),
              SizedBox(
                height: 16,
              ),
              ElevatedButton(
                  onPressed: () {
                    Navigator.of(context)
                        .pushReplacementNamed(AppRoutes.onBoardingRouteName);
                  },
                  style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                          horizontal: width * .04, vertical: height * .02),
                      backgroundColor: AppColor.primaryLightColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: Text(
                    AppLocalizations.of(context)!.lets_start,
                    style: AppStyle.bold20white ,
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Widget getSelectedItemWidget(String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: AppStyle.bold20primary,
        ),
        Icon(
          Icons.check,
          color: AppColor.primaryLightColor,
          size: 25,
        )
      ],
    );
  }

  Widget getUnSelectedItemWidget(String text) {
    return Text(
      text,
      style: AppStyle.bold20black,
    );
  }
}