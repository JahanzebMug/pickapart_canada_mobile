part of 'vendor_dependency_imports.dart';

final serviceLocator = GetIt.instance;
Future<void> initVendorDependencies() async {
  // 1) Create and open the dedicated vendor cache box
  final vendorPartsOverviewDataCache =
      await VendorPartsOverviewDataCache.create(
    boxName: '_vendor_cache',
  );

  // 2) Register in DI
  serviceLocator.registerSingleton<VendorPartsOverviewDataCache>(
      vendorPartsOverviewDataCache);

  // ==== INJECTING LOCAL DATA SOURCES
  final vendorPartsAllPartsDataCache =
      await VendorPartsAllPartsDataCache.create(
    boxName: '_vendor_cache',
  );
  serviceLocator.registerSingletonAsync<VendorInventoryCategoryLocalDataSource>(
    () async => await VendorInventoryCategoryLocalDataSourceImpl.create(),
  );
  await serviceLocator.isReady<VendorInventoryCategoryLocalDataSource>();

  serviceLocator.registerSingletonAsync<VehiclePartsLocalDataSource>(
    () async => await VehiclePartsLocalDataSourceImpl.create(),
  );
  await serviceLocator.isReady<VehiclePartsLocalDataSource>();

  serviceLocator.registerSingletonAsync<VendorVehicleMakeModelLocalDataSource>(
    () async => await VendorVehicleMakeModelLocalDataSourceImpl.create(),
  );
  await serviceLocator.isReady<VendorVehicleMakeModelLocalDataSource>();

  serviceLocator.registerFactory<VendorPartListindDataSource>(
    () => VendorPartListindDataSourceImple(
        dioClient: serviceLocator(),
        vendorInventoryCategoryLocalDataSource:
            serviceLocator<VendorInventoryCategoryLocalDataSource>(),
        vehiclePartsLocalDataSource:
            serviceLocator<VehiclePartsLocalDataSource>(),
        vehicleMakeModelLocalDataSource:
            serviceLocator<VendorVehicleMakeModelLocalDataSource>(),
        vendorPartsAllPartsDataCache: vendorPartsAllPartsDataCache),
  );

  serviceLocator.registerFactory<VendorPartListingRepository>(
    () => VendorPartListingRepositoryIml(
        vendorPartListindDataSource: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => CarMakeModelUseCase(repository: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => GetInventoryUseCase(repository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => AddPartUseCaseCase(repository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => GetPartCategoryUseCase(repository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => AddPartImagesUseCase(repository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => GetPartListingChannelAccessUseCase(repository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => AllPartsUseCase(repository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => UpdatePartUseCase(repository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => VendorAllListedPartsUseCase(repository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => WatchVendorNotificationsUseCase(repository: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => PartListingBloc(
        carMakeModelUseCase: serviceLocator(),
        getInventoryUseCase: serviceLocator(),
        getPartCategoryUseCase: serviceLocator(),
        addPartUseCaseCase: serviceLocator(),
        addPartImagesUseCaseCase: serviceLocator(),
        partListingChannelAccessUseCase: serviceLocator(),
        allPartsUseCase: serviceLocator(),
        updatePartUseCase: serviceLocator(),
        vendorAllListedPartsUseCase: serviceLocator(),
        watchVendorNotificationsUseCase: serviceLocator()),
  );

  // ========================== VENDOR ACCOUNT
  serviceLocator.registerFactory<VendorAccountRemoteDataSource>(
    () => VendorAccountRemoteDataSourceImple(dioClient: serviceLocator()),
  );

  serviceLocator.registerFactory<VendorAccountRepository>(
    () => VendorProfileRepositoryImple(
        vendorAccountRemoteDataSource: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => VendorProfilesUseCase(vendorAccountRepository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => GetProfileByIdUseCase(vendorAccountRepository: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(
    () => VendorAccountBloc(
        vendorProfilesUseCase: serviceLocator(), byIdUseCase: serviceLocator()),
  );
}
