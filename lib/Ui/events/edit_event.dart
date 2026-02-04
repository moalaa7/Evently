import 'package:evently/Ui/tabs/home%20tab/event_tab_item.dart';
import 'package:evently/Ui/widgets/custom_button.dart';
import 'package:evently/Ui/widgets/custom_text_formfield.dart';
import 'package:evently/Utilis/app_assets.dart';
import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_routes.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/models/event.dart';
import 'package:evently/provider/eventlist_provider.dart';
import 'package:evently/provider/location_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class EditEvent extends StatefulWidget {
  EditEvent({super.key});

  @override
  State<EditEvent> createState() => _EditEventState();
}

class _EditEventState extends State<EditEvent> {
  int selectedIndex = EventlistProvider().selectedIndex;
  bool isSelect = false;
  final _formKey = GlobalKey<FormState>();
  late EventlistProvider eventListProvider;
  late LocationProvider locationProvider;
  TextEditingController titleController = TextEditingController();

  TextEditingController descriptionController = TextEditingController();

  Event? event;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String FormatedTime = '';
  String selectedImage = '';
  String selectedeventName = '';

  //
  //   @override
  //   void initState() {
  //     // TODO: implement initState
  //     super.initState();
  //     titleController = TextEditingController(text: widget.event?.title ?? '');
  //     descriptionController = TextEditingController(
  //       text: widget.event?.description ?? '',
  //     );
  //     selectedDate = widget.event?.dateTime;
  //     FormatedTime = widget.event?.time ?? '';
  //     selectedTime = TimeOfDay.fromDateTime(
  //       widget.event?.dateTime ?? DateTime.now(),
  //     );
  // // selectedIndex=  eventListProvider.  eventNameList.indexOf(widget.event?.eventName ?? '')-1;
  //
  //
  //
  //   }

  @override
  Widget build(BuildContext context) {
    eventListProvider = Provider.of<EventlistProvider>(context, listen: false);
    locationProvider = Provider.of<LocationProvider>(context);

    // Localized event names & their corresponding images
    List<String> eventNameList = [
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
    List<String> eventImageList = [
      AppAsset.sportBg,
      AppAsset.birthdayBg,
      AppAsset.meetingBg,
      AppAsset.gamingBg,
      AppAsset.workShopBg,
      AppAsset.bookClubBg,
      AppAsset.exhibitionBg,
      AppAsset.holidayBg,
      AppAsset.eatingBg,
    ];

    // Initialize screen state once from the passed event
    if (event == null) {
      event = ModalRoute.of(context)!.settings.arguments as Event;

      // Find the index of the event type; fall back to 0 if not found
      final initialIndex = eventNameList.indexOf(event!.eventName);
      selectedIndex = initialIndex >= 0 ? initialIndex : 0;

      titleController.text = event!.title;
      descriptionController.text = event!.description;
      selectedDate = event!.dateTime;
      FormatedTime = event!.time;
      selectedTime = TimeOfDay.fromDateTime(event!.dateTime);
      locationProvider.eventAddress = event!.address;
      if (event!.latitude != null && event!.longitude != null) {
        locationProvider.selectedLocation = LatLng(
          event!.latitude!,
          event!.longitude!,
        );
      }
    }
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    selectedeventName = eventNameList[selectedIndex];
    selectedImage = eventImageList[selectedIndex];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
            locationProvider.selectedLocation = null;
            locationProvider.eventAddress = null;
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        iconTheme: IconThemeData(color: AppColor.primaryLightColor),
        centerTitle: true,
        title: Text(
          AppLocalizations.of(context)!.edit_event,
          style: AppStyle.bold20primary,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.03,
          vertical: height * 0.01,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: height * 0.24,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: AssetImage(eventImageList[selectedIndex]),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),

                  DefaultTabController(
                    length: eventNameList.length,

                    child: TabBar(
                      isScrollable: true,
                      indicatorColor: AppColor.transparentColor,
                      dividerHeight: 0,
                      labelPadding: EdgeInsets.zero,
                      dragStartBehavior: DragStartBehavior.start,
                      tabAlignment: TabAlignment.start,
                      tabs: eventNameList.map((e) {
                        return EventTabItem(
                          borderColor: AppColor.primaryLightColor,
                          eventName: e,
                          isSelected: selectedIndex == eventNameList.indexOf(e),
                          selectedBgColor: AppColor.primaryLightColor,
                          selectedTextStyle: Theme.of(
                            context,
                          ).textTheme.displaySmall,
                          unSelectedTextStyle: AppStyle.bold16primary,
                        );
                      }).toList(),
                      onTap: (index) {
                        selectedIndex = index;

                        setState(() {});
                      },
                    ),
                  ),
                  Text(
                    AppLocalizations.of(context)!.title,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  SizedBox(height: height * 0.01),
                  CustomTextFormField(
                    controller: titleController,
                    prefixIcon: Icon(Icons.drive_file_rename_outline_sharp),
                    hintText: AppLocalizations.of(context)!.title_hint,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter title';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: height * 0.01),
                  Text(
                    AppLocalizations.of(context)!.description,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  SizedBox(height: height * 0.01),
                  CustomTextFormField(
                    controller: descriptionController,
                    maxLines: 4,
                    hintText: AppLocalizations.of(context)!.description_hint,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter description';
                      }
                      return null;
                    },
                  ),

                  Row(
                    children: [
                      Icon(
                        Icons.date_range_outlined,
                        color: Theme.of(context).secondaryHeaderColor,
                      ),
                      SizedBox(width: width * 0.02),
                      Text(
                        AppLocalizations.of(context)!.date_hint,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      Spacer(),
                      TextButton(
                        onPressed: chooseDate,
                        child: Text(
                          selectedDate == null
                              ? AppLocalizations.of(context)!.choose_date
                              : ' ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                          style: AppStyle.bold16primary,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        color: Theme.of(context).secondaryHeaderColor,
                      ),
                      SizedBox(width: width * 0.02),
                      Text(
                        AppLocalizations.of(context)!.time_hint,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      Spacer(),
                      TextButton(
                        onPressed: chooseTime,
                        child: Text(
                          selectedTime == null
                              ? AppLocalizations.of(context)!.choose_time
                              : FormatedTime,
                          // : ' ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                          style: AppStyle.bold16primary,
                        ),
                      ),
                    ],
                  ),

                  CustomButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.locationPicker);
                    },

                    text:
                        locationProvider.eventAddress ??
                        AppLocalizations.of(context)!.choose_location,
                    hasIcon: true,
                    sufixIconWidget: Icon(
                      Icons.arrow_forward_ios,
                      color: AppColor.primaryLightColor,
                    ),
                    prifxIconWidget: Icon(
                      Icons.gps_fixed,
                      size: 30,
                      color: AppColor.primaryLightColor,
                    ),
                    textStyle: AppStyle.bold20primary,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    backgroundColor: AppColor.transparentColor,
                    borderColorSide: AppColor.primaryLightColor,
                  ),
                  SizedBox(height: height * 0.02),
                  CustomButton(
                    onPressed: updateEvent,
                    text: AppLocalizations.of(context)!.edit_event,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void chooseDate() async {
    var chooseDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );

    selectedDate = chooseDate;
    setState(() {});
  }

  void chooseTime() async {
    var chooseTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    selectedTime = chooseTime;
    FormatedTime = selectedTime!.format(context);
    setState(() {});
  }

  void updateEvent() {
    if (_formKey.currentState?.validate() == true) {
      // Fallback to existing coordinates if user did not change location
      final currentLocation =
          locationProvider.selectedLocation ??
          (event!.latitude != null && event!.longitude != null
              ? LatLng(event!.latitude!, event!.longitude!)
              : null);

      Event updatedEvent = Event(
        id: event!.id,
        title: titleController.text,
        image: selectedImage,
        dateTime: selectedDate!,
        description: descriptionController.text,
        eventName: selectedeventName,
        time: FormatedTime,
        address: locationProvider.eventAddress,
        isFavorite: event!.isFavorite,
        longitude: currentLocation?.longitude,
        latitude: currentLocation?.latitude,
      );
      var user = Provider.of<UserProvider>(context, listen: false);
      eventListProvider.updateEvent(updatedEvent, user.currentUser!.id);

      // Return the updated event so the details screen can refresh its UI
      Navigator.pop(context, updatedEvent);
      // Navigator.popUntil(context, ModalRoute.withName(AppRoutes.homeRouteName));
    }
  }
}
