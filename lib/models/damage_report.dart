import 'package:flutter/material.dart';

class DamageReport {
  final String id;
  final String bookingId;
  final String vehicleId;
  final String reportedBy; // User ID
  final String? beforeImage;
  final String? afterImage;
  final String description;
  final DateTime reportedAt;
  final DamageStatus status;
  final double? estimatedCost;

  DamageReport({
    required this.id,
    required this.bookingId,
    required this.vehicleId,
    required this.reportedBy,
    this.beforeImage,
    this.afterImage,
    required this.description,
    required this.reportedAt,
    required this.status,
    this.estimatedCost,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bookingId': bookingId,
      'vehicleId': vehicleId,
      'reportedBy': reportedBy,
      'beforeImage': beforeImage,
      'afterImage': afterImage,
      'description': description,
      'reportedAt': reportedAt.toIso8601String(),
      'status': status.toString(),
      'estimatedCost': estimatedCost,
    };
  }

  factory DamageReport.fromJson(Map<String, dynamic> json) {
    return DamageReport(
      id: json['id'],
      bookingId: json['bookingId'],
      vehicleId: json['vehicleId'],
      reportedBy: json['reportedBy'],
      beforeImage: json['beforeImage'],
      afterImage: json['afterImage'],
      description: json['description'],
      reportedAt: DateTime.parse(json['reportedAt']),
      status: DamageStatus.values.firstWhere(
        (e) => e.toString() == json['status'],
        orElse: () => DamageStatus.pending,
      ),
      estimatedCost: json['estimatedCost']?.toDouble(),
    );
  }
}

enum DamageStatus {
  pending,
  underReview,
  approved,
  rejected,
  resolved,
}

extension DamageStatusExtension on DamageStatus {
  String get displayName {
    switch (this) {
      case DamageStatus.pending:
        return 'Pending';
      case DamageStatus.underReview:
        return 'Under Review';
      case DamageStatus.approved:
        return 'Approved';
      case DamageStatus.rejected:
        return 'Rejected';
      case DamageStatus.resolved:
        return 'Resolved';
    }
  }

  Color get color {
    switch (this) {
      case DamageStatus.pending:
        return Colors.orange;
      case DamageStatus.underReview:
        return Colors.blue;
      case DamageStatus.approved:
        return Colors.red;
      case DamageStatus.rejected:
        return Colors.green;
      case DamageStatus.resolved:
        return Colors.grey;
    }
  }
}

