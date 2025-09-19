import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_images.dart';

class ChoosePlaneTable extends StatefulWidget {
  const ChoosePlaneTable({super.key});

  @override
  State<ChoosePlaneTable> createState() => _ChoosePlaneTableState();
}

class _ChoosePlaneTableState extends State<ChoosePlaneTable> {
  /// Hardcoded subscription plans
  final List<Map<String, dynamic>> _subscriptionPlans = [
    {
      "title": "Free",
      "features": {
        "Free Subscription": "6 months",
        "Listings": "10",
        "Inventory Management": "✅",
        "Access to Dashboard": "✅",
        "Real-time Notifications": "❌",
        "Promotional Tools": "❌",
      }
    },
    {
      "title": "Premium Plan",
      "features": {
        "Free Subscription": "6 months",
        "Listings": "10",
        "Inventory Management": "✅",
        "Access to Dashboard": "✅",
        "Real-time Notifications": "✅",
        "Promotional Tools": "❌",
      }
    },
    // {
    //   "title": "Enterprise Plan",
    //   "features": {
    //     "Free Subscription": "6 months",
    //     "Listings": "Unlimited",
    //     "Inventory Management": "✅",
    //     "Access to Dashboard": "✅",
    //     "Real-time Notifications": "✅",
    //     "Promotional Tools": "✅",
    //   }
    // }
  ];

  final List<String> _allFeatures = [
    "Free Subscription",
    "Listings",
    "Inventory Management",
    "Access to Dashboard",
    "Real-time Notifications",
    "Promotional Tools"
  ];

  @override
  Widget build(BuildContext context) {
    return _buildFeatureComparisonTable();
  }

  Widget _buildFeatureComparisonTable() {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade300),
      columnWidths: const {
        0: FlexColumnWidth(1),
        1: FlexColumnWidth(1),
        2: FlexColumnWidth(1),
      },
      children: [
        /// Table Header Row
        TableRow(
          decoration: BoxDecoration(color: Colors.grey.shade200),
          children: [
            _buildTableHeaderCell("Features"),
            _buildTableHeaderCell("Startup Plan"),
            _buildTableHeaderCell("Premium Plan"),
          ],
        ),

        /// Dynamic Table Rows for Features
        for (String feature in _allFeatures)
          TableRow(
            children: [
              _buildTableCell(feature, isHeader: true), // Feature name column
              _buildTableCellWithImage(
                  _subscriptionPlans[0]["features"][feature] ?? "❌"),
              _buildTableCellWithImage(
                  _subscriptionPlans[1]["features"][feature] ?? "❌"),
              // _buildTableCellWithImage(
              //     _subscriptionPlans[2]["features"][feature] ?? "❌"),
            ],
          ),
      ],
    );
  }

  /// **Reusable Table Header Cell**
  Widget _buildTableHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10, left: 20),
      child: Text(
        text,
        style: const TextStyle(
            fontWeight: FontWeight.bold, color: Colors.black87, fontSize: 12),
      ),
    );
  }

  /// **Reusable Table Data Cell for Text**
  Widget _buildTableCell(String text, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10, left: 20),
      child: Text(
        text,
        style: TextStyle(
            fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
            color: isHeader ? Colors.black87 : Colors.black,
            fontSize: 12),
      ),
    );
  }

  Widget _buildTableCellWithImage(String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10, left: 20),
      child: Align(
        alignment:
            Alignment.centerLeft, // Ensures text and icon alignment is left
        child: value == "✅"
            ? Image.asset(AppImages.tickgreen, width: 20, height: 20)
            : value == "❌"
                ? const Icon(
                    Icons.cancel,
                    color: Colors.red,
                  )
                : Text(
                    value,
                    style: const TextStyle(color: Colors.black),
                    textAlign: TextAlign.left, // Ensure text is left-aligned
                  ),
      ),
    );
  }
}
