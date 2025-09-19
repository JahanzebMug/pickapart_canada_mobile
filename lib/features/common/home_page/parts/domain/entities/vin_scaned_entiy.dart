import 'package:equatable/equatable.dart';

class VinScanEntity extends Equatable {
  final String status;
  final IntroEntity intro;
  final BasicEntity basic;
  final EngineEntity engine;
  final ManufacturerEntity manufacturer;
  final TransmissionEntity transmission;
  final RestraintEntity restraint;
  final DimensionsEntity dimensions;
  final DrivetrainEntity drivetrain;
  final FuelEntity fuel;

  const VinScanEntity({
    required this.status,
    required this.intro,
    required this.basic,
    required this.engine,
    required this.manufacturer,
    required this.transmission,
    required this.restraint,
    required this.dimensions,
    required this.drivetrain,
    required this.fuel,
  });

  @override
  List<Object?> get props => [
        status,
        intro,
        basic,
        engine,
        manufacturer,
        transmission,
        restraint,
        dimensions,
        drivetrain,
        fuel,
      ];
}

class IntroEntity extends Equatable {
  final String vin;

  const IntroEntity({required this.vin});

  @override
  List<Object?> get props => [vin];
}

class BasicEntity extends Equatable {
  final String make;
  final String model;
  final String year;
  final String trim;
  final String bodyType;
  final String vehicleType;
  final String doors;
  final String vehicleSize;
  final String seatingCapacity;

  const BasicEntity({
    required this.make,
    required this.model,
    required this.year,
    required this.trim,
    required this.bodyType,
    required this.vehicleType,
    required this.doors,
    required this.vehicleSize,
    required this.seatingCapacity,
  });

  @override
  List<Object?> get props => [
        make,
        model,
        year,
        trim,
        bodyType,
        vehicleType,
        doors,
        vehicleSize,
        seatingCapacity,
      ];
}

class EngineEntity extends Equatable {
  final String cylinders;
  final String engineSize;
  final String engineDescription;
  final String engineCapacity;
  final String engineConfiguration;
  final String electrificationLevel;

  const EngineEntity({
    required this.cylinders,
    required this.engineSize,
    required this.engineDescription,
    required this.engineCapacity,
    required this.engineConfiguration,
    required this.electrificationLevel,
  });

  @override
  List<Object?> get props => [
        cylinders,
        engineSize,
        engineDescription,
        engineCapacity,
        engineConfiguration,
        electrificationLevel,
      ];
}

class ManufacturerEntity extends Equatable {
  final String manufacturer;
  final String region;
  final String country;
  final String plantCity;

  const ManufacturerEntity({
    required this.manufacturer,
    required this.region,
    required this.country,
    required this.plantCity,
  });

  @override
  List<Object?> get props => [manufacturer, region, country, plantCity];
}

class TransmissionEntity extends Equatable {
  final String transmissionStyle;

  const TransmissionEntity({required this.transmissionStyle});

  @override
  List<Object?> get props => [transmissionStyle];
}

class RestraintEntity extends Equatable {
  final String others;

  const RestraintEntity({required this.others});

  @override
  List<Object?> get props => [others];
}

class DimensionsEntity extends Equatable {
  final String gvwr;

  const DimensionsEntity({required this.gvwr});

  @override
  List<Object?> get props => [gvwr];
}

class DrivetrainEntity extends Equatable {
  final String driveType;

  const DrivetrainEntity({required this.driveType});

  @override
  List<Object?> get props => [driveType];
}

class FuelEntity extends Equatable {
  final String fuelType;
  final String secondaryFuelType;

  const FuelEntity({
    required this.fuelType,
    required this.secondaryFuelType,
  });

  @override
  List<Object?> get props => [fuelType, secondaryFuelType];
}
