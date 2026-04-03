import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart' as geo;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:flutter/gestures.dart';
import 'package:provider/provider.dart';
import 'package:story_app/features/story/presentation/provider/add_story_provider.dart';
import 'package:story_app/features/story/presentation/widgets/place_mark_widget.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({
    super.key,
    required this.onClose,
    required this.onLocationSelected,
  });

  final VoidCallback onClose;
  final Function(double lat, double lon) onLocationSelected;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController mapController;

  late final Set<Marker> markers = {};

  geo.Placemark? placemark;

  @override
  void initState() {
    super.initState();
    context.read<AddStoryProvider>().initializeMapLocation();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AddStoryProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Location'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: widget.onClose,
        ),
      ),
      body: provider.isLoadingMapLocation
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: Stack(
                children: [
                  GoogleMap(
                    initialCameraPosition: CameraPosition(
                      zoom: 18,
                      target: provider.initialMapLocation,
                    ),
                    mapType: MapType.normal,
                    markers: markers,
                    zoomControlsEnabled: false,
                    mapToolbarEnabled: false,
                    myLocationButtonEnabled: false,

                    myLocationEnabled: true,

                    gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                      Factory<OneSequenceGestureRecognizer>(
                        () => EagerGestureRecognizer(),
                      ),
                    },

                    onMapCreated: (controller) async {
                      final info = await geo.placemarkFromCoordinates(
                        provider.initialMapLocation.latitude,
                        provider.initialMapLocation.longitude,
                      );

                      final place = info[0];
                      final street = place.street!;
                      final address =
                          '${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}';

                      setState(() {
                        placemark = place;
                      });

                      defineMarker(
                        provider.initialMapLocation,
                        street,
                        address,
                      );

                      setState(() {
                        mapController = controller;
                      });
                    },

                    onLongPress: (LatLng latLng) =>
                        onLongPressGoogleMap(latLng),
                  ),

                  Positioned(
                    top: 16,
                    right: 16,
                    child: FloatingActionButton(
                      child: const Icon(Icons.my_location),
                      onPressed: () => onMyLocationButtonPress(),
                    ),
                  ),

                  if (placemark == null)
                    const SizedBox()
                  else
                    Positioned(
                      bottom: 16,
                      right: 16,
                      left: 16,
                      child: PlacemarkWidget(
                        placemark: placemark!,
                        marker: markers.isNotEmpty ? markers.first : null,
                        onConfirm: () {
                          if (markers.isNotEmpty) {
                            final marker = markers.first;
                            widget.onLocationSelected(
                              marker.position.latitude,
                              marker.position.longitude,
                            );
                            widget.onClose();
                          }
                        },
                      ),
                    ),
                ],
              ),
            ),
    );
  }

  void onLongPressGoogleMap(LatLng latLng) async {
    final info = await geo.placemarkFromCoordinates(
      latLng.latitude,
      latLng.longitude,
    );

    final place = info[0];
    final street = place.street!;
    final address =
        '${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}';

    setState(() {
      placemark = place;
    });

    defineMarker(latLng, street, address);

    mapController.animateCamera(CameraUpdate.newLatLng(latLng));
  }

  void onMyLocationButtonPress() async {
    final Location location = Location();
    late bool serviceEnabled;
    late PermissionStatus permissionGranted;
    late LocationData locationData;

    serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        return;
      }
    }

    permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return;
      }
    }

    locationData = await location.getLocation();
    final latLng = LatLng(locationData.latitude!, locationData.longitude!);

    final info = await geo.placemarkFromCoordinates(
      latLng.latitude,
      latLng.longitude,
    );

    final place = info[0];
    final street = place.street!;
    final address =
        '${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}';

    setState(() {
      placemark = place;
    });

    defineMarker(latLng, street, address);

    mapController.animateCamera(CameraUpdate.newLatLng(latLng));
  }

  void defineMarker(LatLng latLng, String street, String address) {
    final marker = Marker(
      markerId: const MarkerId("source"),
      position: latLng,
      infoWindow: InfoWindow(title: street, snippet: address),
    );

    setState(() {
      markers.clear();
      markers.add(marker);
    });
  }
}
