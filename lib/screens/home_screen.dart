import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vehicle_sharing/providers/app_provider.dart';
import 'package:vehicle_sharing/screens/vehicle_detail_screen.dart';
import 'package:vehicle_sharing/screens/map_view_screen.dart';
import 'package:vehicle_sharing/widgets/vehicle_card.dart';
import 'package:vehicle_sharing/widgets/search_bar_widget.dart';
import 'package:vehicle_sharing/widgets/filter_chips.dart';
import 'package:vehicle_sharing/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AppProvider>(context, listen: false).initializeSampleData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Rentify'),
        actions: [
          IconButton(
            icon: const Icon(Icons.map_outlined),
            onPressed: () {
              final appProvider = Provider.of<AppProvider>(context, listen: false);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MapViewScreen(
                    vehicles: appProvider.filteredVehicles,
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchBarWidget(
              onChanged: (query) {
                Provider.of<AppProvider>(context, listen: false)
                    .setSearchQuery(query);
              },
            ),
          ),

          // Filter Chips
          const FilterChips(),

          // Vehicle List
          Expanded(
            child: Consumer<AppProvider>(
              builder: (context, provider, child) {
                final vehicles = provider.filteredVehicles;

                if (vehicles.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No vehicles found',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: vehicles.length,
                  itemBuilder: (context, index) {
                    final vehicle = vehicles[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: VehicleCard(
                        vehicle: vehicle,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => VehicleDetailScreen(
                                vehicle: vehicle,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

