import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/bloc/home_page_bloc.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/widgets/vin_number_barcode_scan.dart';

class VinInputRow extends StatelessWidget {
  final TextEditingController controller;
  final bool isLoading;
  final void Function(String) onChanged;
  final VoidCallback onScanCompletedRefreshUI;

  const VinInputRow({
    super.key,
    required this.controller,
    required this.isLoading,
    required this.onChanged,
    required this.onScanCompletedRefreshUI,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: Container(
            height: 44,
            decoration: BoxDecoration(color: lightGreen, borderRadius: BorderRadius.circular(6)),
            child: Center(
              child: TextField(
                onChanged: onChanged,
                controller: controller,
                cursorColor: black,
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration(
                  isCollapsed: true,
                  hintText: 'Enter VIN Number',
                  hintStyle: AppTextStyle.labelMediumGrey14,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
                style: AppTextStyle.labelMedium.copyWith(color: blackTextColor, fontSize: 14),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 1,
          child: Container(
            height: 40,
            decoration: BoxDecoration(color: primaryColor, borderRadius: BorderRadius.circular(6)),
            child: controller.text.isEmpty
                ? IconButton(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => VinNumberBarCodeScan(refreshUI: onScanCompletedRefreshUI),
                        ),
                      );
                    },
                    icon: const Icon(Icons.qr_code, color: white),
                  )
                : isLoading
                    ? const Center(
                        child: SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2.0, color: white)))
                    : IconButton(
                        onPressed: () {
                          if (controller.text.isNotEmpty) {
                            context
                                .read<HomePageBloc>()
                                .add(ScanVinNumberEvent(vinNumber: controller.text));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Please enter a VIN number')));
                          }
                        },
                        icon: const Icon(Icons.search, color: white),
                      ),
          ),
        ),
      ],
    );
  }
}
