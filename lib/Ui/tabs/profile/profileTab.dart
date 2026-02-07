import 'dart:io';

import 'package:evently/Ui/tabs/profile/language_sheet.dart';
import 'package:evently/Ui/tabs/profile/profile_img_item.dart';
import 'package:evently/Ui/tabs/profile/theme_sheet.dart';
import 'package:evently/Ui/widgets/custom_button.dart';
import 'package:evently/Utilis/app_assets.dart';
import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_routes.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:evently/models/my_user.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/provider/languge_provider.dart';
import 'package:evently/provider/theme_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {

  @override
  Widget build(BuildContext context) {
    var languageprovider = Provider.of<LanguageProvider>(context);
    var themeProvider = Provider.of<ThemeProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);
    final user = userProvider.currentUser;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius:  languageprovider.selectedLanguage=='en'?
          BorderRadiusGeometry.only(
            bottomLeft: Radius.circular(64),
          ):  BorderRadiusGeometry.only(
            bottomRight: Radius.circular(64),
          )

          ,
        ),
        toolbarHeight: height * 0.2,
        backgroundColor: AppColor.primaryLightColor,
        title: Row(

          children: [

            ProfileImgItem(),

            // Image.asset(AppAsset.routelogo),
SizedBox(width: width*0.1,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(user?.name ?? '', style: AppStyle.bold24white),
                  Text('${user?.email}' ?? '', style: AppStyle.bold16white),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.04,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            Text(
              AppLocalizations.of(context)!.language,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            SizedBox(height: height * 0.02),
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: AppColor.primaryLightColor, width: 2),
              ),
              onTap: () {
                showLanguageBottomSheet(context);
              },
              title: Text(
                languageprovider.selectedLanguage == 'en'
                    ? AppLocalizations.of(context)!.english
                    : AppLocalizations.of(context)!.arabic,
                style: AppStyle.bold20primary,
              ),
              trailing: Icon(
                Icons.arrow_drop_down_rounded,
                size: 40,
                color: AppColor.primaryLightColor,
              ),
            ),
            SizedBox(height: height * 0.03),
            Text(
              AppLocalizations.of(context)!.theme,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            SizedBox(height: height * 0.02),
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: AppColor.primaryLightColor, width: 2),
              ),
              onTap: () {
                showThemeBottomSheet(context);
              },
              title: Text(
                themeProvider.appTheme == ThemeMode.light
                    ? AppLocalizations.of(context)!.light
                    : AppLocalizations.of(context)!.dark,
                style: AppStyle.bold20primary,
              ),
              trailing: Icon(
                Icons.arrow_drop_down_rounded,
                size: 40,
                color: AppColor.primaryLightColor,
              ),
            ),
            Spacer(),
            CustomButton(
              onPressed: () => logout(),
              hasIcon: true,
              prifxIconWidget: Icon(
                Icons.logout,
                color: AppColor.whiteColor,
                size: 30,
              ),
              text: AppLocalizations.of(context)!.logout,
              textStyle: AppStyle.bold20white,
              backgroundColor: AppColor.redColor,
            ),
          ],
        ),
      ),
    );
  }

  void showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return LanguageSheet();
      },
    );
  }

  void showThemeBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return ThemeSheet();
      },
    );
  }

  void logout() async {
    await FirebaseAuth.instance.signOut();
    Provider.of<UserProvider>(context, listen: false).clearUser();
    //todo navigate to login screen
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.loginRouteName,
      (route) => false,
    );
  }
}
