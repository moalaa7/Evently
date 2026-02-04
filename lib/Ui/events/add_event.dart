import 'package:evently/Ui/tabs/home%20tab/event_tab_item.dart';
import 'package:evently/Ui/widgets/custom_button.dart';
import 'package:evently/Ui/widgets/custom_text_formfield.dart';
import 'package:evently/Utilis/app_assets.dart';
import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_routes.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:evently/Utilis/firebaseutilis.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/models/event.dart';
import 'package:evently/provider/eventlist_provider.dart';
import 'package:evently/provider/location_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class AddEvent extends StatefulWidget {
  const AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  int selectedIndex = EventlistProvider().selectedIndex;
  bool isSelect = false;
  final _formKey = GlobalKey<FormState>();
  late EventlistProvider eventListProvider;
  late LocationProvider locationProvider;
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String formatedTime = '';
  String selectedImage = '';
  String selectedEventName = '';

  //
  @override
  Widget build(BuildContext context) {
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
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    eventListProvider = Provider.of<EventlistProvider>(context);
    locationProvider = Provider.of<LocationProvider>(context);

    selectedEventName = eventNameList[selectedIndex];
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
          AppLocalizations.of(context)!.create_event,
          style: AppStyle.bold20primary,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.03),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(vertical: height * 0.02),
                    height: height * 0.25,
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
                  SizedBox(height: height * 0.02),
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
                        return 'Please enter title';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: height * 0.02),

                  Row(
                    children: [
                      Icon(Icons.date_range_outlined,color: Theme.of(context).secondaryHeaderColor),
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
                      Icon(Icons.access_time, color: Theme.of(context).secondaryHeaderColor,),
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
                              : formatedTime,
                          // : ' ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                          style: AppStyle.bold16primary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.02),
                  CustomButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.locationPicker);
                    },

                    text:
                        locationProvider.eventAddress ??
                        AppLocalizations.of(context)!.choose_location,
                    hasIcon: true,
                    sufixIconWidget: Icon(Icons.arrow_forward_ios,color: AppColor.primaryLightColor,),
                    prifxIconWidget: Icon(Icons.gps_fixed, size: 30, color: AppColor.primaryLightColor,),
                    textStyle: AppStyle.bold20primary,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    backgroundColor: AppColor.transparentColor,
                    borderColorSide: AppColor.primaryLightColor,
                  ),
                  SizedBox(height: height * 0.02),
                  CustomButton(
                    onPressed: addEvent,
                    text: AppLocalizations.of(context)!.add_event,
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
    formatedTime = selectedTime!.format(context);
    setState(() {});
  }

  void addEvent() {
    if (_formKey.currentState!.validate()) {
      Event event = Event(
        title: titleController.text,
        image: selectedImage,
        dateTime: selectedDate!,
        description: descriptionController.text,
        eventName: selectedEventName,
        time: formatedTime,
        address: locationProvider.eventAddress,
        latitude: locationProvider.selectedLocation!.latitude,
        longitude: locationProvider.selectedLocation!.longitude,
      );
      var userProvider = Provider.of<UserProvider>(context, listen: false);

      FireBaseUtilis.addEvent(event, userProvider.currentUser!.id).then((
        value,
      ) {
        Fluttertoast.showToast(
          msg: AppLocalizations.of(context)!.event_created,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: AppColor.primaryLightColor,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        eventListProvider.getAllEvent(userProvider.currentUser!.id);
        Navigator.pop(context);
        locationProvider.selectedLocation = null;
        locationProvider.eventAddress = null;
        // titleController.clear();
        // descriptionController.clear();
      });

      // .timeout(
      //     Duration(seconds: 5),
      //
      // onTimeout: () {
      //   Fluttertoast.showToast(
      //       msg: AppLocalizations.of(context)!.event_created,
      //       toastLength: Toast.LENGTH_SHORT,
      //       gravity: ToastGravity.BOTTOM,
      //       timeInSecForIosWeb: 1,
      //       backgroundColor: AppColor.primaryLightColor,
      //       textColor: Colors.white,
      //       fontSize: 16.0);
      //   eventListProvider.getAllEvent(userProvider.currentUser!.id);
      //   Navigator.pop(context);
      // },);
    }
  }
}
