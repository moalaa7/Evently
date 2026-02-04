import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/languge_provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageSheet extends StatelessWidget {
  const LanguageSheet({super.key});

  @override
  Widget build(BuildContext context) {
    var languageprovider = Provider.of<LanguageProvider>(context);
    return Column(
      children: [
        //         Row(
        //           children: [
        //             Text(AppLocalizations.of(context)!.english, style: AppStyle.bold20primary,),
        //             Icon(Icons.check, color: AppColor.primaryLightColor,)
        //
        //
        // ]
        //         )
        ListTile(
          title: Text(
            AppLocalizations.of(context)!.english,
            style: languageprovider.selectedLanguage == 'en'
                ? AppStyle.bold20primary
                : Theme.of(context).textTheme.headlineLarge,
          ),
          trailing: languageprovider.selectedLanguage == 'en'
              ? Icon(Icons.check_circle, color: AppColor.primaryLightColor)
              : SizedBox(),
          onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setString(
                'language', 'en');
            languageprovider.changeLanguage('en');
            Navigator.pop(context);
          },
        ),
        ListTile(
          title: Text(
            AppLocalizations.of(context)!.arabic,
            style: languageprovider.selectedLanguage == 'ar'
                ? AppStyle.bold20primary
                : Theme.of(context).textTheme.headlineLarge,
          ),
          trailing: languageprovider.selectedLanguage == 'ar'
              ? Icon(Icons.check_circle, color: AppColor.primaryLightColor)
              : SizedBox(),
          onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setString(
              'language',
              'ar',
            ); // Use 'dark' not localized string
            languageprovider.changeLanguage('ar');
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}
