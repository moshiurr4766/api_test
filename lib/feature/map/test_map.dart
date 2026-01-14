// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'test_map_controller.dart';

// class MapUI extends StatelessWidget {
//   MapUI({super.key});

//   final MapController controller = Get.put(MapController());

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;

//     return Scaffold(
//       body: Obx(
//         () => Stack(
//           children: [
//             /// Google Map
//             GoogleMap(
//               onMapCreated: controller.onMapCreated,
//               initialCameraPosition: const CameraPosition(
//                 target: LatLng(23.8103, 90.4125),
//                 zoom: 10,
//               ),
//               myLocationEnabled: true,
//               myLocationButtonEnabled: false,
//               zoomControlsEnabled: false,
//               mapToolbarEnabled: false,
//               markers: controller.markers,
//               polylines: controller.routePolyline,
//               onTap: controller.selectDestination,
//             ),

//             /// Top Panel: Current → Destination
//             if (controller.destinationPosition.value != null)
//               Positioned(
//                 top: 40,
//                 left: 16,
//                 right: 16,
//                 child: Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.95),
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black26,
//                         blurRadius: 6,
//                         offset: const Offset(0, 3),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'From: ${controller.currentPosition.value?.latitude.toStringAsFixed(5) ?? '-'}, ${controller.currentPosition.value?.longitude.toStringAsFixed(5) ?? '-'}',
//                         style: const TextStyle(
//                             fontWeight: FontWeight.bold, fontSize: 14),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         'To: ${controller.destinationPosition.value?.latitude.toStringAsFixed(5) ?? '-'}, ${controller.destinationPosition.value?.longitude.toStringAsFixed(5) ?? '-'}',
//                         style: const TextStyle(
//                             fontWeight: FontWeight.bold, fontSize: 14),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//             /// Bottom Panel
//             if (controller.destinationPosition.value != null)
//               Align(
//                 alignment: Alignment.bottomCenter,
//                 child: Container(
//                   width: width * 0.95,
//                   margin: const EdgeInsets.symmetric(vertical: 16),
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black26,
//                         blurRadius: 8,
//                         offset: const Offset(0, 4),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       /// Distance & Estimated Time
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             'Distance: ${controller.distance.value.toStringAsFixed(2)} m',
//                             style: const TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold),
//                           ),
//                           Text(
//                             'ETA: ${controller.duration.value}',
//                             style: const TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 12),

//                       /// Travel Mode Selector
//                       SingleChildScrollView(
//                         scrollDirection: Axis.horizontal,
//                         child: Row(
//                           children: [
//                             _buildTravelModeButton('Driving', 'driving'),
//                             const SizedBox(width: 8),
//                             _buildTravelModeButton('Walking', 'walking'),
//                             const SizedBox(width: 8),
//                             _buildTravelModeButton('Cycling', 'bicycling'),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(height: 12),

//                       /// Action Buttons
//                       SingleChildScrollView(
//                         scrollDirection: Axis.horizontal,
//                         child: Row(
//                           children: [
//                             _buildActionButton(
//                               icon: Icons.directions,
//                               label: 'Directions',
//                               onTap: controller.getDirections,
//                             ),
//                             const SizedBox(width: 8),
//                             _buildActionButton(
//                               icon: Icons.play_arrow,
//                               label: 'Start',
//                               onTap: controller.startNavigation,
//                             ),
//                             const SizedBox(width: 8),
//                             _buildActionButton(
//                               icon: Icons.share,
//                               label: 'Share',
//                               onTap: controller.shareDestination,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// Travel mode button
//   Widget _buildTravelModeButton(String label, String mode) {
//     return Obx(
//       () => GestureDetector(
//         onTap: () {
//           controller.travelMode.value = mode;
//           if (controller.destinationPosition.value != null) {
//             controller.getDirections();
//           }
//         },
//         child: Container(
//           padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
//           decoration: BoxDecoration(
//             color: controller.travelMode.value == mode
//                 ? Colors.blue
//                 : Colors.grey.shade300,
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: Text(
//             label,
//             style: TextStyle(
//               color: controller.travelMode.value == mode
//                   ? Colors.white
//                   : Colors.black87,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   /// Action button
//   Widget _buildActionButton(
//       {required IconData icon,
//       required String label,
//       required VoidCallback onTap}) {
//     return ElevatedButton.icon(
//       onPressed: onTap,
//       icon: Icon(icon),
//       label: Text(label),
//       style: ElevatedButton.styleFrom(
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       ),
//     );
//   }
// }






import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'test_map_controller.dart';

class MapUI extends StatelessWidget {
  MapUI({super.key});
  final MapController controller = Get.put(MapController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Obx(() => Stack(
            children: [
              GoogleMap(
                onMapCreated: controller.onMapCreated,
                initialCameraPosition:
                    const CameraPosition(target: LatLng(23.8103, 90.4125), zoom: 14),
                
                
                myLocationEnabled: true,
                myLocationButtonEnabled: false,
                zoomControlsEnabled: false,
                mapToolbarEnabled: false,
                markers: controller.markers,
                polylines: controller.routePolyline,
                onTap: controller.selectDestination,
              ),

              // ---------- Search Bar ----------
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      TextField(
                        onChanged: controller.onSearchTextChanged,
                        decoration: InputDecoration(
                          hintText: 'Search location...',
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none),
                        ),
                      ),
                      Obx(() => controller.searchResults.isEmpty
                          ? const SizedBox()
                          : Container(
                              constraints: const BoxConstraints(maxHeight: 250),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: const [
                                    BoxShadow(
                                        color: Colors.black26,
                                        blurRadius: 6,
                                        offset: Offset(0, 3))
                                  ]),
                              child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: controller.searchResults.length,
                                itemBuilder: (context, index) {
                                  final place = controller.searchResults[index];
                                  return ListTile(
                                    title: Text(place['description']),
                                    onTap: () async {
                                      FocusScope.of(context).unfocus();
                                      final latLng = await controller
                                          .getLatLngFromPlaceId(place['place_id']);
                                      if (latLng != null) {
                                        controller.selectDestination(latLng);
                                        controller.searchResults.clear();
                                      }
                                    },
                                  );
                                },
                              ),
                            )),
                    ],
                  ),
                ),
              ),

              // ---------- Bottom Panel ----------
              if (controller.destinationPosition.value != null)
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: width * 0.95,
                    margin: const EdgeInsets.symmetric(vertical: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Distance & ETA
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                                'Distance: ${controller.distance.value.toStringAsFixed(2)} m',
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                            Text('ETA: ${controller.duration.value}',
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Travel Mode
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _buildTravelModeButton('Driving', 'driving'),
                              const SizedBox(width: 8),
                              _buildTravelModeButton('Walking', 'walking'),
                              const SizedBox(width: 8),
                              _buildTravelModeButton('Cycling', 'bicycling'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Action Buttons
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _buildActionButton(
                                  icon: Icons.directions,
                                  label: 'Directions',
                                  onTap: controller.startNavigation),
                              const SizedBox(width: 8),
                              _buildActionButton(
                                  icon: Icons.share,
                                  label: 'Share',
                                  onTap: controller.shareDestination),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          )),
    );
  }

  Widget _buildTravelModeButton(String label, String mode) {
    return Obx(
      () => GestureDetector(
        onTap: () {
          controller.travelMode.value = mode;
          if (controller.destinationPosition.value != null) {
            controller.getDirections();
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          decoration: BoxDecoration(
              color: controller.travelMode.value == mode
                  ? Colors.blue
                  : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(20)),
          child: Text(
            label,
            style: TextStyle(
                color: controller.travelMode.value == mode
                    ? Colors.white
                    : Colors.black87,
                fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
      {required IconData icon,
      required String label,
      required VoidCallback onTap}) {
    return ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(label),
        style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))));
  }
}
