class Vehicle {
  final String id;
  final String name;
  final String type; // Car, Bike, etc.
  final String make;
  final String model;
  final int year;
  final double pricePerDay;
  final double rating;
  final int reviewCount;
  final double distance; // in km
  final String fuelType;
  final int mileage;
  final int seats;
  final String transmission;
  final List<String> images;
  final String location;
  final double? latitude;
  final double? longitude;
  final String ownerId;
  final String ownerName;
  final String ownerAvatar;
  final String description;
  final List<String> features;
  final bool isAvailable;

  Vehicle({
    required this.id,
    required this.name,
    required this.type,
    required this.make,
    required this.model,
    required this.year,
    required this.pricePerDay,
    required this.rating,
    required this.reviewCount,
    required this.distance,
    required this.fuelType,
    required this.mileage,
    required this.seats,
    required this.transmission,
    required this.images,
    required this.location,
    this.latitude,
    this.longitude,
    required this.ownerId,
    required this.ownerName,
    required this.ownerAvatar,
    required this.description,
    required this.features,
    this.isAvailable = true,
  });
}

