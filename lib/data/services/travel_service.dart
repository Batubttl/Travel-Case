import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import '../models/travel_model.dart';

@injectable
class TravelService {
  static const String _jsonPath = 'assets/data/travels.json';

  Future<List<TravelModel>> getTravels() async {
    try {
      // JSON dosyasını assets'ten oku
      final String response = await rootBundle.loadString(_jsonPath);
      final List<dynamic> jsonData = json.decode(response);

      // JSON verilerini TravelModel listesine dönüştür
      return jsonData.map((json) => TravelModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Seyahat verileri yüklenirken hata oluştu: $e');
    }
  }

  Future<List<TravelModel>> searchTravels(String query) async {
    try {
      final List<TravelModel> allTravels = await getTravels();

      return allTravels.where((travel) {
        final String searchQuery = query.toLowerCase();
        return travel.title.toLowerCase().contains(searchQuery) ||
            travel.description.toLowerCase().contains(searchQuery) ||
            travel.location.toLowerCase().contains(searchQuery) ||
            travel.country.toLowerCase().contains(searchQuery) ||
            travel.region.toLowerCase().contains(searchQuery) ||
            travel.category.toLowerCase().contains(searchQuery) ||
            travel.tags.any((tag) => tag.toLowerCase().contains(searchQuery));
      }).toList();
    } catch (e) {
      throw Exception('Arama yapılırken hata oluştu: $e');
    }
  }

  Future<List<TravelModel>> filterTravels({
    double? minPrice,
    double? maxPrice,
    double? minRating,
    List<String>? countries,
    List<String>? regions,
    List<String>? categories,
    DateTime? startDate,
    DateTime? endDate,
    List<String>? tags,
  }) async {
    try {
      final List<TravelModel> allTravels = await getTravels();

      return allTravels.where((travel) {
        // Fiyat filtresi
        if (minPrice != null && travel.price < minPrice) return false;
        if (maxPrice != null && travel.price > maxPrice) return false;

        // Rating filtresi
        if (minRating != null && travel.rating < minRating) return false;

        // Ülke filtresi
        if (countries != null && countries.isNotEmpty) {
          if (!countries.contains(travel.country)) return false;
        }

        // Bölge filtresi
        if (regions != null && regions.isNotEmpty) {
          if (!regions.contains(travel.region)) return false;
        }

        // Kategori filtresi
        if (categories != null && categories.isNotEmpty) {
          if (!categories.contains(travel.category)) return false;
        }

        // Tarih aralığı filtresi
        if (startDate != null) {
          final travelStartDate = DateTime.tryParse(travel.startDate);
          if (travelStartDate != null && travelStartDate.isBefore(startDate)) {
            return false;
          }
        }

        if (endDate != null) {
          final travelEndDate = DateTime.tryParse(travel.endDate);
          if (travelEndDate != null && travelEndDate.isAfter(endDate)) {
            return false;
          }
        }

        // Tag filtresi
        if (tags != null && tags.isNotEmpty) {
          if (!travel.tags.any((tag) => tags.contains(tag))) return false;
        }

        return true;
      }).toList();
    } catch (e) {
      throw Exception('Filtreleme yapılırken hata oluştu: $e');
    }
  }

  // Benzersiz ülkeleri getir
  Future<List<String>> getCountries() async {
    try {
      final List<TravelModel> allTravels = await getTravels();
      final Set<String> countries = allTravels.map((t) => t.country).toSet();
      return countries.toList()..sort();
    } catch (e) {
      throw Exception('Ülkeler yüklenirken hata oluştu: $e');
    }
  }

  // Benzersiz bölgeleri getir
  Future<List<String>> getRegions() async {
    try {
      final List<TravelModel> allTravels = await getTravels();
      final Set<String> regions = allTravels.map((t) => t.region).toSet();
      return regions.toList()..sort();
    } catch (e) {
      throw Exception('Bölgeler yüklenirken hata oluştu: $e');
    }
  }

  // Benzersiz kategorileri getir
  Future<List<String>> getCategories() async {
    try {
      final List<TravelModel> allTravels = await getTravels();
      final Set<String> categories = allTravels.map((t) => t.category).toSet();
      return categories.toList()..sort();
    } catch (e) {
      throw Exception('Kategoriler yüklenirken hata oluştu: $e');
    }
  }
}
