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
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Login extends StatefulWidget {
  Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailController = TextEditingController(
    // text: 'memo@gmail.com',
  );

  TextEditingController passwordController = TextEditingController(
    // text: 'memo12345',
  );

  final _formKey = GlobalKey<FormState>();
  bool isSecure = true;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.03,
              vertical: height * 0.02,
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Image.asset(
                    AppAsset.eventlylogoPrimaryColor,

                    // height: height*0.2,
                  ),
                  SizedBox(height: height * 0.02),

                  CustomTextFormField(
                    // borderColor
                    colorBorderSide: Theme.of(context).highlightColor,
                    validator: (val) => AppValidators.validateEmail(val),
                    controller: emailController,
                    hintStyle: Theme.of(context).textTheme.displayMedium,
                    hintText: AppLocalizations.of(context)!.email,
                    prefixIcon: Icon(Icons.email_rounded),
                  ),
                  SizedBox(height: height * 0.02),
                  CustomTextFormField(
                    colorBorderSide: Theme.of(context).highlightColor,
                    validator: (val) => AppValidators.validatePassword(val),
                    controller: passwordController,
                    hintStyle: Theme.of(context).textTheme.displayMedium,
                    hintText: AppLocalizations.of(context)!.password,
                    prefixIcon: Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      onPressed: () {
                        isSecure == true ? isSecure = false : isSecure = true;
                        setState(() {});
                      },
                      icon: isSecure
                          ? Icon(Icons.visibility)
                          : Icon(Icons.visibility_off),
                    ),
                    obscureText: isSecure,
                    obscuringCharacter: '*',
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          // todo: navigate to reset password screen
                          Navigator.pushNamed(
                            context,
                            AppRoutes.forgetPasswordRouteName,
                          );
                        },
                        child: Text(
                          AppLocalizations.of(context)!.forgot_password,
                          style: AppStyle.bold16primary.copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor: AppColor.primaryLightColor,
                            decorationThickness: 2,
                          ),
                        ),
                      ),
                    ],
                  ),
                  CustomButton(
                    size: Size(width, height * 0.07),
                    onPressed: () {
                      login();
                    },
                    text: AppLocalizations.of(context)!.login,
                  ),
                  SizedBox(height: height * 0.02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.dont_have_an_account,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      TextButton(
                        onPressed: () {
                          // todo: navigate to signup screen
                          Navigator.pushNamed(
                            context,
                            AppRoutes.signupRouteName,
                          );
                        },
                        child: Text(
                          AppLocalizations.of(context)!.create_account,
                          style: AppStyle.bold16primary.copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor: AppColor.primaryLightColor,
                            decorationThickness: 2,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          indent: width * 0.03,
                          endIndent: width * 0.03,
                          color: AppColor.primaryLightColor,
                          thickness: 2,
                        ),
                      ),
                      Text(
                        AppLocalizations.of(context)!.or,
                        style: AppStyle.bold18primary,
                      ),
                      Expanded(
                        child: Divider(
                          indent: width * 0.03,
                          endIndent: width * 0.03,
                          color: AppColor.primaryLightColor,
                          thickness: 2,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.02),
                  CustomButton(
                    onPressed: () async {
                      await signInWithGoogle();
                    },
                    text: AppLocalizations.of(context)!.login_with_google,
                    size: Size(width, height * 0.08),
                    backgroundColor: AppColor.transparentColor,
                    borderColorSide: AppColor.primaryLightColor,
                    textStyle: AppStyle.bold20primary,
                    prifxIconWidget: Image.asset(AppAsset.googleLogo),
                    hasIcon: true,
                    mainAxisAlignment: MainAxisAlignment.center,
                  ),
                  SizedBox(height: height * 0.02),
                  LanguageSwitcher(height: height * 0.05, width: width * 0.2),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void login() async {
    if (_formKey.currentState!.validate()) {
      DialogUtils.showLoading(context: context, loadingText: 'Loading...');
      try {
        final credential = await FirebaseAuth.instance
            .signInWithEmailAndPassword(
              email: emailController.text,
              password: passwordController.text,
            );
        //todo read user from firestore

        var user = await FireBaseUtilis.readUser(credential.user?.uid ?? '');
        if (user == null) {
          return;
        } // todo save user in provider
        var userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.updateUser(user);
        //todo change selected index
        var eventListProvider = Provider.of<EventlistProvider>(
          context,
          listen: false,
        );
        eventListProvider.changeSelectedIndex(0, userProvider.currentUser!.id);
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(
          posActionName: "ok",
          posAction: () {
            Navigator.pushReplacementNamed(context, AppRoutes.homeRouteName);
            // Navigator.pushNamed(context, AppRoutes.homeRouteName);
          },
          context: context,
          message: AppLocalizations.of(context)!.login_success,
        );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'invalid-credential') {
          //todo: hide loading
          DialogUtils.hideLoading(context: context);
          //todo: show Message
          DialogUtils.showMessage(
            context: context,
            message:
                'The supplied auth credential is incorrect, malformed or has expired.',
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
                'A network error (such as timeout, interrupted connection or unreachable host)'
                ' has occurred.',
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
  // Future<UserCredential?> signInWithGoogle() async {
  //   // Trigger the authentication flow
  //   final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

  //   // Obtain the auth details from the request
  //   if (googleUser == null)return  null;

  //   final GoogleSignInAuthentication googleAuth = googleUser.authentication;

  //   // Create a new credential
  //   final credential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);

  //   // Once signed in, return the UserCredential
  //   final  userCredential= await FirebaseAuth.instance.signInWithCredential(credential);
  //   MyUser user = MyUser(
  //       id:userCredential.user!.uid,
  //       name: userCredential.additionalUserInfo?.profile?["name"],
  //       email:  userCredential.additionalUserInfo?.profile?["email"],);
  //   await FireBaseUtilis.addUser(user);
  //   return userCredential;

  // }
  Future<UserCredential?> signInWithGoogle() async {
    if (!mounted) return null;
    DialogUtils.showLoading(context: context, loadingText: 'Loading...');
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        if (mounted) DialogUtils.hideLoading(context: context);
        return null;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
      final firebaseUser = userCredential.user!;

      final MyUser user = MyUser(
        id: firebaseUser.uid,
        name: firebaseUser.displayName ?? googleUser.displayName ?? '',
        email: firebaseUser.email ?? '',
      );
      await FireBaseUtilis.addUser(user);

      if (!mounted) return userCredential;
      var userProvider = Provider.of<UserProvider>(context, listen: false);
      userProvider.updateUser(user);
      var eventListProvider = Provider.of<EventlistProvider>(
        context,
        listen: false,
      );
      eventListProvider.changeSelectedIndex(0, userProvider.currentUser!.id);

      DialogUtils.hideLoading(context: context);
      DialogUtils.showMessage(
        posActionName: 'ok',
        posAction: () {
          Navigator.pushReplacementNamed(context, AppRoutes.homeRouteName);
        },
        context: context,
        message: AppLocalizations.of(context)!.login_success,
      );
      return userCredential;
    } on PlatformException catch (e) {
      if (!mounted) return null;
      DialogUtils.hideLoading(context: context);
      String message = e.message ?? e.toString();
      if (e.code == 'channel-error') {
        message =
            'Google Sign-In connection failed. Please fully close the app and open it again (do not use hot reload). If it persists, check that your app\'s SHA-1 is added in Firebase Console.';
      }
      DialogUtils.showMessage(
        context: context,
        message: message,
        title: 'Google Sign-In Error',
        posActionName: 'OK',
      );
      return null;
    } on FirebaseAuthException catch (e) {
      if (!mounted) return null;
      DialogUtils.hideLoading(context: context);
      DialogUtils.showMessage(
        context: context,
        message: e.message ?? e.code,
        title: 'Error',
        posActionName: 'OK',
      );
      return null;
    } catch (e) {
      if (!mounted) return null;
      DialogUtils.hideLoading(context: context);
      DialogUtils.showMessage(
        context: context,
        message: e.toString(),
        title: 'Error',
        posActionName: 'OK',
      );
      return null;
    }
  }

  //
  // Future<UserCredential> signInWithGoogle() async {
  //
  //       // Trigger the authentication flow
  //   final GoogleSignInAccount googleUser = await GoogleSignIn().signIn();
  //       // .instance        .authenticate();
  //
  //   // if (googleUser == null) {
  //   //   return ;
  //   // }
  //
  //   // Obtain the auth details from the request
  //   final GoogleSignInAuthentication? googleAuth =
  //       await googleUser?.authentication;
  //
  //   // Create a new credential
  //   final credential = GoogleAuthProvider.credential(
  //     idToken: googleAuth?.idToken,
  //   );
  //
  //   // Once signed in, return the UserCredential
  //   return await FirebaseAuth.instance.signInWithCredential(credential);
  // }
}
