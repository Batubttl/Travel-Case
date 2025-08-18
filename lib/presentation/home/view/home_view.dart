import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/home_cubit.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../l10n/app_localizations.dart';
import '../widgets/travel_card.dart';
import '../widgets/travel_grid.dart';
import '../widgets/filter_dialog.dart';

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
                    AppLocalizations.of(context)?.discoverTravels ??
                        'Discover Travels',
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
                        onPressed: () =>
                            context.read<HomeCubit>().toggleViewMode(),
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
                  icon: const Icon(
                    Icons.filter_list,
                    color: AppColors.textPrimary,
                  ),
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
                        const Icon(
                          Icons.error_outline,
                          size: 64,
                          color: AppColors.error,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          state.message,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppColors.textSecondary),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () =>
                              context.read<HomeCubit>().loadTravels(),
                          child: Text(
                            AppLocalizations.of(context)?.tryAgain ??
                                'Try Again',
                          ),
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
                          const Icon(
                            Icons.search_off,
                            size: 64,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            AppLocalizations.of(context)?.noTravelsFound ??
                                'No travels found',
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
                        padding: const EdgeInsets.all(
                          AppConstants.defaultPadding,
                        ),
                        child: TextField(
                          onChanged: (query) =>
                              context.read<HomeCubit>().searchTravels(query),
                          decoration: InputDecoration(
                            hintText:
                                AppLocalizations.of(
                                  context,
                                )?.searchPlaceholder ??
                                'Search...',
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
                                        .toggleFavorite(
                                          state.travels[index].id,
                                        ),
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
    showDialog(
      context: context,
      builder: (context) => BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeSuccess) {
            return FilterDialog(
              countries: state.countries,
              regions: state.regions,
              categories: state.categories,
              onApplyFilters: (filters) {
                context.read<HomeCubit>().filterTravels(
                  minPrice: filters['minPrice'],
                  maxPrice: filters['maxPrice'],
                  minRating: filters['minRating'],
                  countries: filters['countries'],
                  regions: filters['regions'],
                  categories: filters['categories'],
                  startDate: filters['startDate'],
                  endDate: filters['endDate'],
                );
              },
              onClearFilters: () {
                context.read<HomeCubit>().clearFilters();
              },
            );
          }
          return const AlertDialog(
            content: Center(child: CircularProgressIndicator()),
          );
        },
      ),
    );
  }
}
