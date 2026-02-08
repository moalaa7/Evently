import 'package:evently/Ui/widgets/custom_button.dart';
import 'package:evently/Ui/widgets/custom_text_formfield.dart';
import 'package:evently/Ui/widgets/language_switcher.dart';
import 'package:evently/Utilis/app_assets.dart';
import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_routes.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:evently/Utilis/dialog_utilis.dart';
import 'package:evently/Utilis/firebaseutilis.dart';
import 'package:evently/Utilis/validators.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/models/my_user.dart';
import 'package:evently/provider/eventlist_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignUp extends StatefulWidget {
  SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController emailController = TextEditingController();

  TextEditingController nameController = TextEditingController();

  TextEditingController rePasswordController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
bool isSecure=true;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Theme.of(context).secondaryHeaderColor),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Text(
          AppLocalizations.of(context)!.register,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.02),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(
                  AppAsset.eventlylogoPrimaryColor,
                  height: height * 0.2,
                ),
                SizedBox(height: height * 0.02),
                CustomTextFormField(
                  validator: (name) => AppValidators.validateUsername(name),
                  colorBorderSide: Theme.of(context).highlightColor,
                  controller: nameController,
                  prefixIcon: Icon(Icons.person),
                  hintText: AppLocalizations.of(context)!.username,
                ),
                SizedBox(height: height * 0.02),
                CustomTextFormField(
                  colorBorderSide: Theme.of(context).highlightColor,
                  validator: (val) => AppValidators.validateEmail(val),
                  controller: emailController,
                  prefixIcon: Icon(Icons.email),
                  hintText: AppLocalizations.of(context)!.email,
                ),
                SizedBox(height: height * 0.02),
                CustomTextFormField(
                  colorBorderSide: Theme.of(context).highlightColor,
                  validator: (val) => AppValidators.validatePassword(val),
                  controller: passwordController,
                  hintText: AppLocalizations.of(context)!.password,
                  prefixIcon: Icon(Icons.lock_outline),
                  suffixIcon:   IconButton(onPressed: () {
                    isSecure==true?isSecure=false:isSecure=true;
                    setState(() {

                    });
                  }, icon: isSecure? Icon(Icons.visibility): Icon(Icons.visibility_off))
                  ,
                  obscureText: isSecure,
                  obscuringCharacter: '*',

                ),
                SizedBox(height: height * 0.02),
                CustomTextFormField(
                  colorBorderSide: Theme.of(context).highlightColor,
                  validator: (val) => AppValidators.validateConfirmPassword(
                    val,
                    passwordController.text,
                  ),
                  controller: rePasswordController,
                  hintText: AppLocalizations.of(context)!.re_password,
                  prefixIcon: Icon(Icons.lock_outline),
                  suffixIcon:   IconButton(onPressed: () {
                    isSecure==true?isSecure=false:isSecure=true;
                    setState(() {

                    });
                  }, icon: isSecure? Icon(Icons.visibility): Icon(Icons.visibility_off))
                  ,
                  obscureText: isSecure,
                  obscuringCharacter: '*',

                ),
                SizedBox(height: height * 0.02),
                CustomButton(
                  onPressed: () {
                    signUp();
                  },
                  text: AppLocalizations.of(context)!.sign_up,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.already_have_an_account,
                      style: Theme.of(
                        context,
                      ).copyWith().textTheme.headlineLarge,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        textAlign: TextAlign.end,
                        AppLocalizations.of(context)!.login,
                        style: AppStyle.bold20primary.copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor: AppColor.primaryLightColor,
                        ),
                      ),
                    ),
                  ],
                ),SizedBox(height: height * 0.02),
                Center(child: LanguageSwitcher(height: height*0.05,width: width*0.2,)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void signUp() async {
    if (formKey.currentState!.validate()) {
      DialogUtils.showLoading(context: context, loadingText: 'Loading.....');
      try {
        // todo create user in firebase auth

        final credential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
              email: emailController.text,
              password: passwordController.text,
            );
        //todo save user to firestore
        MyUser user = MyUser(
          id: credential.user?.uid ?? '',
          name: nameController.text,
          email: emailController.text,
        );
        await FireBaseUtilis.addUser(user);
        // todo save user in provider
        var userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.updateUser(user);
        //todo change selected index
        var eventListProvider = Provider.of<EventlistProvider>(
          context,
          listen: false,
        );
        eventListProvider.changeSelectedIndex(0, userProvider.currentUser!.id);
        //todo hide loading
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(

          posAction: () {

            Navigator.pushNamedAndRemoveUntil(context, AppRoutes.homeRouteName,
                (route) => false,);
            // pushReplacementNamed(context, AppRoutes.homeRouteName);
          },context: context,
            message: AppLocalizations.of(context)!.register_success,
            posActionName: "ok",
        );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          //todo: hide loading
          DialogUtils.hideLoading(context: context);
          //todo: show Message
          DialogUtils.showMessage(
            context: context,
            message: 'The password provided is too weak.',
            title: 'Error',
            posActionName: 'OK',
          );
        } else if (e.code == 'email-already-in-use') {
          //todo: hide loading
          DialogUtils.hideLoading(context: context);
          //todo: show Message
          DialogUtils.showMessage(
            context: context,
            message: 'The account already exists for that email.',
            title: 'Error',
            posActionName: 'OK',
          );
        } else if (e.code == 'network-request-failed') {
          //todo: hide loading
          DialogUtils.hideLoading(context: context);
          //todo: show Message
          DialogUtils.showMessage(
            context: context,
            message:
                ' network error (such as timeout, interrupted connection or unreachable host) has occurred.',
            title: 'Error',
            posActionName: 'OK',
          );
        }
      } catch (e) {
        //todo: hide loading
        DialogUtils.hideLoading(context: context);
        //todo: show Message
        DialogUtils.showMessage(
          context: context,
          message: e.toString(),
          title: 'Error',
          posActionName: 'OK',
        );
      }
    }
  }
}
