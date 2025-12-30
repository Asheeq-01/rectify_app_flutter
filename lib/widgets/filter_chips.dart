import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vehicle_sharing/providers/app_provider.dart';
import 'package:vehicle_sharing/theme/app_theme.dart';

class FilterChips extends StatelessWidget {
  const FilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    final filters = ['All', 'Car', 'Bike', 'Price', 'Distance'];

    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        return SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: filters.length,
            itemBuilder: (context, index) {
              final filter = filters[index];
              final isSelected = provider.selectedFilter == filter;

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(filter),
                  selected: isSelected,
                  onSelected: (selected) {
                    provider.setFilter(filter);
                  },
                  selectedColor: AppTheme.primaryBlue,
                  checkmarkColor: Colors.white,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey[700],
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: isSelected
                        ? AppTheme.primaryBlue
                        : Colors.grey[300]!,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

