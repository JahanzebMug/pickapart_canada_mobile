import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/routing/routes_imports.dart';
import 'package:picksapart/core/shared_features/reset_passward/presentation/bloc/reset_pass_bloc.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/theme_data.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/bloc/home_page_bloc.dart';
import 'package:picksapart/features/common/login/presentation/bloc/login_user_bloc.dart';
import 'package:picksapart/features/common/registration/presentation/bloc/registration_bloc.dart';
import 'package:picksapart/features/common/user-profile/presentation/bloc/user_profile_bloc.dart';
import 'package:picksapart/features/common/user-profile/presentation/cubit/profile_setting_cubit.dart';
import 'package:picksapart/features/common/verification_code/presentation/bloc/verification_code_bloc.dart';
import 'package:picksapart/di/features/common/injections_imports.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/bloc/vendor_account_bloc.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/bloc/part_listing_bloc/part_listing_bloc.dart';

final RouteObserver<ModalRoute<void>> routeObserver = RouteObserver<ModalRoute<void>>();
class MainTemplate extends StatelessWidget {
  const MainTemplate({super.key});

  @override
  Widget build(BuildContext context) {
    _setStatusBarColor();
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: 1000,
        minHeight: 800,
      ),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => serviceLocator<HomePageBloc>(),
          ),

          BlocProvider(
            create: (_) => serviceLocator<RegistrationBloc>(),
          ),
          BlocProvider(
            create: (_) => serviceLocator<VerificationCodeBloc>(),
          ),
          BlocProvider(
            create: (_) => serviceLocator<ResetPassBloc>(),
          ),
          BlocProvider(
            create: (_) => serviceLocator<UserProfileBloc>(),
          ),
          BlocProvider(
            create: (_) => serviceLocator<ProfileSettingCubit>(),
          ),
          BlocProvider(
            create: (_) => serviceLocator<LoginUserBloc>(),
          ),

          // ===============  VENDOR
          BlocProvider(
            create: (_) => serviceLocator<PartListingBloc>(),
          ),
          BlocProvider(
            create: (_) => serviceLocator<VendorAccountBloc>(),
          ),
        ],
        child: MaterialApp.router(
          theme: lightTheme,
          routerConfig: AppRoutes.router,
          debugShowCheckedModeBanner: false,
          builder: (BuildContext context, Widget? child) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                  alwaysUse24HourFormat: true,
                  textScaler: const TextScaler.linear(1.0)),
              child: child ?? const SizedBox(),
            );
          },
        ),
      ),
    );
  }

  void _setStatusBarColor() {
    if (!kIsWeb) {
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: mintGreen,
          statusBarIconBrightness: Brightness.dark,
        ),
      );
    }
  }
}
