import 'package:evently/Ui/Auth/forget_pass.dart';
import 'package:evently/Ui/Auth/login.dart';
import 'package:evently/Ui/Auth/sign_up.dart';
import 'package:evently/Ui/events/add_event.dart';
import 'package:evently/Ui/events/edit_event.dart';
import 'package:evently/Ui/events/location_picker.dart';
import 'package:evently/Ui/home/homeScreen.dart';
import 'package:evently/Ui/on_boarding/intro_screen.dart';
import 'package:evently/Utilis/app_routes.dart';
import 'package:evently/Utilis/app_theme.dart';
import 'package:evently/Utilis/firebaseutilis.dart';
import 'package:evently/auth_wrapper.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/models/my_user.dart';
import 'package:evently/provider/app_state_provider.dart';
import 'package:evently/provider/eventlist_provider.dart';
import 'package:evently/provider/languge_provider.dart';
import 'package:evently/provider/location_provider.dart';
import 'package:evently/provider/theme_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/root_wrapper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Ui/on_boarding/on_boarding.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // await FirebaseFirestore.instance.disableNetwork();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => LanguageProvider()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => EventlistProvider()),
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (context) => LocationProvider()),
        ChangeNotifierProvider(create: (context) => AppStateProvider()),
      ],
      child: MyApp(),
    ),
  );
}



class MyApp extends StatelessWidget {
   MyApp({super.key,});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<LanguageProvider>(context);
    var themeProvider = Provider.of<ThemeProvider>(context);
    var userProvider = Provider.of<UserProvider>(context,);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(languageProvider.selectedLanguage),
      title: 'Evently',

home: RootWrapper(),
      // home: StreamBuilder<User?>(
      //   stream: FirebaseAuth.instance.authStateChanges(),
      //   builder: (context, snapshot) {
      //     if (snapshot.connectionState == ConnectionState.waiting) {
      //       return const Scaffold(
      //         body: Center(child: CircularProgressIndicator()),
      //       );
      //     }
      //
      //     final firebaseUser = snapshot.data;
      //     if (firebaseUser == null) {
      //       userProvider.currentUser = null;
      //       return Login();
      //     }
      //
      //     return FutureBuilder<MyUser?>(
      //       future: FireBaseUtilis.readUser(firebaseUser.uid),
      //       builder: (context, userSnapshot) {
      //         if (userSnapshot.connectionState == ConnectionState.waiting) {
      //           return const Scaffold(
      //             body: Center(child: CircularProgressIndicator()),
      //           );
      //         }
      //
      //         final myUser = userSnapshot.data;
      //         if (myUser != null) {
      //           WidgetsBinding.instance.addPostFrameCallback((_) {
      //             userProvider.updateUser(myUser);
      //           });
      //         }
      //
      //         return HomeScreen();
      //       },
      //     );
      //   },
      // ),
      // initialRoute:
      //     ? AppRoutes.homeRouteName
      //     : AppRoutes.loginRouteName,
      routes: {
        AppRoutes.introRouteName: (context) => IntroductionScreen(),
        AppRoutes.onBoardingRouteName: (context) => OnBoardingScreen(),
        AppRoutes.homeRouteName: (context) => HomeScreen(),
        AppRoutes.loginRouteName: (context) => Login(),
        AppRoutes.forgetPasswordRouteName: (context) => ForgetPassword(),
        AppRoutes.signupRouteName: (context) => SignUp(),
        AppRoutes.addEventRouteName: (context) => AddEvent(),
        AppRoutes.locationPicker: (context) => LocationPicker(),
        AppRoutes.editEvent: (context) => EditEvent(),
        AppRoutes.authRouteName: (context) => AuthWrapper(),

      },

      theme: AppTheme.lightMode,
      darkTheme: AppTheme.darkMode,
      themeMode: themeProvider.appTheme,
    );
  }
}
