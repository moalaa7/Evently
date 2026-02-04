import 'dart:async';

import 'package:evently/Utilis/app_assets.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/eventlist_provider.dart';
import 'package:evently/provider/location_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import 'map_item.dart';

class MapTab extends StatefulWidget {
  const MapTab({super.key});

  @override
  State<MapTab> createState() => _MapTabState();
}

class _MapTabState extends State<MapTab> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LocationProvider>().checkPermission();
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var eventListProvider = Provider.of<EventlistProvider>(context);
    var locationProvider = Provider.of<LocationProvider>(context);

    // Build markers for user + all events that have coordinates
    final Set<Circle> circles = {
      if (locationProvider.userLocation != null)
        Circle(
          circleId: const CircleId('userLocation'),
          center: locationProvider.userLocation!,
        ),
      for (final event in eventListProvider.eventList)
        if (event.latitude != null && event.longitude != null)
          Circle(
            circleId: CircleId(event.id),
            center: LatLng(event.latitude!, event.longitude!),
            fillColor: Colors.black,
            strokeColor: Colors.black.withValues(alpha: 0.5),
            radius: 5,
            strokeWidth: 15,
          ),
    };
    return eventListProvider.eventList.isEmpty
        ? Center(child: Text(AppLocalizations.of(context)!.no_events_found))
        : Stack(
            children: [
              GoogleMap(
                myLocationEnabled: true,
                myLocationButtonEnabled: false,

                onMapCreated: (controller) {
                  if (!_controller.isCompleted) {
                    _controller.complete(controller);
                  }
                  final target =
                      locationProvider.userLocation ??
                      const LatLng(26.728922949999145, 29.64474107942567);
                  controller.animateCamera(CameraUpdate.newLatLng(target));
                },
                circles: circles,
                zoomControlsEnabled: false,
                initialCameraPosition: const CameraPosition(
                  target: LatLng(26.728922949999145, 29.64474107942567),
                  zoom: 18,
                ),
              ),

              Positioned(
                top: height * 0.05,
                right: width * 0.05,
                child: InkWell(
                  onTap: () async {
                    await context.read<LocationProvider>().getUserLocation();

                    final provider = context.read<LocationProvider>();
                    if (provider.userLocation == null) return;

                    final controller = await _controller.future;
                    controller.animateCamera(
                      CameraUpdate.newLatLngZoom(provider.userLocation!, 18),
                    );
                  },

                  child: Image.asset(AppAsset.mapIcon),
                ),
              ),
              Positioned(
                bottom: height * 0.04,

                child: SizedBox(
                  height: height * 0.12,
                  width: width,
                  child: ListView.separated(
                    separatorBuilder: (context, index) =>
                        SizedBox(width: width * 0.02),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => InkWell(
                      onTap: () async {
                        final event = eventListProvider.eventList[index];
                        if (event.latitude == null || event.longitude == null) {
                          return;
                        }
                        final controller = await _controller.future;
                        controller.animateCamera(
                          CameraUpdate.newLatLngZoom(
                            LatLng(event.latitude!, event.longitude!),
                            18,
                          ),
                        );
                      },
                      child: MapItem(event: eventListProvider.eventList[index]),
                    ),
                    itemCount: eventListProvider.eventList.length,
                  ),
                ),
              ),
            ],
          );
  }
}
