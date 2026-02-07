import 'package:evently/Ui/events/event_details.dart';
import 'package:evently/Ui/tabs/home%20tab/event_items.dart';
import 'package:evently/Ui/tabs/home%20tab/event_tab_item.dart';
import 'package:evently/Ui/widgets/language_switcher.dart';
import 'package:evently/Utilis/app_assets.dart';
import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:evently/Utilis/firebaseutilis.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/eventlist_provider.dart';
import 'package:evently/provider/location_provider.dart';
import 'package:evently/provider/theme_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeTab extends StatefulWidget {
  HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  bool _loadingUser = true;

  @override
  void initState() {
    super.initState();
    _initUser();
    final locationProvider = Provider.of<LocationProvider>(
      context,
      listen: false,
    );
    locationProvider.checkPermission();
  }

  Future<void> _initUser() async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    if (userProvider.currentUser == null) {
      final fbUser = FirebaseAuth.instance.currentUser;
      if (fbUser != null) {
        final user = await FireBaseUtilis.readUser(fbUser.uid);
        if (user != null) {
          userProvider.updateUser(user);
        }
      }
    }
    if (mounted) setState(() => _loadingUser = false);
  }

  @override
  Widget build(BuildContext context) {
    var eventListProvider = Provider.of<EventlistProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);
    var themeProvider = Provider.of<ThemeProvider>(context);
    var locationProvider = Provider.of<LocationProvider>(context);
    // Wait until user is loaded to avoid null access
    if (_loadingUser || userProvider.currentUser == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    eventListProvider.getEventNameList(context);
    if (eventListProvider.eventList.isEmpty) {
      eventListProvider.getAllEvent(userProvider.currentUser!.id);
    }
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.only(
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.welcome_back,
              style: AppStyle.bold14white,
            ),
            Text(
              userProvider.currentUser?.name ?? '',
              style: AppStyle.bold24white,
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () async {
              if (themeProvider.appTheme == ThemeMode.light) {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                await prefs.setString('themeMode', 'dark');
                themeProvider.changeTheme(ThemeMode.dark);
              } else {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                await prefs.setString('themeMode', 'light');
                themeProvider.changeTheme(ThemeMode.light);
              }
            },
            icon: Icon(Icons.light_mode, color: AppColor.whiteColor, size: 30),
          ),

          SizedBox(width: width * 0.02),
          LanguageSwitcher(height: height * 0.03, width: width * 0.1),
          SizedBox(width: width * 0.02),
        ],

        bottom: AppBar(
          toolbarHeight: height * 0.1,
          backgroundColor: Theme.of(context).primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
          ),
          title: Column(
            children: [
              Row(
                children: [
                  Icon(Icons.location_on, color: AppColor.whiteColor, size: 20),
                  SizedBox(width: width * 0.02),
                  Text(
                    locationProvider.userAddress ?? '',
                    overflow: TextOverflow.ellipsis,
                    style: AppStyle.bold12white,
                  ),
                ],
              ),
              DefaultTabController(
                length: eventListProvider.eventNameList.length,

                child: TabBar(
                  isScrollable: true,
                  indicatorColor: AppColor.transparentColor,
                  dividerHeight: 0,
                  labelPadding: EdgeInsets.zero,
                  dragStartBehavior: DragStartBehavior.start,
                  tabAlignment: TabAlignment.start,
                  tabs: eventListProvider.eventNameList.map((e) {
                    return EventTabItem(
                      eventName: e,
                      isSelected:
                          eventListProvider.selectedIndex ==
                          eventListProvider.eventNameList.indexOf(e),
                      selectedBgColor: Theme.of(context).focusColor,
                      selectedTextStyle: Theme.of(context).textTheme.bodyMedium,
                      unSelectedTextStyle: AppStyle.bold16white,
                    );
                  }).toList(),

                  onTap: (index) {
                    eventListProvider.changeSelectedIndex(
                      index,
                      userProvider.currentUser!.id,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: eventListProvider.filteredEventList.isEmpty
                ? Center(
                    child: Text(
                      AppLocalizations.of(context)!.no_events_found,
                      style: AppStyle.bold20primary,
                    ),
                  )
                : ListView.separated(
                    itemBuilder: (context, index) => InkWell(
                      onTap: () {
                        //todo Navigate to event details
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => EventDetails(
                              event: eventListProvider.filteredEventList[index],
                            ),
                          ),
                        );
                      },
                      child: EventItems(
                        event: eventListProvider.filteredEventList[index],
                      ),
                    ),
                    separatorBuilder: (context, index) => SizedBox(),
                    itemCount: eventListProvider.filteredEventList.length,
                  ),
          ),
        ],
      ),
    );
  }
}
