import 'package:flutter/material.dart';

class Booking {
  final String id;
  final String vehicleId;
  final String vehicleName;
  final String vehicleImage;
  final String renterId;
  final String renterName;
  final String ownerId;
  final DateTime startDate;
  final DateTime endDate;
  final int days;
  final double totalPrice;
  final BookingStatus status;
  final DateTime createdAt;
  final String? notes;

  Booking({
    required this.id,
    required this.vehicleId,
    required this.vehicleName,
    required this.vehicleImage,
    required this.renterId,
    required this.renterName,
    required this.ownerId,
    required this.startDate,
    required this.endDate,
    required this.days,
    required this.totalPrice,
    required this.status,
    required this.createdAt,
    this.notes,
  });
}

enum BookingStatus {
  pending,
  approved,
  rejected,
  completed,
  cancelled,
}

extension BookingStatusExtension on BookingStatus {
  String get displayName {
    switch (this) {
      case BookingStatus.pending:
        return 'Pending';
      case BookingStatus.approved:
        return 'Approved';
      case BookingStatus.rejected:
        return 'Rejected';
      case BookingStatus.completed:
        return 'Completed';
      case BookingStatus.cancelled:
        return 'Cancelled';
    }
  }

  Color get color {
    switch (this) {
      case BookingStatus.pending:
        return Colors.orange;
      case BookingStatus.approved:
        return Colors.green;
      case BookingStatus.rejected:
        return Colors.red;
      case BookingStatus.completed:
        return Colors.blue;
      case BookingStatus.cancelled:
        return Colors.grey;
    }
  }
}

