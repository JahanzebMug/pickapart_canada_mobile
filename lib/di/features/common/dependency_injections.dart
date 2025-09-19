part of 'injections_imports.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  // ============================= Core Initialization =============================
  await _initHive();
  _initCoreDependencies();

  // ============================= Feature-Specific Initialization =============================
  await _initMainPageDependencies();
  _initAuthDependencies();
  _initUserProfileDependencies();

  // ============================= Vendor Dependencies =============================
  await initVendorDependencies();
}

// ============================= Hive Initialization =============================
Future<void> _initHive() async {
  await MainBoxMixin.initHive(prefixBox: "_app", boxName: "User");

  // Register Hive Box and MainBoxMixin
  serviceLocator.registerLazySingleton<MainBoxMixin>(() => MainBoxMixin());
  serviceLocator.registerLazySingleton<Box>(() => MainBoxMixin.mainBox!);
}

// ============================= Core Dependencies =============================
void _initCoreDependencies() {
  serviceLocator.registerLazySingleton<DioClient>(() => DioClient());
  serviceLocator
      .registerLazySingleton<DeviceInfoService>(() => DeviceInfoService());
}

// ============================= Main Page Dependencies =============================
Future<void> _initMainPageDependencies() async {
  // 1) Create and register the local cache DS (self-contained Hive box)
  final vehicleLocal = await VehicleMakeModelLocalDataSourceImpl.create();
  serviceLocator.registerSingleton<VehicleMakeModelLocalDataSource>(
    vehicleLocal,
  );

  // Parts Local DS
  final partsLocal = await VehiclePartsLocalDataSourceImpl.create();
  serviceLocator.registerSingleton<VehiclePartsLocalDataSource>(partsLocal);

  // Inventory Local DS
  final invLocal = await InventoryCategoryLocalDataSourceImpl.create();
  serviceLocator.registerSingleton<InventoryCategoryLocalDataSource>(invLocal);

  // 2) Remote DS needs both DioClient and the local DS
  serviceLocator.registerFactory<SearchResultHomePageDataSource>(
    () => SearchResultHomePageDataSourceImple(
      dioClient: serviceLocator(),
      local: serviceLocator<VehicleMakeModelLocalDataSource>(),
      partsLocal: serviceLocator<VehiclePartsLocalDataSource>(),
      inventoryLocal: serviceLocator<InventoryCategoryLocalDataSource>(),
    ),
  );

  // 3) Repository & UseCases stay the same
  serviceLocator.registerFactory<SearchResultsHomePageRepository>(
    () => SearchResultHomePageRepositoryIml(
      searchResultHomePageDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory(
    () => CarMakeModelUseCase(repository: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => GetInventoryUseCase(repository: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => GetPartCategoryUseCase(repository: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => GetSearchResultsUseCase(repository: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => SetPartImpressionUseCase(repository: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => GetVinScannedResultUseCase(repository: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => SendPartRequestUseCase(repository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => HomePageBloc(
      carMakeModelUseCase: serviceLocator(),
      getInventoryUseCase: serviceLocator(),
      getPartCategoryUseCase: serviceLocator(),
      getSearchResultsUseCase: serviceLocator(),
      setPartImpressionUseCase: serviceLocator(),
      getVinScannedResultUseCase: serviceLocator(),
      sendPartRequestUseCase: serviceLocator(),
    ),
  );
}

// ============================= Auth Dependencies =============================
void _initAuthDependencies() {
  serviceLocator.registerFactory<LoginLocalDataSource>(
    () => LoginLocalDataSourceImpl(
      mainBoxMixin: serviceLocator(),
    ),
  );
  serviceLocator.registerFactory<LoginRemoteDataSource>(
    () => LoginRemoteDataSourceImpl(
      dioClient: serviceLocator(),
      loginLocalDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerFactory<LoginRepository>(
    () => LoginRepositoryIml(loginRemoteDataSource: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => LoginUserUseCase(loginRepository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => GetProfileByIdInLogUseCase(loginRepository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => UpdateFcmUseCase(loginRepository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => NotificationServices(),
  );
  serviceLocator.registerLazySingleton(
    () => LoginUserBloc(
        loginUserUseCase: serviceLocator(),
        byIdUseCase: serviceLocator(),
        updateFcmUseCase: serviceLocator(),
        notificationServices: serviceLocator()),
  );

  // ========================== Registration Dependencies ==============================
  serviceLocator.registerFactory<RegistrationLocalDataSource>(
    () => RegistrationLocalDataSourceImpl(
      mainBoxMixin: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory<RegisterUserRemoteDataSource>(
    () => RegisterUserRemoteDataSourceImple(
        dioClient: serviceLocator(),
        registrationLocalDataSource: serviceLocator()),
  );
  serviceLocator.registerFactory<RegisterUserRepository>(
    () => RegisterUserRepositoryImpl(
      registerUserRemoteDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerFactory(
    () => RegisterUserUsecase(registerUserRepository: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => RegistrationBloc(
      RegisterUserUsecase: serviceLocator(),
      deviceInfoService: serviceLocator(),
    ),
  );

  // ==========================  Verification Code Dependencies =================================
  serviceLocator.registerFactory<VerificationCodeRemoteDataSource>(
    () => VerificationCodeRemoteDataSourceImpl(dioClient: serviceLocator()),
  );
  serviceLocator.registerFactory<VerificationCodeRepository>(
    () => VerificationCodeRepositoryImpl(
      verificationCodeRemoteDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerFactory(
    () => GenerateVerificationCodeUseCase(
      verificationCodeRepository: serviceLocator(),
    ),
  );
  serviceLocator.registerFactory(
    () => VerifyOtpUseCase(verificationCodeRepository: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => VerificationCodeBloc(
      generateVerificationCodeUseCase: serviceLocator(),
      verifyOtpUseCase: serviceLocator(),
      deviceInfoService: serviceLocator(),
    ),
  );

  // ==========================  RESET PASSWARD  =================================

  serviceLocator.registerFactory<ResetPasswardRemoteDataSource>(
    () => ResetPasswardRemoteDataSourceImpl(dioClient: serviceLocator()),
  );

  serviceLocator.registerFactory<ResetPasswardRepository>(
    () => ResetPasswardRepositoryImpl(
        resetPasswardRemoteDataSource: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => ResetPasswardGenerateOtpUseCase(
      resetPasswardRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory(
    () => ResetPasswardUseCase(
      resetPasswardRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory(
    () => ResetPassVerifyOtpUseCase(
      resetPasswardRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => ResetPassBloc(
        resetPassVerifyOtpUseCase: serviceLocator(),
        resetPasswardGenerateOtpUseCase: serviceLocator(),
        resetPasswardUseCase: serviceLocator(),
        deviceInfoService: serviceLocator()),
  );
}

// ============================= User Profile Dependencies =============================
void _initUserProfileDependencies() async {
  serviceLocator.registerFactory<UserProfileLocalDataSource>(
    () => UserProfileLocalDataSourceImpl(
      mainBoxMixin: serviceLocator(),
    ),
  );
  final gpLocal = await GarageProfilesLocalDataSourceImpl.create();

  serviceLocator.registerLazySingleton<FilePickerPlatform>(
    () => FilePickerPlatform(),
  );
  serviceLocator.registerFactory<UserProfileRemoteDataSource>(
    () => UserProfileRemoteDataSourceImpl(
        dioClient: serviceLocator(),
        filePickerPlatform: serviceLocator(),
        userProfileLocalDataSource: serviceLocator(),
        garageProfilesLocalDataSource: gpLocal),
  );

  serviceLocator.registerFactory<UserProfileRepository>(
    () => UserProfileRepositoryImple(
      profileRemoteDataSource: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory(
    () => UserProfileTextDataUseCase(
      userProfileRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory(
    () => UserProfileFileDataUseCase(
      userProfileRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory(
    () => GarageProfileTextDataUseCase(
      userProfileRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory(
    () => GarageProfileFileDataUseCase(
      userProfileRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory(
    () => GarageProfilesUseCase(
      userProfileRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory(
    () => UpdateNormalUserProfileUseCase(
      repository: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory(
    () => UpdateNormalProfileImageUseCase(
      userProfileRepository: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton(
    () => UserProfileBloc(
        userProfileTextDataUseCase: serviceLocator(),
        userProfileFileDataUseCase: serviceLocator(),
        garageProfileTextDataUseCase: serviceLocator(),
        garageProfileFileDataUseCase: serviceLocator(),
        garageProfilesUseCase: serviceLocator(),
        normalUserProfileUseCase: serviceLocator(),
        normalProfileImageUseCase: serviceLocator()),
  );

  serviceLocator
      .registerFactory<ProfileSettingCubit>(() => ProfileSettingCubit());
}
