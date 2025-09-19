// ignore_for_file: library_private_types_in_public_api

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/secrets/app_secrets.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';

class PlaceSuggestion {
  final String description;
  final String placeId;

  PlaceSuggestion({
    required this.description,
    required this.placeId,
  });
}

class LocationSearchField extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onTap;

  const LocationSearchField({
    super.key,
    required this.controller,
    required this.onTap,
  });

  @override
  _LocationSearchFieldState createState() => _LocationSearchFieldState();
}

class _LocationSearchFieldState extends State<LocationSearchField> {
  List<PlaceSuggestion> _placeSuggestions = [];

  void _onTextChanged(String input) async {
    if (input.isEmpty) {
      setState(() {
        _placeSuggestions = [];
      });
      return;
    }

    List<PlaceSuggestion> suggestions = await getPlaceSuggestions(input);
    setState(() {
      _placeSuggestions = suggestions;
    });
  }

  /// Fetches autocomplete suggestions and returns a list of PlaceSuggestion.
  Future<List<PlaceSuggestion>> getPlaceSuggestions(String input) async {
    const String baseUrl =
        "https://maps.googleapis.com/maps/api/place/autocomplete/json";

    final String encodedInput = Uri.encodeComponent(input);
    final String request =
        "$baseUrl?input=$encodedInput&key=${AppSecrets.GOOGLE_MAP_KEY}";

    debugPrint("📡 Fetching suggestions from: $request");

    final response = await http.get(Uri.parse(request));

    debugPrint("📬 Response Code: ${response.statusCode}");
    debugPrint("📬 Response Body: ${response.body}");

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['status'] == 'OK') {
        return List<PlaceSuggestion>.from(
          data['predictions'].map((p) => PlaceSuggestion(
                description: p['description'].toString(),
                placeId: p['place_id'].toString(),
              )),
        );
      } else {
        debugPrint("❌ Google Places Error: ${data['status']}");
      }
    } else {
      debugPrint("❌ Network error fetching suggestions");
    }

    return [];
  }

  /// Given a placeId, fetches place details (geometry) from the Place Details API.
  Future<Map<String, dynamic>?> getPlaceDetails(String placeId) async {
    const String baseUrl =
        "https://maps.googleapis.com/maps/api/place/details/json";
    final String request =
        "$baseUrl?place_id=$placeId&fields=geometry&key=${AppSecrets.GOOGLE_MAP_KEY}";

    debugPrint("📍 Fetching place details from: $request");

    final response = await http.get(Uri.parse(request));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['status'] == 'OK') {
        return data['result']['geometry']['location'];
      } else {
        debugPrint("❌ Place Details Error: ${data['status']}");
      }
    } else {
      debugPrint("❌ Network error fetching place details");
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: widget.controller,
          cursorColor: appTheme,
          onChanged: _onTextChanged,
          minLines: 1,
          maxLines: null,
          style: AppTextStyle.montserratSemiBoldGrey12N,
          decoration: InputDecoration(
            hintText: SessionController().selectedBussinessType ==
                    BussinessTypes.serviceShop
                ? "Enter Business Building Name"
                : "Enter business location",
            hintStyle: AppTextStyle.montserratSemiBoldGrey12N,
            filled: true,
            fillColor: white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            border: _outlineBorder(primaryColor, 1.0),
            enabledBorder: _outlineBorder(primaryColor.withOpacity(0.5), 1.0),
            focusedBorder: _outlineBorder(primaryColor, 1.5),
            errorBorder: _outlineBorder(Colors.red, 1.5),
            focusedErrorBorder: _outlineBorder(Colors.red, 1.5),
            suffixIcon: _buildSuffixIcon(),
          ),
        ),
        if (_placeSuggestions.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 10, left: 12, right: 12),
            decoration: BoxDecoration(
              color: white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: const [
                BoxShadow(color: Colors.black12, blurRadius: 4)
              ],
            ),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _placeSuggestions.length,
              itemBuilder: (context, index) {
                final suggestion = _placeSuggestions[index];
                return Column(
                  children: [
                    ListTile(
                      title: Text(
                        suggestion.description,
                        style: AppTextStyle.montserratRegular14,
                      ),
                      onTap: () async {
                        setState(() {
                          widget.controller.text = suggestion.description;
                          _placeSuggestions = [];
                        });

                        final location =
                            await getPlaceDetails(suggestion.placeId);

                        if (location != null) {
                          SessionController().lat = location['lat'];
                          SessionController().lang = location['lng'];

                          debugPrint(
                              "✅ LAT: ${SessionController().lat}, LNG: ${SessionController().lang}");
                        } else {
                          debugPrint("⚠️ Could not get lat/lng for place.");
                        }
                      },
                    ),
                    if (index != _placeSuggestions.length - 1)
                      const Padding(
                        padding: EdgeInsets.only(left: 20, right: 20),
                        child: Divider(
                          color: appTheme,
                        ),
                      )
                  ],
                );
              },
            ),
          ),
      ],
    );
  }

  OutlineInputBorder _outlineBorder(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.0),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  Widget _buildSuffixIcon() {
    return GestureDetector(
      onTap: widget.onTap,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Image.asset(
          AppImages.location,
          height: 20,
          width: 20,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
