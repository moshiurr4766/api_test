import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_polyline_points/flutter_polyline_points.dart';

class MapController extends GetxController {
  late GoogleMapController mapController;
  final TextEditingController searchController = TextEditingController();
  
  // Reactive variables
  final Rxn<LatLng> source = Rxn<LatLng>();
  final Rxn<LatLng> destination = Rxn<LatLng>();
  final RxSet<Polyline> polylines = <Polyline>{}.obs;
  final RxList<String> suggestions = <String>[].obs;
  final RxString distance = "".obs;
  final RxString duration = "".obs;

  // Internal storage for place IDs to map suggestions to specific locations
  final Map<String, String> _placeIds = {};
  
  // API Key - In production, this should be secured
  final String apiKey = "AIzaSyBd4GdRQa_1iflQwfQex6BGzZL6MRxShVU"; 

  StreamSubscription<Position>? _positionStreamSubscription;

  @override
  void onInit() {
    super.onInit();
    getCurrentLocation();
    _listenToLocationUpdates();
  }

  @override
  void onClose() {
    searchController.dispose();
    _positionStreamSubscription?.cancel();
    super.onClose();
  }

  /// Get User's Current Location
  Future<void> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Get.snackbar("Error", "Location services are disabled. Please enable them.");
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Get.snackbar("Error", "Location permissions are denied");
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar("Error",
          "Location permissions are permanently denied, we cannot request permissions.");
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    
    _updateSourceAndRoute(position);
  }

  void _listenToLocationUpdates() {
    final LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10, // Update every 10 meters
    );
    
    _positionStreamSubscription = Geolocator.getPositionStream(locationSettings: locationSettings)
        .listen((Position position) {
      _updateSourceAndRoute(position);
    });
  }

  void _updateSourceAndRoute(Position position) {
    source.value = LatLng(position.latitude, position.longitude);
    
    // If we have a destination, update directions
    if (destination.value != null) {
      getDirections();
    } else {
       // Only move camera if we are not navigating yet (optional UX choice)
       // Or mapController might not be ready
       try {
          // mapController.animateCamera(CameraUpdate.newLatLng(source.value!)); 
       } catch (e) {}
    }
  }

  /// Get Suggestions from Google Places Autocomplete API
  Future<void> getSuggestions(String pattern) async {
    if (pattern.isEmpty) {
      suggestions.clear();
      return;
    }

    final String url =
        "https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$pattern&key=$apiKey";

    try {
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        if (data['status'] == 'OK') {
          suggestions.clear();
          _placeIds.clear(); // Clear old place IDs
          
          for (var prediction in data['predictions']) {
            String description = prediction['description'];
            String placeId = prediction['place_id'];
            suggestions.add(description);
            _placeIds[description] = placeId;
          }
        } 
      } else {
        debugPrint("Failed to fetch suggestions");
      }
    } catch (e) {
      debugPrint("Error fetching suggestions: $e");
    }
  }

  /// Select Suggestion and Get Coordinates
  Future<void> selectSuggestion(String suggestion) async {
    searchController.text = suggestion; // Update text field
    String? placeId = _placeIds[suggestion];
    if (placeId == null) return;

    final String url =
        "https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=$apiKey";

    try {
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        if (data['status'] == 'OK') {
          var location = data['result']['geometry']['location'];
          LatLng latLng = LatLng(location['lat'], location['lng']);

          destination.value = latLng;

          // Move camera to destination to show it
          mapController.animateCamera(CameraUpdate.newLatLngZoom(latLng, 14));

          // Draw route
          if (source.value != null) {
            getDirections();
          }
        }
      }
    } catch (e) {
      debugPrint("Error fetching place details: $e");
    }
  }

  void clearSearch() {
    searchController.clear();
    destination.value = null;
    polylines.clear();
    distance.value = "";
    duration.value = "";
    // Optionally zoom back to user
    if (source.value != null) {
      mapController.animateCamera(CameraUpdate.newLatLngZoom(source.value!, 14));
    }
  }

  /// Get Directions between Source and Destination
  Future<void> getDirections() async {
    if (source.value == null || destination.value == null) return;

    // Google Directions API typically requires 'origin' and 'destination' as "lat,lng" strings
    String origin = "${source.value!.latitude},${source.value!.longitude}";
    String dest = "${destination.value!.latitude},${destination.value!.longitude}";

    final String url =
        "https://maps.googleapis.com/maps/api/directions/json?origin=$origin&destination=$dest&key=$apiKey";

    try {
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        var data = json.decode(response.body);

        if (data['status'] == 'OK' && (data['routes'] as List).isNotEmpty) {
           var leg = data['routes'][0]['legs'][0];
           
           distance.value = leg['distance']['text'];
           duration.value = leg['duration']['text'];

           String points = data['routes'][0]['overview_polyline']['points'];
           List<PointLatLng> polylinePoints = PolylinePoints().decodePolyline(points);
           
           List<LatLng> routeCoords = polylinePoints
               .map((point) => LatLng(point.latitude, point.longitude))
               .toList();

           polylines.clear();
           polylines.add(
             Polyline(
               polylineId: const PolylineId("route"),
               points: routeCoords,
               color: Colors.blue,
               width: 5,
             ),
           );
           
           // Zoom to fit bounds
           LatLngBounds bounds = _boundsFromLatLngList(routeCoords);
           mapController.animateCamera(CameraUpdate.newLatLngBounds(bounds, 50));

        } else {
            Get.snackbar("Route", "No route found");
        }
      }
    } catch (e) {
      debugPrint("Error fetching directions: $e");
    }
  }

  LatLngBounds _boundsFromLatLngList(List<LatLng> list) {
    if (list.isEmpty) throw Exception("List is empty");
    double? x0, x1, y0, y1;
    for (LatLng latLng in list) {
      if (x0 == null) {
        x0 = x1 = latLng.latitude;
        y0 = y1 = latLng.longitude;
      } else {
        if (latLng.latitude > x1!) x1 = latLng.latitude;
        if (latLng.latitude < x0) x0 = latLng.latitude;
        if (latLng.longitude > y1!) y1 = latLng.longitude;
        if (latLng.longitude < y0!) y0 = latLng.longitude;
      }
    }
    return LatLngBounds(northeast: LatLng(x1!, y1!), southwest: LatLng(x0!, y0!));
  }
}
