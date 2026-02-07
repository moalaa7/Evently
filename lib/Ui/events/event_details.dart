import 'dart:async';

import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_routes.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:evently/models/event.dart';
import 'package:evently/provider/eventlist_provider.dart';
import 'package:evently/provider/location_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';

class EventDetails extends StatefulWidget {
  final Event event;

  EventDetails({super.key, required this.event});

  @override
  State<EventDetails> createState() => _EventDetailsState();
}

class _EventDetailsState extends State<EventDetails> {
  late EventlistProvider eventListProvider;
  late Event _event;
  final Completer<GoogleMapController> _controller =
  Completer<GoogleMapController>();
  @override
  void initState() {
    super.initState();
    _event = widget.event;
  }

  @override
  Widget build(BuildContext context) {
    eventListProvider = Provider.of<EventlistProvider>(context);
    var locationProvider = Provider.of<LocationProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColor.primaryLightColor),
          onPressed: () {
            Navigator.pop(context);
            locationProvider.selectedLocation = null;
            locationProvider.eventAddress = null;
          },
        ),
        title: Text(
          AppLocalizations.of(context)!.event_details,
          style: AppStyle.bold20primary,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.edit, color: AppColor.primaryLightColor),
            onPressed: () async {
              // Navigate to edit event screen and wait for updated event
              final result = await Navigator.pushNamed(
                context,
                AppRoutes.editEvent,
                arguments: _event,
              );

              if (result is Event) {
                setState(() {
                  _event = result;
                });
              }
            },
          ),
          IconButton(
            icon: Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              // todo show delete dialog
              _showDeleteDialog(context, eventListProvider);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.03),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: height * 0.25,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: AssetImage(_event.image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Text(
                _event.title,
                style: Theme.of(context).textTheme.headlineLarge,
              ),

              SizedBox(height: height * 0.01),

              // Date and Time
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: height * 0.01,
                  horizontal: width * 0.02,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColor.primaryLightColor),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_month_outlined,
                      color: AppColor.primaryLightColor,
                    ),
                    SizedBox(width: width * 0.03),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateFormat('dd MMMM yyyy').format(_event.dateTime),
                          style: AppStyle.bold16primary,
                        ),
                        Text(
                          _event.time,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.02),
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: height * 0.01,
                  horizontal: width * 0.02,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColor.primaryLightColor),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.my_location_sharp,
                      color: AppColor.primaryLightColor,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _event.address ??
                            'No Address Found', // Placeholder - add location to Event model
                        style: AppStyle.bold16primary,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: AppColor.primaryLightColor,
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.02),
              Container(
                height: height * 0.3,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: _event.address==null?Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.map, size: 50, color: Colors.grey[600]),
                      SizedBox(height: 10),
                      Text('Map View', style: AppStyle.bold16gray),
                    ],
                  ):
                  GoogleMap(
                    myLocationEnabled: false,
                    myLocationButtonEnabled: false,

                    onMapCreated: (controller) {
                      if (!_controller.isCompleted) {
                        _controller.complete(controller);
                      }
                      final target =LatLng(_event.latitude!, _event.longitude!);
                          // locationProvider.userLocation ??
                          //     const LatLng(26.728922949999145, 29.64474107942567);
                      controller.animateCamera(CameraUpdate.newLatLng(target));
                    },
                    circles: {
                      Circle(   circleId: const CircleId('eventLocation'),
                        center: LatLng(_event.latitude!, _event.longitude!),
                        fillColor: Colors.black,
                        strokeColor: AppColor.primaryLightColor.withValues(alpha: 0.5),
                        radius: 5,
                        strokeWidth: 15,
                      )
                    },
                    zoomControlsEnabled: false,
                    initialCameraPosition: const CameraPosition(
                      target:  LatLng(26.728922949999145, 29.64474107942567),
                      zoom: 12,
                    ),
                  )

                  ,
                ),
              ),
              SizedBox(height: height * 0.02),

              // Description
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.description,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    SizedBox(height: height * 0.01),
                    Text(
                      widget.event.description,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, EventlistProvider provider) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.delete_event),
          content: Text(
            AppLocalizations.of(context)!.confirm_delete,
            style: AppStyle.bold14black,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                AppLocalizations.of(context)!.cancel,
                style: AppStyle.bold16primary,
              ),
            ),
            TextButton(
              onPressed: () {
                var userProvider = Provider.of<UserProvider>(
                  context,
                  listen: false,
                );
                provider.deleteEvent(
                  widget.event.id,
                  userProvider.currentUser!.id,
                );
                Navigator.of(context).pop();
                Navigator.of(context).pop(); // Go back to previous screen
              },
              child: Text(
                AppLocalizations.of(context)!.delete_event,
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}
