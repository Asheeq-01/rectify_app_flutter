import 'package:flutter/foundation.dart';
import 'package:vehicle_sharing/models/vehicle.dart';
import 'package:vehicle_sharing/models/booking.dart';

class AppProvider extends ChangeNotifier {
  List<Vehicle> _vehicles = [];
  List<Booking> _bookings = [];
  List<String> _favoriteVehicleIds = [];
  String _selectedFilter = 'All';
  String _searchQuery = '';
  bool _isOwnerMode = false;

  List<Vehicle> get vehicles => _vehicles;
  List<Booking> get bookings => _bookings;
  List<String> get favoriteVehicleIds => _favoriteVehicleIds;
  List<Vehicle> get favoriteVehicles {
    return _vehicles.where((v) => _favoriteVehicleIds.contains(v.id)).toList();
  }
  String get selectedFilter => _selectedFilter;
  String get searchQuery => _searchQuery;
  bool get isOwnerMode => _isOwnerMode;

  bool isFavorite(String vehicleId) {
    return _favoriteVehicleIds.contains(vehicleId);
  }

  void toggleFavorite(String vehicleId) {
    if (_favoriteVehicleIds.contains(vehicleId)) {
      _favoriteVehicleIds.remove(vehicleId);
    } else {
      _favoriteVehicleIds.add(vehicleId);
    }
    notifyListeners();
  }

  List<Vehicle> get filteredVehicles {
    var filtered = _vehicles;

    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((v) =>
        v.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        v.make.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        v.model.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }

    if (_selectedFilter != 'All') {
      filtered = filtered.where((v) => v.type == _selectedFilter).toList();
    }

    return filtered;
  }

  List<Booking> get myBookings {
    return _bookings;
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  void toggleOwnerMode() {
    _isOwnerMode = !_isOwnerMode;
    notifyListeners();
  }

  void addVehicle(Vehicle vehicle) {
    _vehicles.add(vehicle);
    notifyListeners();
  }

  void addBooking(Booking booking) {
    _bookings.add(booking);
    notifyListeners();
  }

  void updateBookingStatus(String bookingId, BookingStatus status) {
    final index = _bookings.indexWhere((b) => b.id == bookingId);
    if (index != -1) {
      final booking = _bookings[index];
      _bookings[index] = Booking(
        id: booking.id,
        vehicleId: booking.vehicleId,
        vehicleName: booking.vehicleName,
        vehicleImage: booking.vehicleImage,
        renterId: booking.renterId,
        renterName: booking.renterName,
        ownerId: booking.ownerId,
        startDate: booking.startDate,
        endDate: booking.endDate,
        days: booking.days,
        totalPrice: booking.totalPrice,
        status: status,
        createdAt: booking.createdAt,
        notes: booking.notes,
      );
      notifyListeners();
    }
  }

  // Initialize with sample data
  void initializeSampleData() {
    _vehicles = [
      Vehicle(
        id: '1',
        name: 'Tesla Model 3',
        type: 'Car',
        make: 'Tesla',
        model: 'Model 3',
        year: 2023,
        pricePerDay: 89.99,
        rating: 4.8,
        reviewCount: 124,
        distance: 2.5,
        fuelType: 'Electric',
        mileage: 15000,
        seats: 5,
        transmission: 'Automatic',
        images: [
          'https://images.unsplash.com/photo-1560958089-b8a1929cea89?w=800',
          'https://images.unsplash.com/photo-1617788138017-80ad40651399?w=800',
        ],
        location: 'Downtown',
        latitude: 37.7749,
        longitude: -122.4194,
        ownerId: 'owner1',
        ownerName: 'John Smith',
        ownerAvatar: 'https://i.pravatar.cc/150?img=12',
        description: 'Premium electric sedan with autopilot. Perfect for city driving.',
        features: ['GPS', 'Bluetooth', 'Sunroof', 'Backup Camera'],
        isAvailable: true,
      ),
      Vehicle(
        id: '2',
        name: 'Honda CBR 600',
        type: 'Bike',
        make: 'Honda',
        model: 'CBR 600',
        year: 2022,
        pricePerDay: 45.99,
        rating: 4.6,
        reviewCount: 89,
        distance: 1.2,
        fuelType: 'Petrol',
        mileage: 8000,
        seats: 2,
        transmission: 'Manual',
        images: [
          'https://images.unsplash.com/photo-1558980664-1db506751c6a?w=800',
        ],
        location: 'Midtown',
        latitude: 37.7849,
        longitude: -122.4094,
        ownerId: 'owner2',
        ownerName: 'Sarah Johnson',
        ownerAvatar: 'https://i.pravatar.cc/150?img=47',
        description: 'Sporty motorcycle perfect for weekend rides.',
        features: ['ABS', 'LED Lights', 'Digital Display'],
        isAvailable: true,
      ),
      Vehicle(
        id: '3',
        name: 'BMW X5',
        type: 'Car',
        make: 'BMW',
        model: 'X5',
        year: 2023,
        pricePerDay: 129.99,
        rating: 4.9,
        reviewCount: 203,
        distance: 5.3,
        fuelType: 'Petrol',
        mileage: 12000,
        seats: 7,
        transmission: 'Automatic',
        images: [
          'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=800',
        ],
        location: 'Uptown',
        latitude: 37.7649,
        longitude: -122.4294,
        ownerId: 'owner3',
        ownerName: 'Michael Chen',
        ownerAvatar: 'https://i.pravatar.cc/150?img=33',
        description: 'Luxury SUV with all premium features. Great for family trips.',
        features: ['Leather Seats', 'Panoramic Roof', 'Premium Sound', '4WD'],
        isAvailable: true,
      ),
    ];
    notifyListeners();
  }
}

