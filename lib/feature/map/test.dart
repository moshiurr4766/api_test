import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapExample extends StatefulWidget {
  const MapExample({super.key});

  @override
  State<MapExample> createState() => _MapExampleState();
}

class _MapExampleState extends State<MapExample> {
  GoogleMapController? mapController;

  // Example markers
final Set<Marker> markers = {
  Marker(
    markerId: MarkerId('dhaka'),
    position: LatLng(23.8103, 90.4125), // Dhaka
    infoWindow: InfoWindow(title: 'Dhaka City'), // optional
    icon: BitmapDescriptor.defaultMarker, // default red pin
  ),
  Marker(
    markerId: MarkerId('ctg'),
    position: LatLng(22.3569, 91.7832), // Chattogram
    infoWindow: InfoWindow(title: 'Chattogram City'),
    icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue), // blue pin
  ),
};


  // Initial camera position
  final CameraPosition initialPosition = CameraPosition(
    target: LatLng(23.8103, 90.4125), // Dhaka
    zoom: 12,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: GoogleMap(
        key: Key("googleMap"), // optional, helps identify the widget
        initialCameraPosition: initialPosition, // required

        // Map style (JSON string)
        //style: '[]', // leave empty for default

        // Map controller
        onMapCreated: (controller) {
          mapController = controller;
          print("Map created!");
        },

        // Gestures
        gestureRecognizers: {
          Factory<OneSequenceGestureRecognizer>(
            () => EagerGestureRecognizer(),
          ),
        },
        rotateGesturesEnabled: true,
        scrollGesturesEnabled: true,
        zoomGesturesEnabled: true,
        tiltGesturesEnabled: true,

        // Controls
        compassEnabled: true,
        mapToolbarEnabled: true,
        zoomControlsEnabled: true,
        myLocationEnabled: true, // requires permission
        myLocationButtonEnabled: true,

        // Map type & view
        mapType: MapType.normal,
        trafficEnabled: true,
        buildingsEnabled: true,
        indoorViewEnabled: false,
        fortyFiveDegreeImageryEnabled: false,

        // Camera constraints
        minMaxZoomPreference: MinMaxZoomPreference(1, 18),
        cameraTargetBounds: CameraTargetBounds(
          LatLngBounds(
            southwest: LatLng(20.0, 88.0),
            northeast: LatLng(26.0, 92.0),
          ),
        ),

        // Padding
        padding: EdgeInsets.all(10),

        // Markers
        markers: markers,

        // Camera movement callbacks
        onCameraMoveStarted: () => print("Camera moving started"),
        onCameraMove: (position) => print("Camera moving: ${position.target}"),
        onCameraIdle: () => print("Camera stopped"),

        // Tap events
        onTap: (latLng) => print("Tapped at $latLng"),
        onLongPress: (latLng) => print("Long pressed at $latLng"),
      ),
    );
  }
}
