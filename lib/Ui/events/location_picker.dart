import 'dart:async';

import 'package:evently/Ui/widgets/custom_button.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/location_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

//
// class LocationPicker extends StatefulWidget {
//   const LocationPicker({super.key});
//
//   @override
//   State<LocationPicker> createState() => _LocationPickerState();
// }
//
// class _LocationPickerState extends State<LocationPicker> {
//   final Completer<GoogleMapController> _controller = Completer<GoogleMapController>();
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<LocationProvider>().checkPermissionRequest();
//     });
//   }
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     LocationProvider locationProvider=Provider.of<LocationProvider>(context);
//     var height=MediaQuery.of(context).size.height;
//     var width=MediaQuery.of(context).size.width;
//
//     return Scaffold(
//
//       body: SafeArea(
//
//         child: Stack(
//           alignment: AlignmentGeometry.bottomCenter,
//           children: [
//
//             GoogleMap(
//             zoomControlsEnabled: false,
//             myLocationEnabled: true,
//             myLocationButtonEnabled: false,
//             initialCameraPosition: CameraPosition(
//               target: locationProvider.userLocation ?? LatLng(26.728922949999145, 29.64474107942567),
//               zoom: 14,
//             ),
//             onTap: (latlang) {
//               locationProvider.updateLocation(latlang);
//
//             },
//               onMapCreated: (controller) {
//                 if (!_controller.isCompleted) {
//                   _controller.complete(controller);
//                 }
//                  controller.animateCamera(
//                   CameraUpdate.newCameraPosition(
//                     CameraPosition(
//                       target:locationProvider.userLocation ?? const LatLng(26.728922949999145, 29.64474107942567),
//                       zoom: 14,
//                     ),
//                   ),
//                 );
//               },
//
//               markers: locationProvider.selectedLocation != null
//                   ? {
//                 Marker(
//                   markerId: const MarkerId('event-location'),
//                   position: locationProvider.selectedLocation!,
//                 ),
//               }
//                   : {},
//
//           ),
//           CustomButton(
//               onPressed: (){
//                 Navigator.pop(context);
//               },
//               borderRadius: 0,
//               size: Size(width, height*0.07),
//               text:AppLocalizations.of(context)!.tap_on_location_to_select)
//           ],
//
//         ),
//       ),
//     );
//   }
// }
class LocationPicker extends StatefulWidget {
  const LocationPicker({super.key});

  @override
  State<LocationPicker> createState() => _LocationPickerState();
}

class _LocationPickerState extends State<LocationPicker> {
  final Completer<GoogleMapController> _controller = Completer();

  static const LatLng _fallbackLocation = LatLng(
    26.728922949999145,
    29.64474107942567,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LocationProvider>().checkPermission();
    });
  }

  @override
  Widget build(BuildContext context) {
    final locationProvider = context.watch<LocationProvider>();
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            GoogleMap(
              zoomControlsEnabled: false,
              myLocationEnabled: true,
              myLocationButtonEnabled: false,

              initialCameraPosition: const CameraPosition(
                target: _fallbackLocation,
                zoom: 14,
              ),

              onMapCreated: (controller) {
                if (!_controller.isCompleted) {
                  _controller.complete(controller);
                }

                if (locationProvider.userLocation != null) {
                  controller.animateCamera(
                    CameraUpdate.newLatLng(locationProvider.userLocation!),
                  );
                }
              },

              onTap: (latLng) {
                locationProvider.updateLocation(latLng);
              },

              markers: locationProvider.selectedLocation == null
                  ? {}
                  : {
                      Marker(
                        markerId: const MarkerId('event-location'),
                        position: locationProvider.selectedLocation!,
                      ),
                    },
            ),

            /// ✅ confirm button
            CustomButton(
              onPressed: locationProvider.selectedLocation == null
                  ? () {}
                  : () => Navigator.pop(context),
              borderRadius: 0,
              size: Size(width, height * 0.07),
              text: AppLocalizations.of(context)!.tap_on_location_to_select,
            ),
          ],
        ),
      ),
    );
  }
}
