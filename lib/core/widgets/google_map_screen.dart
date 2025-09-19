// ignore_for_file: unused_field, library_private_types_in_public_api

import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/secrets/app_secrets.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/mobile/app_bar.dart'; // ✅ Import geocoding

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _controller;
  LatLng? _selectedLocation;
  String _selectedAddress = "Fetching address..."; // ✅ Store the address
  static const String googleApiKey =
      AppSecrets.GOOGLE_MAP_KEY; // 🔹 Replace with your API Key

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  /// ✅ Get current location and fetch address
  void _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // ✅ Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      debugPrint("❌ Location services are disabled.");
      return;
    }

    // ✅ Check location permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        debugPrint("❌ User denied location permissions.");
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      debugPrint("❌ Location permissions are permanently denied.");
      return;
    }

    // ✅ Get current location
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      setState(() {
        _selectedLocation = LatLng(position.latitude, position.longitude);
      });

      // ✅ Fetch address
      _getAddressFromLatLng(position.latitude, position.longitude);
    } catch (e) {
      debugPrint("❌ Error getting location: $e");
    }
  }

  /// ✅ Get address for a given latitude & longitude
  void _getAddressFromLatLng(double lat, double lng) async {
    if (kIsWeb) {
      // Use Google API for web
      String address = await _getAddressFromCoordinatesWeb(lat, lng);
      setState(() {
        _selectedAddress = address;
      });
    } else {
      // Use geocoding package for Android/iOS
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);

        if (placemarks.isNotEmpty) {
          Placemark place = placemarks.first;
          setState(() {
            _selectedAddress =
                "${place.name ?? "Unknown"}, ${place.locality ?? "Unknown"}, ${place.country ?? "Unknown"}";
          });
        } else {
          debugPrint("❌ No placemarks found.");
          setState(() {
            _selectedAddress = "Address not available";
          });
        }
      } catch (e) {
        debugPrint("❌ Error fetching address: $e");
        setState(() {
          _selectedAddress = "Error fetching address";
        });
      }
    }
  }

  /// ✅ Google Reverse Geocoding API for Flutter Web
  Future<String> _getAddressFromCoordinatesWeb(double lat, double lng) async {
    final String url =
        "https://maps.googleapis.com/maps/api/geocode/json?latlng=$lat,$lng&key=$googleApiKey";

    try {
      final response = await http.get(Uri.parse(url));
      final data = json.decode(response.body);

      if (data["status"] == "OK" && data["results"].isNotEmpty) {
        return data["results"][0]["formatted_address"];
      } else {
        return "Address not found";
      }
    } catch (e) {
      debugPrint("❌ Error fetching address from API: $e");
      return "Error fetching address";
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(onBackPressed: () {
          Navigator.of(context).pop();
        }),
        body: _selectedLocation == null
            ? const Center(
                child: CircularProgressIndicator(
                color: white,
              ))
            : Column(
                children: [
                  Expanded(
                    child: GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: _selectedLocation!,
                        zoom: 14,
                      ),
                      onMapCreated: (GoogleMapController controller) {
                        _controller = controller;
                      },
                      markers: {
                        if (_selectedLocation != null)
                          Marker(
                            markerId: const MarkerId("selected-location"),
                            position: _selectedLocation!,
                          ),
                      },
                      onTap: (LatLng latLng) {
                        setState(() {
                          _selectedLocation = latLng;
                        });

                        // ✅ Fetch address for tapped location
                        _getAddressFromLatLng(
                            latLng.latitude, latLng.longitude);
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text(
                          "Selected Location: $_selectedAddress", // ✅ Show address instead of lat/lng
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        CustomButton(
                            text: "Select Location",
                            textStyle: AppTextStyle.montserratSemiBoldWhite14,
                            onPressed: () {
                              if (_selectedLocation != null) {
                                SessionController().lang =
                                    _selectedLocation!.longitude;
                                SessionController().lat =
                                    _selectedLocation!.latitude;
                              }
                              Navigator.pop(context, _selectedAddress);
                            })
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
