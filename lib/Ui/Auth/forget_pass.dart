import 'package:evently/Ui/widgets/custom_button.dart';
import 'package:evently/Utilis/app_assets.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        iconTheme: IconThemeData(color: Theme.of(context).secondaryHeaderColor),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Text(AppLocalizations.of(context)!.forgot_password , style: Theme.of(context).textTheme.headlineLarge),
      ),
      body: Padding(

        padding:   EdgeInsets.symmetric(horizontal: width*0.03,vertical: height*0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(AppAsset.forgetpassBG),
            SizedBox(height: height*0.04,),

            CustomButton(onPressed: () {
              // todo: navigate to reset password screen
            }, text: AppLocalizations.of(context)!. reset_password)
          ],
        ),
      ),

    );
  }
}
