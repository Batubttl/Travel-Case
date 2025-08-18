import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';

class FilterDialog extends StatefulWidget {
  final List<String> countries;
  final List<String> regions;
  final List<String> categories;
  final Function(Map<String, dynamic>) onApplyFilters;
  final VoidCallback onClearFilters;

  const FilterDialog({
    super.key,
    required this.countries,
    required this.regions,
    required this.categories,
    required this.onApplyFilters,
    required this.onClearFilters,
  });

  @override
  State<FilterDialog> createState() => _FilterDialogState();
}

class _FilterDialogState extends State<FilterDialog> {
  double _minPrice = 0;
  double _maxPrice = 10000;
  double _minRating = 0;
  final Set<String> _selectedCountries = {};
  final Set<String> _selectedRegions = {};
  final Set<String> _selectedCategories = {};
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(AppLocalizations.of(context)?.filter ?? 'Filter'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fiyat Filtresi
            _buildPriceFilter(),
            const SizedBox(height: 16),

            // Rating Filtresi
            _buildRatingFilter(),
            const SizedBox(height: 16),

            // Ülke Filtresi
            _buildCountryFilter(),
            const SizedBox(height: 16),

            // Bölge Filtresi
            _buildRegionFilter(),
            const SizedBox(height: 16),

            // Kategori Filtresi
            _buildCategoryFilter(),
            const SizedBox(height: 16),

            // Tarih Filtresi
            _buildDateFilter(),
          ],
        ),
      ),
      actions: [_buildFilterActions()],
    );
  }

  // Fiyat Filtresi Widget'ı
  Widget _buildPriceFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)?.priceRange ?? 'Price Range',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        RangeSlider(
          values: RangeValues(_minPrice, _maxPrice),
          min: 0,
          max: 10000,
          divisions: 100,
          labels: RangeLabels('${_minPrice.toInt()}₺', '${_maxPrice.toInt()}₺'),
          onChanged: (values) {
            setState(() {
              _minPrice = values.start;
              _maxPrice = values.end;
            });
          },
        ),
      ],
    );
  }

  // Rating Filtresi Widget'ı
  Widget _buildRatingFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)?.ratingRange ?? 'Rating Range',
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
      ],
    );
  }

  // Ülke Filtresi Widget'ı
  Widget _buildCountryFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)?.selectCountry ?? 'Select Country',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: widget.countries.map((country) {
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
      ],
    );
  }

  // Bölge Filtresi Widget'ı
  Widget _buildRegionFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)?.selectRegion ?? 'Select Region',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: widget.regions.map((region) {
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
      ],
    );
  }

  // Kategori Filtresi Widget'ı
  Widget _buildCategoryFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)?.selectCategory ?? 'Select Category',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: widget.categories.map((category) {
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
      ],
    );
  }

  // Tarih Filtresi Widget'ı
  Widget _buildDateFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)?.dateRange ?? 'Date Range',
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
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  if (date != null) {
                    setState(() {
                      _startDate = date;
                    });
                  }
                },
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  _startDate?.toString().split(' ')[0] ??
                      (AppLocalizations.of(context)?.startDate ?? 'Start Date'),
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
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  if (date != null) {
                    setState(() {
                      _endDate = date;
                    });
                  }
                },
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  _endDate?.toString().split(' ')[0] ??
                      (AppLocalizations.of(context)?.endDate ?? 'End Date'),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Filtre Aksiyonları Widget'ı
  Widget _buildFilterActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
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
            widget.onClearFilters();
            Navigator.pop(context);
          },
          child: Text(
            AppLocalizations.of(context)?.clearFilters ?? 'Clear Filters',
          ),
        ),
        ElevatedButton(
          onPressed: () {
            final filters = {
              'minPrice': _minPrice,
              'maxPrice': _maxPrice,
              'minRating': _minRating,
              'countries': _selectedCountries.toList(),
              'regions': _selectedRegions.toList(),
              'categories': _selectedCategories.toList(),
              'startDate': _startDate,
              'endDate': _endDate,
            };
            widget.onApplyFilters(filters);
            Navigator.pop(context);
          },
          child: Text(
            AppLocalizations.of(context)?.applyFilters ?? 'Apply Filters',
          ),
        ),
      ],
    );
  }
}
