import 'package:picksapart/features/common/home_page/parts/domain/entities/vin_scaned_entiy.dart';

class VinScanModel extends VinScanEntity {
  const VinScanModel({
    required super.status,
    required super.intro,
    required super.basic,
    required super.engine,
    required super.manufacturer,
    required super.transmission,
    required super.restraint,
    required super.dimensions,
    required super.drivetrain,
    required super.fuel,
  });

  factory VinScanModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];

    return VinScanModel(
      status: json['status'] ?? '',
      intro: IntroEntity(vin: data['intro']['vin'] ?? ''),
      basic: BasicEntity(
        make: data['basic']['make'] ?? '',
        model: data['basic']['model'] ?? '',
        year: data['basic']['year'] ?? '',
        trim: data['basic']['trim'] ?? '',
        bodyType: data['basic']['body_type'] ?? '',
        vehicleType: data['basic']['vehicle_type'] ?? '',
        doors: data['basic']['doors'] ?? '',
        vehicleSize: data['basic']['vehicle_size'] ?? '',
        seatingCapacity: data['basic']['seating_capacity'] ?? '',
      ),
      engine: EngineEntity(
        cylinders: data['engine']['cylinders'] ?? '',
        engineSize: data['engine']['engine_size'] ?? '',
        engineDescription: data['engine']['engine_description'] ?? '',
        engineCapacity: data['engine']['engine_capacity'] ?? '',
        engineConfiguration: data['engine']['engine_configuration'] ?? '',
        electrificationLevel: data['engine']['electrification_level'] ?? '',
      ),
      manufacturer: ManufacturerEntity(
        manufacturer: data['manufacturer']['manufacturer'] ?? '',
        region: data['manufacturer']['region'] ?? '',
        country: data['manufacturer']['country'] ?? '',
        plantCity: data['manufacturer']['plant_city'] ?? '',
      ),
      transmission: TransmissionEntity(
        transmissionStyle: data['transmission']['transmission_style'] ?? '',
      ),
      restraint: RestraintEntity(
        others: data['restraint']['others'] ?? '',
      ),
      dimensions: DimensionsEntity(
        gvwr: data['dimensions']['gvwr'] ?? '',
      ),
      drivetrain: DrivetrainEntity(
        driveType: data['drivetrain']['drive_type'] ?? '',
      ),
      fuel: FuelEntity(
        fuelType: data['fuel']['fuel_type'] ?? '',
        secondaryFuelType: data['fuel']['secondary_fuel_type'] ?? '',
      ),
    );
  }
}
