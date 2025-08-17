import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/home_cubit.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_constants.dart';
import '../widgets/travel_card.dart';
import '../widgets/travel_grid.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Custom App Bar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 50, 16, 16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    AppStrings.discoverTravels,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                // View mode toggle
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeSuccess) {
                      return IconButton(
                        onPressed: () => context.read<HomeCubit>().toggleViewMode(),
                        icon: Icon(
                          state.viewMode == ViewMode.grid
                              ? Icons.view_list
                              : Icons.grid_view,
                          color: AppColors.textPrimary,
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
                // Filter button
                IconButton(
                  onPressed: () => _showFilterDialog(context),
                  icon: Icon(Icons.filter_list, color: AppColors.textPrimary),
                ),
              ],
            ),
          ),
          
          // Content
          Expanded(
            child: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is HomeError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error_outline, size: 64, color: AppColors.error),
                        const SizedBox(height: 16),
                        Text(
                          state.message,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => context.read<HomeCubit>().loadTravels(),
                          child: Text(AppStrings.tryAgain),
                        ),
                      ],
                    ),
                  );
                }

                if (state is HomeSuccess) {
                  if (state.travels.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 64,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            AppStrings.noTravelsFound,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    );
                  }

                  return Column(
                    children: [
                      // Search bar
                      Padding(
                        padding: const EdgeInsets.all(AppConstants.defaultPadding),
                        child: TextField(
                          onChanged: (query) =>
                              context.read<HomeCubit>().searchTravels(query),
                          decoration: InputDecoration(
                            hintText: AppStrings.searchPlaceholder,
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      // Travels list/grid
                      Expanded(
                        child: state.viewMode == ViewMode.grid
                            ? TravelGrid(travels: state.travels)
                            : ListView.builder(
                                padding: const EdgeInsets.all(
                                  AppConstants.defaultPadding,
                                ),
                                itemCount: state.travels.length,
                                itemBuilder: (context, index) {
                                  return TravelCard(
                                    travel: state.travels[index],
                                    onFavoriteToggle: () => context
                                        .read<HomeCubit>()
                                        .toggleFavorite(state.travels[index].id),
                                  );
                                },
                              ),
                      ),
                    ],
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog(BuildContext context) {
    showDialog(context: context, builder: (context) => _FilterDialog());
  }
}

class _FilterDialog extends StatefulWidget {
  @override
  State<_FilterDialog> createState() => _FilterDialogState();
}

class _FilterDialogState extends State<_FilterDialog> {
  double _minPrice = 0;
  double _maxPrice = 10000;
  double _minRating = 0;
  final List<String> _selectedCountries = [];
  final List<String> _selectedRegions = [];
  final List<String> _selectedCategories = [];
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is! HomeSuccess) {
          return const AlertDialog(
            content: Center(child: CircularProgressIndicator()),
          );
        }

        return AlertDialog(
          title: Text(AppStrings.filter),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Fiyat Filtresi
                Text(
                  AppStrings.filterByPrice,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                RangeSlider(
                  values: RangeValues(_minPrice, _maxPrice),
                  min: 0,
                  max: 10000,
                  divisions: 100,
                  labels: RangeLabels(
                    '${_minPrice.toInt()}₺',
                    '${_maxPrice.toInt()}₺',
                  ),
                  onChanged: (values) {
                    setState(() {
                      _minPrice = values.start;
                      _maxPrice = values.end;
                    });
                  },
                ),
                const SizedBox(height: 16),

                // Rating Filtresi
                Text(
                  AppStrings.filterByRating,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Slider(
                  value: _minRating,
                  min: 0,
                  max: 5,
                  divisions: 10,
                  label: _minRating.toStringAsFixed(1),
                  onChanged: (value) {
                    setState(() {
                      _minRating = value;
                    });
                  },
                ),
                const SizedBox(height: 16),

                // Ülke Filtresi
                Text(
                  'Ülke',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: state.countries.map((country) {
                    final isSelected = _selectedCountries.contains(country);
                    return FilterChip(
                      label: Text(country),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedCountries.add(country);
                          } else {
                            _selectedCountries.remove(country);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),

                // Bölge Filtresi
                Text(
                  'Bölge',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: state.regions.map((region) {
                    final isSelected = _selectedRegions.contains(region);
                    return FilterChip(
                      label: Text(region),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedRegions.add(region);
                          } else {
                            _selectedRegions.remove(region);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),

                // Kategori Filtresi
                Text(
                  'Kategori',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: state.categories.map((category) {
                    final isSelected = _selectedCategories.contains(category);
                    return FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedCategories.add(category);
                          } else {
                            _selectedCategories.remove(category);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),

                // Tarih Filtresi
                Text(
                  'Tarih Aralığı',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(
                              const Duration(days: 365),
                            ),
                          );
                          if (date != null) {
                            setState(() {
                              _startDate = date;
                            });
                          }
                        },
                        icon: const Icon(Icons.calendar_today),
                        label: Text(
                          _startDate?.toString().split(' ')[0] ?? 'Başlangıç',
                        ),
                      ),
                    ),
                    const Text(' - '),
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(
                              const Duration(days: 365),
                            ),
                          );
                          if (date != null) {
                            setState(() {
                              _endDate = date;
                            });
                          }
                        },
                        icon: const Icon(Icons.calendar_today),
                        label: Text(
                          _endDate?.toString().split(' ')[0] ?? 'Bitiş',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  _minPrice = 0;
                  _maxPrice = 10000;
                  _minRating = 0;
                  _selectedCountries.clear();
                  _selectedRegions.clear();
                  _selectedCategories.clear();
                  _startDate = null;
                  _endDate = null;
                });
              },
              child: Text(AppStrings.clearFilters),
            ),
            ElevatedButton(
              onPressed: () {
                context.read<HomeCubit>().filterTravels(
                  minPrice: _minPrice,
                  maxPrice: _maxPrice,
                  minRating: _minRating,
                  countries: _selectedCountries.isNotEmpty
                      ? _selectedCountries
                      : null,
                  regions: _selectedRegions.isNotEmpty
                      ? _selectedRegions
                      : null,
                  categories: _selectedCategories.isNotEmpty
                      ? _selectedCategories
                      : null,
                  startDate: _startDate,
                  endDate: _endDate,
                );
                Navigator.pop(context);
              },
              child: Text(AppStrings.applyFilters),
            ),
          ],
        );
      },
    );
  }
}
