import 'package:badry_flutter_app/features/driver_client_map/data/model/place_autocomplete_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_cubit.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';

import 'package:flutter_screenutil/flutter_screenutil.dart'; // For Debouncer

// Helper class for debouncing search input
class Debouncer {
  final int milliseconds;
  Timer? _timer;

  Debouncer({required this.milliseconds});

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  void dispose() {
    _timer?.cancel();
  }
}

class SearchModalBottomSheet extends StatefulWidget {
  const SearchModalBottomSheet({super.key});

  @override
  State<SearchModalBottomSheet> createState() => _SearchModalBottomSheetState();
}

class _SearchModalBottomSheetState extends State<SearchModalBottomSheet> {
  final _searchController = TextEditingController();
  final _debouncer = Debouncer(milliseconds: 500);

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      _debouncer.run(() {
        final query = _searchController.text;
        // Trigger search via Cubit
        context.read<MapCubit>().searchPlaces(query);
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use BlocBuilder to react to search results and loading state from MapCubit
    return BlocBuilder<MapCubit, MapState>(
      builder: (context, state) {
        List<PlacePrediction> suggestions = [];
        bool isSearching = false;
        String hintText = "موقع البحث..."; // Default hint

        // Extract relevant data from the current state
        state.mapOrNull(
          sourceSelected: (s) {
            suggestions = s.searchResults;
            isSearching = s.isSearching;
            hintText = "ابحث عن نقطة الانطلاق";
          },
          selectingDestination: (s) {
            suggestions = s.searchResults;
            isSearching = s.isSearching;
            hintText = "ابحث عن نقطة الوصول";
          },
          // Handle other states if search is possible there
        );

        return Container(
          // Make it take up a significant portion of the screen height
          padding: const EdgeInsets.all(20.0),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.0),
              topRight: Radius.circular(20.0),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Input Field (within the modal)
              TextField(
                controller: _searchController,
                autofocus: true, // Focus when modal opens
                decoration: InputDecoration(
                  hintText: hintText,
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, color: Colors.grey),
                          onPressed: () {
                            _searchController.clear();
                            // Optionally trigger cubit to clear results
                            context.read<MapCubit>().searchPlaces('');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.grey[100],
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 15.h, horizontal: 20.w),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: BorderSide(
                        color: Theme.of(context).primaryColor, width: 1.5.w),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Loading indicator or Suggestions List
              if (isSearching)
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (suggestions.isNotEmpty)
                Expanded(
                  child: ListView.builder(
                    itemCount: suggestions.length,
                    itemBuilder: (context, index) {
                      final suggestion = suggestions[index];
                      return ListTile(
                        leading:
                            const Icon(Icons.location_pin, color: Colors.grey),
                        title: Text(suggestion.description),
                        onTap: () {
                          // Trigger Cubit to select this place
                          context.read<MapCubit>().selectPlace(suggestion);
                          Navigator.pop(
                              context); // Close this modal bottom sheet
                        },
                      );
                    },
                  ),
                )
              else if (_searchController.text.isNotEmpty && !isSearching)
                const Expanded(
                  child: Center(child: Text('No results found.')),
                )
              else // Initial state or empty query
                const Expanded(
                  child: Center(child: Text('Enter an address or place name.')),
                ),
            ],
          ),
        );
      },
    );
  }
}
