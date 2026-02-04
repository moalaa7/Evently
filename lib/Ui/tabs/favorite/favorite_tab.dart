import 'package:evently/Ui/events/event_details.dart';
import 'package:evently/Ui/tabs/home%20tab/event_items.dart';
import 'package:evently/Ui/widgets/custom_text_formfield.dart';
import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/eventlist_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoritesTab extends StatefulWidget {
  const FavoritesTab({super.key});

  @override
  State<FavoritesTab> createState() => _FavoritesTabState();
}

class _FavoritesTabState extends State<FavoritesTab> {
  late EventlistProvider eventListProvider;
  late UserProvider userProvider;
  TextEditingController searchController = TextEditingController();
  bool _loadedFavorites = false;
  @override
  Widget build(BuildContext context) {
    eventListProvider = Provider.of<EventlistProvider>(context);
    userProvider = Provider.of<UserProvider>(context);

    if (!_loadedFavorites && userProvider.currentUser != null) {
      eventListProvider.getFavoriteEvent(userProvider.currentUser!.id);
      _loadedFavorites = true;
    }
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.01,
            vertical: height * 0.02,
          ),
          child: Column(
            children: [
              CustomTextFormField(
                controller: searchController,
                prefixIcon: Icon(
                  Icons.search,
                  color: AppColor.primaryLightColor,
                ),
                hintText: AppLocalizations.of(context)!.search_hint,
                hintStyle: AppStyle.bold16primary,
                colorBorderSide: AppColor.primaryLightColor,
                onChanged: (value) {
                  if (value == null || value.isEmpty) {
                    if (userProvider.currentUser != null) {
                      eventListProvider.getFavoriteEvent(
                        userProvider.currentUser!.id,
                      );
                    }
                  }
                  eventListProvider.searchEvent(value);
                },
              ),
              Expanded(
                child: ListView.builder(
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
                      event: searchController.text.isEmpty
                          ? eventListProvider.favoriteEventList[index]
                          : eventListProvider.filteredFavoriteEventList[index],
                    ),
                  ),
                  itemCount: searchController.text.isEmpty
                      ? eventListProvider.favoriteEventList.length
                      : eventListProvider.filteredFavoriteEventList.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
