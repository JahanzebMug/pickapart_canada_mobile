// ignore_for_file: must_be_immutable

import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/util.dart';

class CustomCountryCodePicker extends StatelessWidget {
  final ValueChanged<CountryCode>? onChanged;
  double flagWidth;

  CustomCountryCodePicker({
    Key? key,
    required this.onChanged,
    this.flagWidth = 35,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: Colors.black, // ✅ Set cursor color
        ),
      ),
      child: CountryCodePicker(
        searchDecoration: const InputDecoration(
          hintText: "Search country",
          hintStyle: TextStyle(color: Colors.black54),
          labelStyle: TextStyle(color: black),
          floatingLabelStyle: TextStyle(color: black),
          contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
        ),
        flagWidth: flagWidth,
        showDropDownButton: true,
        padding: EdgeInsets.zero,
        margin: EdgeInsets.zero,
        onChanged: onChanged,
        initialSelection: 'CA',
        favorite: const ['+1', 'CA'],
        showFlagDialog: true,
        showCountryOnly: true,
        showOnlyCountryWhenClosed: false,
        hideMainText: true,
        hideSearch: false,
        showFlag: true,
        dialogTextStyle: const TextStyle(color: Colors.black),
        searchStyle: const TextStyle(
          color: Colors.black,
          fontSize: 14,
        ),
        textStyle: const TextStyle(color: Colors.black),
      ),
    );
  }
}
