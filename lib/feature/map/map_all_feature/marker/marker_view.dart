import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'marker_controller.dart';

class MarkerView extends StatelessWidget {
  MarkerView({super.key});

  final MarkerController controller = Get.put(MarkerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("GetX Marker – All Concepts"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: controller.clearMarkers,
          )
        ],
      ),
      body: Obx(
        () => GoogleMap(
          initialCameraPosition: const CameraPosition(
            target: LatLng(23.8103, 90.4125), // Dhaka
            zoom: 14,
          ),
          markers: controller.markers,
          onMapCreated: (map) {
            controller.mapController = map;
          },
          onTap: controller.addMarker,
          onLongPress: controller.addMarkerOnLongPress,
        ),
      ),
    );
  }
}
