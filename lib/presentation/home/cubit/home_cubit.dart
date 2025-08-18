import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../data/models/travel_model.dart';
import '../../../data/services/travel_service.dart';

// View Modes
enum ViewMode { list, grid }

// States
abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final List<TravelModel> travels;
  final ViewMode viewMode;
  final List<String> favorites;
  final List<String> countries;
  final List<String> regions;
  final List<String> categories;

  const HomeSuccess({
    required this.travels,
    this.viewMode = ViewMode.list,
    this.favorites = const [],
    this.countries = const [],
    this.regions = const [],
    this.categories = const [],
  });

  @override
  List<Object?> get props => [
    travels,
    viewMode,
    favorites,
    countries,
    regions,
    categories,
  ];

  HomeSuccess copyWith({
    List<TravelModel>? travels,
    ViewMode? viewMode,
    List<String>? favorites,
    List<String>? countries,
    List<String>? regions,
    List<String>? categories,
  }) {
    return HomeSuccess(
      travels: travels ?? this.travels,
      viewMode: viewMode ?? this.viewMode,
      favorites: favorites ?? this.favorites,
      countries: countries ?? this.countries,
      regions: regions ?? this.regions,
      categories: categories ?? this.categories,
    );
  }
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}

// Cubit
@injectable
class HomeCubit extends Cubit<HomeState> {
  final TravelService _travelService;
  List<TravelModel> _allTravels = [];
  List<String> _favorites = [];
  List<String> _countries = [];
  List<String> _regions = [];
  List<String> _categories = [];

  HomeCubit(this._travelService) : super(HomeInitial());

  Future<void> loadTravels() async {
    try {
      emit(HomeLoading());

      // Tüm verileri paralel olarak yükle
      final futures = await Future.wait([
        _travelService.getTravels(),
        _travelService.getCountries(),
        _travelService.getRegions(),
        _travelService.getCategories(),
      ]);

      _allTravels = futures[0] as List<TravelModel>;
      _countries = futures[1] as List<String>;
      _regions = futures[2] as List<String>;
      _categories = futures[3] as List<String>;

      emit(
        HomeSuccess(
          travels: _allTravels,
          viewMode: ViewMode.list,
          favorites: _favorites,
          countries: _countries,
          regions: _regions,
          categories: _categories,
        ),
      );
    } catch (e) {
      emit(HomeError('Seyahatler yüklenirken hata oluştu: $e'));
    }
  }

  void searchTravels(String query) async {
    if (query.isEmpty) {
      emit(
        HomeSuccess(
          travels: _allTravels,
          viewMode: (state as HomeSuccess).viewMode,
          favorites: _favorites,
          countries: _countries,
          regions: _regions,
          categories: _categories,
        ),
      );
      return;
    }

    try {
      final filteredTravels = await _travelService.searchTravels(query);
      emit(
        HomeSuccess(
          travels: filteredTravels,
          viewMode: (state as HomeSuccess).viewMode,
          favorites: _favorites,
          countries: _countries,
          regions: _regions,
          categories: _categories,
        ),
      );
    } catch (e) {
      emit(HomeError('Arama yapılırken hata oluştu: $e'));
    }
  }

  void filterTravels({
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
      final filteredTravels = await _travelService.filterTravels(
        minPrice: minPrice,
        maxPrice: maxPrice,
        minRating: minRating,
        countries: countries,
        regions: regions,
        categories: categories,
        startDate: startDate,
        endDate: endDate,
        tags: tags,
      );

      emit(
        HomeSuccess(
          travels: filteredTravels,
          viewMode: (state as HomeSuccess).viewMode,
          favorites: _favorites,
          countries: _countries,
          regions: _regions,
          categories: _categories,
        ),
      );
    } catch (e) {
      emit(HomeError('Filtreleme yapılırken hata oluştu: $e'));
    }
  }

  void toggleViewMode() {
    if (state is HomeSuccess) {
      final currentState = state as HomeSuccess;
      final newViewMode = currentState.viewMode == ViewMode.list
          ? ViewMode.grid
          : ViewMode.list;

      emit(currentState.copyWith(viewMode: newViewMode));
    }
  }

  void toggleFavorite(String travelId) {
    if (state is HomeSuccess) {
      final currentState = state as HomeSuccess;
      final newFavorites = List<String>.from(_favorites);

      if (newFavorites.contains(travelId)) {
        newFavorites.remove(travelId);
      } else {
        newFavorites.add(travelId);
      }

      _favorites = newFavorites;

      // Update travels with favorite status
      final updatedTravels = currentState.travels.map((travel) {
        return travel.copyWith(isFavorite: newFavorites.contains(travel.id));
      }).toList();

             emit(
         currentState.copyWith(travels: updatedTravels, favorites: newFavorites),
       );
     }
   }

   void clearFilters() {
     if (state is HomeSuccess) {
       final currentState = state as HomeSuccess;
       emit(HomeSuccess(
         travels: _allTravels,
         viewMode: currentState.viewMode,
         favorites: _favorites,
         countries: _countries,
         regions: _regions,
         categories: _categories,
       ));
     }
   }
}
