import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MarkerController extends GetxController {
  GoogleMapController? mapController;

  // Reactive marker set
  RxSet<Marker> markers = <Marker>{}.obs;

  BitmapDescriptor? customIcon;

  @override
  void onInit() {
    super.onInit();
    _loadCustomMarker();
  }

  /// Load custom marker icon
  Future<void> _loadCustomMarker() async {
    customIcon = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/marker.png',
    );
  }

  /// Add marker (tap)
  void addMarker(LatLng position) {
    final markerId = MarkerId(position.toString());

    markers.add(
      Marker(
        markerId: markerId,
        position: position,
        draggable: true,
        icon: customIcon ?? BitmapDescriptor.defaultMarker,
        infoWindow: InfoWindow(
          title: "Marker",
          snippet:
              "Lat: ${position.latitude}, Lng: ${position.longitude}",
        ),
        onDragEnd: (newPosition) {
          updateMarker(markerId, newPosition);
        },
        onTap: () {
          removeMarker(markerId);
        },
      ),
    );
  }

  /// Update marker position
  void updateMarker(MarkerId markerId, LatLng newPosition) {
    markers.removeWhere((m) => m.markerId == markerId);

    markers.add(
      Marker(
        markerId: markerId,
        position: newPosition,
        draggable: true,
        icon: customIcon ?? BitmapDescriptor.defaultMarker,
        infoWindow: const InfoWindow(title: "Updated Marker"),
      ),
    );
  }

  /// Remove marker
  void removeMarker(MarkerId markerId) {
    markers.removeWhere((m) => m.markerId == markerId);
  }

  /// Add marker on long press
  void addMarkerOnLongPress(LatLng position) {
    addMarker(position);
  }

  /// Clear all markers
  void clearMarkers() {
    markers.clear();
  }
}
