import 'package:evently/Ui/tabs/favorite/favorite_tab.dart';
import 'package:evently/Ui/tabs/home%20tab/home_tab.dart';
import 'package:evently/Ui/tabs/map/map_tab.dart';
import 'package:evently/Ui/tabs/profile/profileTab.dart';
import 'package:evently/Utilis/app_assets.dart';
import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_routes.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var selectedIndex = 0;
  final List<Widget> _pages = [];

  Widget _buildPage(int index) {
    while (_pages.length <= index) {
      _pages.add(_createPageForIndex(_pages.length));
    }
    return _pages[index];
  }

  Widget _createPageForIndex(int index) {
    switch (index) {
      case 0:
        return HomeTab();
      case 1:
        return MapTab();
      case 2:
        return FavoritesTab();
      case 3:
        return ProfileTab();
      default:
        return HomeTab();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          //todo: navigate to events screen
          Navigator.pushNamed(context, AppRoutes.addEventRouteName);
        },
        child: Icon(Icons.add, size: 35),
        shape: StadiumBorder(
          side: BorderSide(color: AppColor.whiteColor, width: 4),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 5,
        child: BottomNavigationBar(
          items: [
            buildBottomNavigationBarItem(
              selectedIconName: AppAsset.selected_home_icon,
              unselectedIconName: AppAsset.unselected_home_icon,
              label: AppLocalizations.of(context)!.home,
              index: 0,
              selectedIndex: selectedIndex,
            ),
            buildBottomNavigationBarItem(
              selectedIconName: AppAsset.selected_map_icon,
              unselectedIconName: AppAsset.unselected_map_icon,
              label: AppLocalizations.of(context)!.map,
              index: 1,
              selectedIndex: selectedIndex,
            ),
            buildBottomNavigationBarItem(
              selectedIconName: AppAsset.selected_favorite_icon,
              unselectedIconName: AppAsset.unselected_favorite_icon,
              label: AppLocalizations.of(context)!.favorites,
              index: 2,
              selectedIndex: selectedIndex,
            ),
            buildBottomNavigationBarItem(
              selectedIconName: AppAsset.selected_profile_icon,
              unselectedIconName: AppAsset.unselected_profile_icon,
              label: AppLocalizations.of(context)!.profile,
              index: 3,
              selectedIndex: selectedIndex,
            ),
          ],
          currentIndex: selectedIndex,
          onTap: (value) {
            selectedIndex = value;

            setState(() {});
          },
        ),
      ),
      body: _buildPage(selectedIndex),
    );
  }

  BottomNavigationBarItem buildBottomNavigationBarItem({
    required String selectedIconName,
    required String unselectedIconName,
    required String label,
    required int? index,
    required int? selectedIndex,
  }) {
    return BottomNavigationBarItem(
      icon: selectedIndex == index
          ? Image.asset(selectedIconName)
          : Image.asset(unselectedIconName),
      label: label,
    );
  }
}
