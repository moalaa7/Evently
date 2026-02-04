import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/Utilis/firebaseutilis.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/models/event.dart';
import 'package:flutter/material.dart';

class EventlistProvider extends ChangeNotifier {
  List<Event> eventList = [];
  List<Event> filteredEventList = [];
  List<Event> favoriteEventList = [];
  List<String> eventNameList = [];
  List<Event> filteredFavoriteEventList = [];
  int selectedIndex = 0;

  List<String> getEventNameList(BuildContext context) {
    return eventNameList = [
      AppLocalizations.of(context)!.all,
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meating,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.workshop,
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.exhibition,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,
    ];
  }

  void changeSelectedIndex(int newSelectedIndex, String userId) {
    selectedIndex = newSelectedIndex;
    selectedIndex==0?getAllEvent(userId):getFilteredEventFromFireStore(userId);
    // notifyListeners();
  }

  void getAllEvent(String userId) async {
    QuerySnapshot<Event> querySnapshot =
        await FireBaseUtilis.getEventsCollection(userId).get();
    eventList = querySnapshot.docs.map((e) => e.data()).toList();
    filteredEventList = eventList;
    filteredEventList.sort(
    (a, b) {
       return a.dateTime.compareTo(b.dateTime)  ;
      },
    );
    notifyListeners();
  }
  void getFilteredEventFromFireStore(String userId ) async {
    var querySnapshot = await FireBaseUtilis.getEventsCollection(userId)
        .orderBy('dateTime')
        .where('eventName', isEqualTo: eventNameList[selectedIndex])
        .get();
    filteredEventList = querySnapshot.docs.map(
          (doc) {
        return doc.data();
      },
    ).toList();
    notifyListeners();
  }

  void updateIsFavorite(Event event, String userId) {
     FireBaseUtilis.getEventsCollection(userId).doc(event.id).update({'isFavorite': !event.isFavorite }).timeout(
      Duration(milliseconds: 500),
      onTimeout: () {},
    );
    selectedIndex == 0 ? getAllEvent(userId) : getFilteredEventFromFireStore(userId);
    getFavoriteEvent(userId);
    notifyListeners();
  }

  void getFavoriteEvent(String userId)async{
    var querySnapshot = await FireBaseUtilis.getEventsCollection(userId).orderBy('dateTime').where('isFavorite', isEqualTo: true).get();
    favoriteEventList= querySnapshot.docs.map(
          (doc) {
        return doc.data();
      },
    ).toList();


notifyListeners();

  }

void searchEvent(String? searchText){

    filteredFavoriteEventList= favoriteEventList.where((event) {
      return event.title.toLowerCase().contains(searchText!.toLowerCase());
    }).toList();
notifyListeners();
}


  void updateEvent(Event event, String userId) async {
    await FireBaseUtilis.getEventsCollection(userId)
        .doc(event.id)
        .update(event.toJson()).timeout(Duration(milliseconds: 500),onTimeout: () {},);
    selectedIndex == 0 ? getAllEvent(userId) : getFilteredEventFromFireStore(userId);
    // getFavoriteEvent();
    notifyListeners();
  }

  void deleteEvent(String eventId, String userId) async {
    await FireBaseUtilis.getEventsCollection(userId).doc(eventId).delete().timeout(Duration(milliseconds: 500),onTimeout: () {},);
    selectedIndex == 0 ? getAllEvent(userId) : getFilteredEventFromFireStore(userId);
    getFavoriteEvent(userId);
    notifyListeners();
  }
  // void getFilteredEvent() async {
  //   QuerySnapshot<Event> querySnapshot =
  //       await FireBaseUtilis.getEventsCollection().get();
  //   eventList = querySnapshot.docs.map((e) => e.data()).toList();
  //   filteredEventList = eventList.where((event) {
  //     return event.eventName == eventNameList[selectedIndex];
  //   }).toList();
  //   notifyListeners();
  // }
}
