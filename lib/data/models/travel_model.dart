class TravelModel {
  final String id;
  final String title;
  final String country;
  final String region;
  final String startDate;
  final String endDate;
  final String category;
  final String description;
  final String imageUrl;
  final String location;
  final double price;
  final double rating;
  final int reviewCount;
  final List<String> tags;
  final bool isFavorite;

  // Default image path
  static const String defaultImagePath = 'assets/images/travel_default.jpg';

  TravelModel({
    required this.id,
    required this.title,
    required this.country,
    required this.region,
    required this.startDate,
    required this.endDate,
    required this.category,
    required this.description,
    this.imageUrl = '',
    this.location = '',
    this.price = 0.0,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.tags = const [],
    this.isFavorite = false,
  });

  factory TravelModel.fromJson(Map<String, dynamic> json) {
    return TravelModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      country: json['country'] ?? '',
      region: json['region'] ?? '',
      startDate: json['startDate'] ?? '',
      endDate: json['endDate'] ?? '',
      category: json['category'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? defaultImagePath, // Default image kullan
      location: json['location'] ?? json['region'] ?? '', // region'u location olarak kullan
      price: (json['price'] ?? 0.0).toDouble(),
      rating: (json['rating'] ?? 0.0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      tags: List<String>.from(json['tags'] ?? []),
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'country': country,
      'region': region,
      'startDate': startDate,
      'endDate': endDate,
      'category': category,
      'description': description,
      'imageUrl': imageUrl,
      'location': location,
      'price': price,
      'rating': rating,
      'reviewCount': reviewCount,
      'tags': tags,
      'isFavorite': isFavorite,
    };
  }

  TravelModel copyWith({
    String? id,
    String? title,
    String? country,
    String? region,
    String? startDate,
    String? endDate,
    String? category,
    String? description,
    String? imageUrl,
    String? location,
    double? price,
    double? rating,
    int? reviewCount,
    List<String>? tags,
    bool? isFavorite,
  }) {
    return TravelModel(
      id: id ?? this.id,
      title: title ?? this.title,
      country: country ?? this.country,
      region: region ?? this.region,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      category: category ?? this.category,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      location: location ?? this.location,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      tags: tags ?? this.tags,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TravelModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
