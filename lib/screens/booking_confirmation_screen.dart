import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:vehicle_sharing/models/vehicle.dart';
import 'package:vehicle_sharing/models/booking.dart';
import 'package:vehicle_sharing/providers/app_provider.dart';
import 'package:vehicle_sharing/theme/app_theme.dart';

class BookingConfirmationScreen extends StatelessWidget {
  final Vehicle vehicle;
  final DateTime startDate;
  final DateTime endDate;
  final double totalPrice;

  const BookingConfirmationScreen({
    super.key,
    required this.vehicle,
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
  });

  @override
  Widget build(BuildContext context) {
    final days = endDate.difference(startDate).inDays;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Booking'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Success Icon
            Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppTheme.successGreen.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: AppTheme.successGreen,
                  size: 50,
                ),
              ),
            ),

            const SizedBox(height: 24),

            Center(
              child: Text(
                'Booking Confirmed!',
                style: Theme.of(context).textTheme.displayMedium,
              ),
            ),

            const SizedBox(height: 8),

            Center(
              child: Text(
                'Your booking request has been sent to the owner',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 32),

            // Booking Details Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Booking Details',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    _DetailRow(
                      icon: Icons.directions_car,
                      label: 'Vehicle',
                      value: vehicle.name,
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.calendar_today,
                      label: 'Dates',
                      value:
                          '${DateFormat('MMM d').format(startDate)} - ${DateFormat('MMM d, y').format(endDate)}',
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.access_time,
                      label: 'Duration',
                      value: '$days ${days == 1 ? 'day' : 'days'}',
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.attach_money,
                      label: 'Total Price',
                      value: '\$${totalPrice.toStringAsFixed(2)}',
                      isPrice: true,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Next Steps
            Text(
              'What\'s Next?',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _NextStepItem(
              icon: Icons.notifications,
              title: 'Wait for Approval',
              description: 'The owner will review and approve your booking',
            ),
            _NextStepItem(
              icon: Icons.chat,
              title: 'Chat with Owner',
              description: 'Communicate about pickup location and time',
            ),
            _NextStepItem(
              icon: Icons.directions_car,
              title: 'Pick Up Vehicle',
              description: 'Meet the owner and start your journey',
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: ElevatedButton(
            onPressed: () {
              // Create booking
              final provider = Provider.of<AppProvider>(context, listen: false);
              final booking = Booking(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                vehicleId: vehicle.id,
                vehicleName: vehicle.name,
                vehicleImage: vehicle.images.first,
                renterId: 'renter1',
                renterName: 'You',
                ownerId: vehicle.ownerId,
                startDate: startDate,
                endDate: endDate,
                days: days,
                totalPrice: totalPrice,
                status: BookingStatus.pending,
                createdAt: DateTime.now(),
              );
              provider.addBooking(booking);

              // Navigate back to home
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Done'),
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isPrice;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isPrice = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.primaryBlue, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: isPrice ? FontWeight.bold : FontWeight.normal,
                color: isPrice ? AppTheme.primaryBlue : null,
              ),
        ),
      ],
    );
  }
}

class _NextStepItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _NextStepItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppTheme.primaryBlue),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

