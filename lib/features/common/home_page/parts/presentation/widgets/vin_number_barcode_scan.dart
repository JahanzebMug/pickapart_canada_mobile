// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/mobile/app_bar.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/bloc/home_page_bloc.dart';

class VinNumberBarCodeScan extends StatefulWidget {
  final Function? refreshUI;
  const VinNumberBarCodeScan({super.key, this.refreshUI});

  @override
  _VinNumberBarCodeScanState createState() => _VinNumberBarCodeScanState();
}

class _VinNumberBarCodeScanState extends State<VinNumberBarCodeScan> {
  String? scannedBarcode;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final session = SessionController();
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          onBackPressed: () {
            Navigator.of(context).pop();
          },
        ),
        body: BlocConsumer<HomePageBloc, HomePageState>(
          listener: (context, state) {
            if (state is ScanVinNumberLoaded) {
              final vinData = state.vinScanEntity.basic;

              // Update SessionController
              session.selectedYear = vinData.year;
              session.make = vinData.make;
              session.model = vinData.model;
              Navigator.pop(context);
              widget.refreshUI!();

              // Trigger refresh
              setState(() {});
            } else if (state is ScanVinNumberError) {
              showMessageDialog(context, state.message, isError: true);
              Navigator.pop(context);
              widget.refreshUI!();
            }
          },
          builder: (context, state) {
            final isLoading = state is ScanVinNumberLoading;
            return Column(
              children: [
                // Container(
                //   height: 100,
                //   width: double.infinity,
                //   color: mintGreen,
                //   child: IconButton(
                //       onPressed: () {
                //         context.pop();
                //       },
                //       icon: const Icon(Icons.arrow_back)),
                // ),
                Expanded(
                  child: MobileScanner(
                    onDetect: (BarcodeCapture capture) {
                      final barcodes = capture.barcodes;
                      if (barcodes.isNotEmpty && barcodes.first.rawValue != null) {
                        setState(() {
                          scannedBarcode = barcodes.first.rawValue!;
                        });
                      }
                    },
                  ),
                ),
                Container(
                  color: customColor,
                  width: double.infinity,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        margin: AppSpacing.paddingH20V14,
                        decoration: BoxDecoration(
                          color: white.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.all(16.0),
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Flexible(
                              child: Text(
                                "VIN No.: ${scannedBarcode ?? ""}",
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                            AppSpacing.width20,
                            if (scannedBarcode != null &&
                                scannedBarcode!.isNotEmpty)
                              Image.asset(
                                AppImages.tickgreen,
                                height: 20,
                                width: 20,
                              )
                          ],
                        ),
                      ),
                      Padding(
                        padding: AppSpacing.paddingH20,
                        child: CustomButton(
                          width: double.infinity,
                          padding: 0,
                          text: "Confirm",
                          borderColor: primaryColor,
                          backgroundColor: primaryColor,
                          borderRadius: 0,
                          isLoading: isLoading,
                          textStyle: AppTextStyle.labelMedium,
                          onPressed: () {
                            SessionController().vinNumberBarcode =
                                scannedBarcode ?? "";
                            if (SessionController()
                                .vinNumberBarcode
                                .isNotEmpty) {
                              context.read<HomePageBloc>().add(
                                  ScanVinNumberEvent(
                                      vinNumber: SessionController()
                                          .vinNumberBarcode));
                            }
                          },
                        ),
                      ),
                      AppSpacing.height20
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
