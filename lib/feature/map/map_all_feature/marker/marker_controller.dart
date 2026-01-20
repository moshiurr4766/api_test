import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MarkerController extends GetxController {
  GoogleMapController? mapController;

  final RxSet<Marker> markers = <Marker>{}.obs;
  final RxSet<Polyline> polylines = <Polyline>{}.obs;
  final RxSet<Polygon> polygons = <Polygon>{}.obs;
  final RxSet<Circle> circles = <Circle>{}.obs;

  final Rx<MapType> mapType = MapType.normal.obs;
  final RxBool trafficEnabled = false.obs;
  final RxBool buildingsEnabled = true.obs;

  final RxBool polylineEnabled = true.obs;
  final RxBool polygonEnabled = false.obs;
  final RxBool circleEnabled = false.obs;

  final Rxn<LatLng> currentLocation = Rxn<LatLng>();
  final RxBool locationPermissionGranted = false.obs;
  final RxBool isGettingLocation = false.obs;

  final Rxn<LatLng> lastTapped = Rxn<LatLng>();

  final RxList<MarkerId> markerOrder = <MarkerId>[].obs;
  final Map<MarkerId, LatLng> _markerPositions = {};

  BitmapDescriptor? _customIcon;
  StreamSubscription<Position>? _positionStreamSubscription;
  int _markerCounter = 0;

  @override
  void onInit() {
    super.onInit();
    //_loadCustomMarker();
    _initLocation();
  }

  @override
  void onClose() {
    _positionStreamSubscription?.cancel();
    super.onClose();
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    final current = currentLocation.value;
    if (current != null) {
      controller.animateCamera(CameraUpdate.newLatLngZoom(current, 16));
    }
  }

  // Future<void> _loadCustomMarker() async {
  //   try {
  //     _customIcon = await BitmapDescriptor.fromAssetImage(
  //       const ImageConfiguration(size: Size(48, 48)),
  //       'assets/icons/seed_logo.png',
  //     );
  //   } catch (_) {
  //     _customIcon = null;
  //   }
  //   markers.refresh();
  // }

  Future<void> _initLocation() async {
    await refreshCurrentLocation(moveCamera: false);

    if (!locationPermissionGranted.value) return;

    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    );

    _positionStreamSubscription = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen((position) {
      currentLocation.value = LatLng(position.latitude, position.longitude);
    });
  }

  Future<void> refreshCurrentLocation({required bool moveCamera}) async {
    isGettingLocation.value = true;
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        locationPermissionGranted.value = false;
        Get.snackbar('Location', 'Enable location services to use My Location.');
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        locationPermissionGranted.value = false;
        Get.snackbar('Location', 'Location permission not granted.');
        return;
      }

      locationPermissionGranted.value = true;

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      final latLng = LatLng(position.latitude, position.longitude);
      currentLocation.value = latLng;

      if (moveCamera && mapController != null) {
        await mapController!.animateCamera(
          CameraUpdate.newLatLngZoom(latLng, 16),
        );
      }
    } finally {
      isGettingLocation.value = false;
    }
  }

  Future<void> moveToCurrentLocation() async {
    await refreshCurrentLocation(moveCamera: true);
  }

  void onMapTap(LatLng position) {
    lastTapped.value = position;
    addMarker(position);
  }

  void onMapLongPress(LatLng position) {
    lastTapped.value = position;
    addMarker(position);
  }

  void addMarker(LatLng position) {
    final markerId = MarkerId('m${_markerCounter++}');
    _markerPositions[markerId] = position;
    markerOrder.add(markerId);

    markers.add(
      Marker(
        markerId: markerId,
        position: position,
        draggable: true,
        icon: _customIcon ?? BitmapDescriptor.defaultMarker,
        infoWindow: InfoWindow(
          title: 'Marker ${markerOrder.length}',
          snippet: 'Lat: ${position.latitude}, Lng: ${position.longitude}',
        ),
        onTap: () => removeMarker(markerId),
        onDragEnd: (newPosition) => updateMarker(markerId, newPosition),
      ),
    );

    markers.refresh();
    _rebuildOverlays();
  }

  void updateMarker(MarkerId markerId, LatLng newPosition) {
    _markerPositions[markerId] = newPosition;

    markers.removeWhere((m) => m.markerId == markerId);
    markers.add(
      Marker(
        markerId: markerId,
        position: newPosition,
        draggable: true,
        icon: _customIcon ?? BitmapDescriptor.defaultMarker,
        infoWindow: InfoWindow(
          title: 'Updated',
          snippet: 'Lat: ${newPosition.latitude}, Lng: ${newPosition.longitude}',
        ),
        onTap: () => removeMarker(markerId),
        onDragEnd: (p) => updateMarker(markerId, p),
      ),
    );

    markers.refresh();
    _rebuildOverlays();
  }

  void removeMarker(MarkerId markerId) {
    markers.removeWhere((m) => m.markerId == markerId);
    _markerPositions.remove(markerId);
    markerOrder.remove(markerId);

    markers.refresh();
    _rebuildOverlays();
  }

  void clearAll() {
    markers.clear();
    polylines.clear();
    polygons.clear();
    circles.clear();
    markerOrder.clear();
    _markerPositions.clear();

    markers.refresh();
    polylines.refresh();
    polygons.refresh();
    circles.refresh();
  }

  void toggleMapType() {
    final next = switch (mapType.value) {
      MapType.normal => MapType.satellite,
      MapType.satellite => MapType.terrain,
      MapType.terrain => MapType.hybrid,
      MapType.hybrid => MapType.normal,
      _ => MapType.normal,
    };
    mapType.value = next;
  }

  void toggleTraffic() {
    trafficEnabled.value = !trafficEnabled.value;
  }

  void toggleBuildings() {
    buildingsEnabled.value = !buildingsEnabled.value;
  }

  void togglePolyline() {
    polylineEnabled.value = !polylineEnabled.value;
    _rebuildOverlays();
  }

  void togglePolygon() {
    polygonEnabled.value = !polygonEnabled.value;
    _rebuildOverlays();
  }

  void toggleCircle() {
    circleEnabled.value = !circleEnabled.value;
    _rebuildOverlays();
  }

  List<LatLng> _orderedPositions() {
    return markerOrder
        .map((id) => _markerPositions[id])
        .whereType<LatLng>()
        .toList(growable: false);
  }

  void _rebuildOverlays() {
    final points = _orderedPositions();

    if (polylineEnabled.value && points.length >= 2) {
      polylines.value = {
        Polyline(
          polylineId: const PolylineId('demo_polyline'),
          points: points,
          color: Colors.blue,
          width: 6,
        ),
      };
    } else {
      polylines.clear();
    }

    if (polygonEnabled.value && points.length >= 3) {
      polygons.value = {
        Polygon(
          polygonId: const PolygonId('demo_polygon'),
          points: points,
          strokeColor: Colors.deepPurple,
          strokeWidth: 3,
          fillColor: Colors.deepPurple.withOpacity(0.18),
        ),
      };
    } else {
      polygons.clear();
    }

    if (circleEnabled.value) {
      final center = points.isNotEmpty ? points.last : currentLocation.value;
      if (center != null) {
        circles.value = {
          Circle(
            circleId: const CircleId('demo_circle'),
            center: center,
            radius: 200,
            strokeWidth: 2,
            strokeColor: Colors.red,
            fillColor: Colors.red.withOpacity(0.12),
          ),
        };
      } else {
        circles.clear();
      }
    } else {
      circles.clear();
    }

    polylines.refresh();
    polygons.refresh();
    circles.refresh();
  }
}
