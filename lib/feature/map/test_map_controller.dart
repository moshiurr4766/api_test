// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'package:share_plus/share_plus.dart';

// class MapController extends GetxController {
//   GoogleMapController? mapController;

//   // User location
//   var currentPosition = Rx<LatLng?>(null);

//   // Destination location
//   var destinationPosition = Rx<LatLng?>(null);

//   // Distance and duration
//   var distance = 0.0.obs;
//   var duration = ''.obs;

//   // Travel mode
//   var travelMode = 'driving'.obs;

//   // Markers
//   var markers = <Marker>{}.obs;

//   // Polyline for route
//   var routePolyline = <Polyline>{}.obs;

//   // Directions API
//   final String googleAPIKey = 'YOUR_GOOGLE_MAPS_API_KEY';

//   StreamSubscription<Position>? positionStream;

//   @override
//   void onInit() {
//     super.onInit();
//     _initLocation();
//   }

//   @override
//   void onClose() {
//     positionStream?.cancel();
//     super.onClose();
//   }

//   Future<void> _initLocation() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       Get.snackbar('Error', 'Enable location services',
//           snackPosition: SnackPosition.BOTTOM);
//       return;
//     }

//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied ||
//         permission == LocationPermission.deniedForever) {
//       permission = await Geolocator.requestPermission();
//     }

//     if (permission == LocationPermission.denied ||
//         permission == LocationPermission.deniedForever) {
//       Get.snackbar('Error', 'Location permission denied',
//           snackPosition: SnackPosition.BOTTOM);
//       return;
//     }

//     // Get initial position
//     Position pos = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.bestForNavigation);
//     currentPosition.value = LatLng(pos.latitude, pos.longitude);
//     _updateMarkers();

//     // Move camera
//     mapController?.animateCamera(CameraUpdate.newCameraPosition(
//         CameraPosition(target: currentPosition.value!, zoom: 17)));

//     // Listen to user location changes
//     positionStream = Geolocator.getPositionStream(
//             locationSettings: const LocationSettings(
//       accuracy: LocationAccuracy.bestForNavigation,
//       distanceFilter: 5,
//     )).listen((Position pos) {
//       currentPosition.value = LatLng(pos.latitude, pos.longitude);
//       _updateMarkers();
//       _updateDistanceDuration();

//       // Auto update route polyline
//       if (destinationPosition.value != null) getDirections();
//     });
//   }

//   void onMapCreated(GoogleMapController controller) {
//     mapController = controller;

//     // Move camera to current location
//     if (currentPosition.value != null) {
//       mapController!.animateCamera(CameraUpdate.newCameraPosition(
//           CameraPosition(target: currentPosition.value!, zoom: 17)));
//     }
//   }

//   void selectDestination(LatLng pos) {
//     destinationPosition.value = pos;
//     _updateMarkers();
//     getDirections();
//   }

//   void _updateMarkers() {
//     final markerSet = <Marker>{};

//     if (currentPosition.value != null) {
//       markerSet.add(Marker(
//         markerId: const MarkerId('current'),
//         position: currentPosition.value!,
//         icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
//         infoWindow: const InfoWindow(title: 'You are here'),
//       ));
//     }

//     if (destinationPosition.value != null) {
//       markerSet.add(Marker(
//         markerId: const MarkerId('destination'),
//         position: destinationPosition.value!,
//         icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//         infoWindow: const InfoWindow(title: 'Destination'),
//       ));
//     }

//     markers.value = markerSet;
//   }

//   /// Directions & polyline
//   Future<void> getDirections() async {
//     if (currentPosition.value == null || destinationPosition.value == null) return;

//     final origin =
//         '${currentPosition.value!.latitude},${currentPosition.value!.longitude}';
//     final destination =
//         '${destinationPosition.value!.latitude},${destinationPosition.value!.longitude}';

//     final url =
//         'https://maps.googleapis.com/maps/api/directions/json?origin=$origin&destination=$destination&mode=${travelMode.value}&key=$googleAPIKey';

//     final response = await http.get(Uri.parse(url));

//     if (response.statusCode == 200) {
//       final data = json.decode(response.body);

//       if ((data['routes'] as List).isNotEmpty) {
//         final route = data['routes'][0];
//         final leg = route['legs'][0];

//         distance.value = leg['distance']['value'] * 1.0;
//         duration.value = leg['duration']['text'];

//         final points = decodePolyline(route['overview_polyline']['points']);
//         _drawPolyline(points);
//       }
//     }
//   }

//   void _drawPolyline(List<LatLng> points) {
//     final polyline = Polyline(
//         polylineId: const PolylineId('route'),
//         points: points,
//         width: 5,
//         color: Colors.blue);
//     routePolyline.value = {polyline};
//   }

//   void _updateDistanceDuration() {
//     if (currentPosition.value != null && destinationPosition.value != null) {
//       distance.value = Geolocator.distanceBetween(
//         currentPosition.value!.latitude,
//         currentPosition.value!.longitude,
//         destinationPosition.value!.latitude,
//         destinationPosition.value!.longitude,
//       );

//       double speed = travelMode.value == 'walking'
//           ? 5
//           : travelMode.value == 'bicycling'
//               ? 15
//               : 50; // km/h

//       final timeHours = (distance.value / 1000) / speed;
//       final minutes = (timeHours * 60).round();
//       duration.value = '$minutes min';
//     }
//   }

//   void startNavigation() {
//     Get.snackbar('Navigation', 'Navigation started',
//         snackPosition: SnackPosition.BOTTOM);

//     // Future: simulate marker along polyline or real route guidance
//   }

//   void shareDestination() {
//     if (destinationPosition.value != null) {
//       final lat = destinationPosition.value!.latitude;
//       final lng = destinationPosition.value!.longitude;
//       Share.share('Destination: https://www.google.com/maps?q=$lat,$lng');
//     }
//   }

//   List<LatLng> decodePolyline(String encoded) {
//     List<LatLng> points = [];
//     int index = 0, len = encoded.length;
//     int lat = 0, lng = 0;

//     while (index < len) {
//       int b, shift = 0, result = 0;
//       do {
//         b = encoded.codeUnitAt(index++) - 63;
//         result |= (b & 0x1F) << shift;
//         shift += 5;
//       } while (b >= 0x20);
//       int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
//       lat += dlat;

//       shift = 0;
//       result = 0;
//       do {
//         b = encoded.codeUnitAt(index++) - 63;
//         result |= (b & 0x1F) << shift;
//         shift += 5;
//       } while (b >= 0x20);
//       int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
//       lng += dlng;

//       points.add(LatLng(lat / 1E5, lng / 1E5));
//     }
//     return points;
//   }
// }

import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';

class MapController extends GetxController {
  GoogleMapController? mapController;

  // User location
  var currentPosition = Rx<LatLng?>(null);

  // Destination
  var destinationPosition = Rx<LatLng?>(null);

  // Distance and duration
  var distance = 0.0.obs;
  var duration = ''.obs;

  // Travel mode
  var travelMode = 'driving'.obs;

  // Markers
  var markers = <Marker>{}.obs;

  // Polyline for route
  var routePolyline = <Polyline>{}.obs;

  // Step-by-step directions
  var directionsSteps = <String>[].obs;

  // Loading indicator for directions
  var isLoadingDirections = false.obs;

  final String googleAPIKey = 'YOUR_GOOGLE_MAPS_API_KEY';

  StreamSubscription<Position>? positionStream;

  // Search results
  var searchResults = <Map<String, dynamic>>[].obs;
  Timer? _debounce;

  @override
  void onInit() {
    super.onInit();
    _initLocation();
  }

  @override
  void onClose() {
    positionStream?.cancel();
    super.onClose();
  }

  // ---------------- Search ----------------
  void onSearchTextChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      searchLocation(query);
    });
  }

  Future<void> searchLocation(String query) async {
    if (query.isEmpty) {
      searchResults.clear();
      return;
    }

    final url =
        'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$query&key=$googleAPIKey&components=country:bd';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        searchResults.clear();
        if ((data['predictions'] as List).isNotEmpty) {
          searchResults.addAll(data['predictions']);
        }
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to search location',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<LatLng?> getLatLngFromPlaceId(String placeId) async {
    final url =
        'https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=$googleAPIKey';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final location = data['result']['geometry']['location'];
        return LatLng(location['lat'], location['lng']);
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to get location',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
    return null;
  }




  // ---------------- Location ----------------
  Future<void> _initLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Get.snackbar('Error', 'Enable location services',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      Get.snackbar('Error', 'Location permission denied',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    // Get initial position
    Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.bestForNavigation);
    currentPosition.value = LatLng(pos.latitude, pos.longitude);
    _updateMarkers();

    mapController?.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(target: currentPosition.value!, zoom: 17)));

    // Listen to location updates
    positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 5,
      ),
    ).listen((Position pos) {
      currentPosition.value = LatLng(pos.latitude, pos.longitude);
      _updateMarkers();
      _updateDistanceDuration();
      if (destinationPosition.value != null) getDirections();
    });
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    if (currentPosition.value != null) {
      mapController!.animateCamera(
          CameraUpdate.newCameraPosition(CameraPosition(
              target: currentPosition.value!, zoom: 17)));
    }
  }

  void selectDestination(LatLng pos) {
    destinationPosition.value = pos;
    _updateMarkers();
    getDirections();

    mapController?.animateCamera(
        CameraUpdate.newCameraPosition(CameraPosition(target: pos, zoom: 16)));
  }

  void _updateMarkers() {
    final markerSet = <Marker>{};

    if (currentPosition.value != null) {
      markerSet.add(Marker(
          markerId: const MarkerId('current'),
          position: currentPosition.value!,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          infoWindow: const InfoWindow(title: 'You are here')));
    }

    if (destinationPosition.value != null) {
      markerSet.add(Marker(
          markerId: const MarkerId('destination'),
          position: destinationPosition.value!,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: const InfoWindow(title: 'Destination')));
    }

    markers.value= markerSet;
  }

  // ---------------- Directions ----------------
  Future<void> getDirections() async {
    if (currentPosition.value == null || destinationPosition.value == null)
      return;

    final origin =
        '${currentPosition.value!.latitude},${currentPosition.value!.longitude}';
    final destination =
        '${destinationPosition.value!.latitude},${destinationPosition.value!.longitude}';

    final url =
        'https://maps.googleapis.com/maps/api/directions/json?origin=$origin&destination=$destination&mode=${travelMode.value}&key=$googleAPIKey';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if ((data['routes'] as List).isNotEmpty) {
          final route = data['routes'][0];
          final leg = route['legs'][0];

          distance.value = leg['distance']['value'] * 1.0;
          duration.value = leg['duration']['text'];

          // Step-by-step instructions
          final steps = (leg['steps'] as List);
          directionsSteps.clear();
          for (var step in steps) {
            directionsSteps.add(_removeHtmlTags(step['html_instructions']));
          }

          final points = decodePolyline(route['overview_polyline']['points']);
          _drawPolyline(points);
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch directions',
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  void _drawPolyline(List<LatLng> points) {
    final polyline = Polyline(
      polylineId: const PolylineId('route'),
      points: points,
      width: 6,
      color: Colors.blue,
    );
    routePolyline.value = {polyline};
  }

  void _updateDistanceDuration() {
    if (currentPosition.value != null && destinationPosition.value != null) {
      distance.value = Geolocator.distanceBetween(
          currentPosition.value!.latitude,
          currentPosition.value!.longitude,
          destinationPosition.value!.latitude,
          destinationPosition.value!.longitude);

      double speed = travelMode.value == 'walking'
          ? 5
          : travelMode.value == 'bicycling'
              ? 15
              : 50;

      final timeHours = (distance.value / 1000) / speed;
      final minutes = (timeHours * 60).round();
      duration.value = '$minutes min';
    }
  }

  void startNavigation() async {
    if (destinationPosition.value == null) {
      Get.snackbar('Error', 'Select destination first',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isLoadingDirections.value = true;
    await getDirections();
    isLoadingDirections.value = false;

    if (directionsSteps.isEmpty) {
      Get.snackbar('Error', 'No directions available',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    Get.bottomSheet(
      Obx(() => isLoadingDirections.value
          ? const Center(child: CircularProgressIndicator())
          : Container(
              padding: const EdgeInsets.all(16),
              height: 300,
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(20))),
              child: ListView.builder(
                itemCount: directionsSteps.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(directionsSteps[index]),
                  );
                },
              ),
            )),
    );
  }

  void shareDestination() {
    if (destinationPosition.value != null) {
      final lat = destinationPosition.value!.latitude;
      final lng = destinationPosition.value!.longitude;
      Share.share('Destination: https://www.google.com/maps?q=$lat,$lng');
    }
  }

  List<LatLng> decodePolyline(String encoded) {
    List<LatLng> points = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      points.add(LatLng(lat / 1E5, lng / 1E5));
    }
    return points;
  }

  String _removeHtmlTags(String htmlText) {
    return htmlText.replaceAll(RegExp(r'<[^>]*>'), '');
  }
}
