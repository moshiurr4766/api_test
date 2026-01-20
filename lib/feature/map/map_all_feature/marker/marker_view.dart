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
        title: const Text('GetX Google Map Demo'),
        actions: [
          IconButton(
            icon: const Icon(Icons.layers_outlined),
            onPressed: controller.toggleMapType,
            tooltip: 'Change map type',
          ),
          Obx(
            () => IconButton(
              icon: Icon(
                controller.trafficEnabled.value
                    ? Icons.traffic
                    : Icons.traffic_outlined,
              ),
              onPressed: controller.toggleTraffic,
              tooltip: 'Traffic',
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: controller.clearAll,
            tooltip: 'Clear all',
          ),
        ],
      ),
      body: Stack(
        children: [
          Obx(
            () => GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: LatLng(23.8103, 90.4125), // Dhaka
                zoom: 12,
              ),
              onMapCreated: controller.onMapCreated,
              mapType: controller.mapType.value,
              trafficEnabled: controller.trafficEnabled.value,
              buildingsEnabled: controller.buildingsEnabled.value,
              myLocationEnabled: controller.locationPermissionGranted.value,
              myLocationButtonEnabled: false,
              markers: controller.markers.value,
              polylines: controller.polylines.value,
              polygons: controller.polygons.value,
              circles: controller.circles.value,
              onTap: controller.onMapTap,
              onLongPress: controller.onMapLongPress,
            ),
          ),
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: Obx(
              () {
                final current = controller.currentLocation.value;
                final last = controller.lastTapped.value;
                return Card(
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: DefaultTextStyle(
                      style: Theme.of(context).textTheme.bodyMedium ??
                          const TextStyle(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Markers: ${controller.markers.length}'),
                          if (current != null)
                            Text(
                              'My location: ${current.latitude.toStringAsFixed(5)}, ${current.longitude.toStringAsFixed(5)}',
                            ),
                          if (last != null)
                            Text(
                              'Last tap: ${last.latitude.toStringAsFixed(5)}, ${last.longitude.toStringAsFixed(5)}',
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned(
            right: 16,
            bottom: 110,
            child: Obx(
              () => FloatingActionButton(
                heroTag: 'my_location_fab',
                onPressed: controller.isGettingLocation.value
                    ? null
                    : controller.moveToCurrentLocation,
                child: controller.isGettingLocation.value
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.my_location),
              ),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Card(
              elevation: 10,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Obx(
                    () => Row(
                      children: [
                        FilterChip(
                          label: const Text('Polyline'),
                          selected: controller.polylineEnabled.value,
                          onSelected: (_) => controller.togglePolyline(),
                        ),
                        const SizedBox(width: 10),
                        FilterChip(
                          label: const Text('Polygon'),
                          selected: controller.polygonEnabled.value,
                          onSelected: (_) => controller.togglePolygon(),
                        ),
                        const SizedBox(width: 10),
                        FilterChip(
                          label: const Text('Circle'),
                          selected: controller.circleEnabled.value,
                          onSelected: (_) => controller.toggleCircle(),
                        ),
                        const SizedBox(width: 10),
                        FilterChip(
                          label: const Text('Buildings'),
                          selected: controller.buildingsEnabled.value,
                          onSelected: (_) => controller.toggleBuildings(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
