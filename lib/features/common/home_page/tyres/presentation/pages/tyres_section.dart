import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/pages/search_result_data_table_mobile.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/widgets/locations_filters.dart';
import 'package:picksapart/core/widgets/mobile/dotted_divider.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/features/common/home_page/tyres/presentation/widgets/selection_button.dart';
import 'package:picksapart/features/common/home_page/tyres/presentation/bloc/tyres_bloc.dart';

class TyresSection extends StatelessWidget {
  final SessionController session;
  final VoidCallback refreshUI;

  const TyresSection({
    super.key,
    required this.session,
    required this.refreshUI,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TyresBloc(),
      child: BlocBuilder<TyresBloc, TyresState>(
        builder: (context, state) {
          return Column(
            children: [
              TyresSelectionButton(
                hasValue: state.selectedSize.isNotEmpty,
                fallbackText: 'Select Tyre size',
                onPressed: () => _showTyreSizePicker(context),
                title: state.selectedSize,
              ),
              AppSpacing.height40,
              DottedDivider(color: backgroundLight, height: 0.5),
              AppSpacing.height40,
              TyresSelectionButton(
                hasValue: state.selectedBrand.isNotEmpty,
                fallbackText: 'Select tyre Brand',
                onPressed: () => _showTyreBrandPicker(context),
                title: state.selectedBrand,
              ),
              AppSpacing.height40,
              DottedDivider(color: backgroundLight, height: 0.5),
              AppSpacing.height40,
              TyresSelectionButton(
                hasValue: session.selectedLocation != '' || session.selectedComminity != '',
                fallbackText: AppLabelMobile.selectLocation,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LocationFilters(refreshUI: refreshUI)),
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
                  if (state.selectedSize.isEmpty || state.selectedBrand.isEmpty) {
                    showMessageDialog(context, 'Please select tyre size and brand', isWarning: true);
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SearchResultDataTableMobile()),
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
                textStyle: AppTextStyle.labelMediumWhit17.copyWith(color: primaryColor),
                onPressed: () {
                  context.read<TyresBloc>().add(const ResetTyresSelectionEvent());
                  session.selectedLocation = '';
                  session.selectedComminity = '';
                  refreshUI();
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showTyreSizePicker(BuildContext context) async {
    final List<String> sizes = <String>[
      '175/65 R14',
      '185/65 R15',
      '195/60 R15',
      '205/55 R16',
      '215/55 R17',
      '225/45 R17',
      '235/45 R18',
      '245/40 R18',
    ];
    await showModalBottomSheet<void>(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      builder: (BuildContext context) {
        return SafeArea(
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final String size = sizes[index];
              return ListTile(
                title: Text(size, style: AppTextStyle.bodyLargeBlack50014),
                onTap: () {
                  context.read<TyresBloc>().add(SelectTyreSizeEvent(size));
                  Navigator.pop(context);
                },
              );
            },
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemCount: sizes.length,
          ),
        );
      },
    );
  }

  Future<void> _showTyreBrandPicker(BuildContext context) async {
    final List<String> brands = <String>[
      'Michelin',
      'Bridgestone',
      'Goodyear',
      'Pirelli',
      'Continental',
      'Dunlop',
      'Yokohama',
      'Hankook',
    ];
    await showModalBottomSheet<void>(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      builder: (BuildContext context) {
        return SafeArea(
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final String brand = brands[index];
              return ListTile(
                title: Text(brand, style: AppTextStyle.bodyLargeBlack50014),
                onTap: () {
                  context.read<TyresBloc>().add(SelectTyreBrandEvent(brand));
                  Navigator.pop(context);
                },
              );
            },
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemCount: brands.length,
          ),
        );
      },
    );
  }
}
