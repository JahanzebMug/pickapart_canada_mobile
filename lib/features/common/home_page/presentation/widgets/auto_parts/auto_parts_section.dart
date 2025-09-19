import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/pages/search_result_data_table_mobile.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/widgets/locations_filters.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/widgets/search_with_year.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/widgets/select_categoryise.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/widgets/selection_button.dart';
import 'package:picksapart/features/common/home_page/presentation/widgets/shared/vin_input_row.dart';
import 'package:picksapart/core/widgets/mobile/dotted_divider.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';

class AutoPartsSection extends StatelessWidget {
  final SessionController session;
  final bool isLoading;
  final TextEditingController vinController;
  final void Function() refreshUI;
  final void Function(String) onVinChanged;

  const AutoPartsSection({
    super.key,
    required this.session,
    required this.isLoading,
    required this.vinController,
    required this.refreshUI,
    required this.onVinChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        VinInputRow(
          controller: vinController,
          isLoading: isLoading,
          onChanged: onVinChanged,
          onScanCompletedRefreshUI: refreshUI,
        ),
        AppSpacing.height40,
        SelectionButton(
          hasValue: session.selectedYear != '' ||
              session.model != '' ||
              session.make != '',
          fallbackText: 'Select Year',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => SearchWithYear(refreshUI: refreshUI)),
          ),
          title: session.selectedYear,
          subtitle: "${session.make} ${session.model}",
        ),
        AppSpacing.height40,
        const DottedDivider(color: backgroundLight, height: 0.5),
        AppSpacing.height40,
        SelectionButton(
          hasValue: session.selectedPart != '' || session.selectedSubart != '',
          fallbackText: 'Select Part',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => SelectCategories(refreshUI: refreshUI)),
          ),
          title: session.selectedPart,
          subtitle: session.selectedSubart,
        ),
        AppSpacing.height40,
        const DottedDivider(color: backgroundLight, height: 0.5),
        AppSpacing.height40,
        SelectionButton(
          hasValue:
              session.selectedLocation != '' || session.selectedComminity != '',
          fallbackText: 'Select Location',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => LocationFilters(refreshUI: refreshUI)),
          ),
          title: session.selectedLocation,
          subtitle: session.selectedComminity,
        ),
        AppSpacing.height40,
        CustomButton(
          height: 50,
          width: double.infinity,
          text: 'Find Part Now',
          borderColor: primaryColor,
          backgroundColor: primaryColor,
          borderRadius: 12,
          textStyle: AppTextStyle.labelMediumWhit17,
          icon: Icons.search,
          onPressed: () {
            if (session.selectedPart == '') {
              showMessageDialog(context, 'Please select make model and part',
                  isWarning: true);
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const SearchResultDataTableMobile()),
              );
            }
          },
        ),
        AppSpacing.height20,
        CustomButton(
          height: 50,
          width: double.infinity,
          text: AppLabelMobile.reset,
          borderColor: primaryColor,
          iconColor: white,
          backgroundColor: transparent,
          icon: Icons.refresh_sharp,
          borderRadius: 12,
          textStyle:
              AppTextStyle.labelMediumWhit17.copyWith(color: primaryColor),
          onPressed: () {
            vinController.clear();
            session.selectedCategory = '';
            session.selectedYear = '';
            session.make = '';
            session.model = '';
            session.selectedPart = '';
            session.selectedSubart = '';
            session.selectedLocation = '';
            session.selectedComminity = '';
            session.vinNumberBarcode = '';
            refreshUI();
          },
        ),
      ],
    );
  }
}
