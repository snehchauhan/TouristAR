class Landmark {
  final int? id;
  final String name;
  final String city;
  final String country;
  final String description;
  final String historicalFact;
  final String imageUrl;
  final double latitude;
  final double longitude;
  final double rating;
  final int reviewCount;
  final String category;
  final String navigationInfo;
  final List<Review> reviews;
  final bool isFavorite;

  Landmark({
    this.id,
    required this.name,
    required this.city,
    required this.country,
    required this.description,
    required this.historicalFact,
    required this.imageUrl,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.reviewCount,
    required this.category,
    required this.navigationInfo,
    this.reviews = const [],
    this.isFavorite = false,
  });

  factory Landmark.fromJson(Map<String, dynamic> json) {
    return Landmark(
      id: json['id'],
      name: json['name'] ?? '',
      city: json['city'] ?? '',
      country: json['country'] ?? '',
      description: json['description'] ?? '',
      historicalFact: json['historical_fact'] ?? '',
      imageUrl: json['image_url'] ?? '',
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
      rating: (json['rating'] ?? 0.0).toDouble(),
      reviewCount: json['review_count'] ?? 0,
      category: json['category'] ?? '',
      navigationInfo: json['navigation_info'] ?? '',
      reviews: (json['reviews'] as List<dynamic>? ?? [])
          .map((r) => Review.fromJson(r))
          .toList(),
      isFavorite: json['is_favorite'] == 1 || json['is_favorite'] == true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'city': city,
      'country': country,
      'description': description,
      'historical_fact': historicalFact,
      'image_url': imageUrl,
      'latitude': latitude,
      'longitude': longitude,
      'rating': rating,
      'review_count': reviewCount,
      'category': category,
      'navigation_info': navigationInfo,
      'is_favorite': isFavorite ? 1 : 0,
    };
  }

  Landmark copyWith({
    int? id,
    String? name,
    String? city,
    String? country,
    String? description,
    String? historicalFact,
    String? imageUrl,
    double? latitude,
    double? longitude,
    double? rating,
    int? reviewCount,
    String? category,
    String? navigationInfo,
    List<Review>? reviews,
    bool? isFavorite,
  }) {
    return Landmark(
      id: id ?? this.id,
      name: name ?? this.name,
      city: city ?? this.city,
      country: country ?? this.country,
      description: description ?? this.description,
      historicalFact: historicalFact ?? this.historicalFact,
      imageUrl: imageUrl ?? this.imageUrl,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      category: category ?? this.category,
      navigationInfo: navigationInfo ?? this.navigationInfo,
      reviews: reviews ?? this.reviews,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

class Review {
  final int? id;
  final int landmarkId;
  final String userName;
  final String userAvatar;
  final double rating;
  final String comment;
  final String date;

  Review({
    this.id,
    required this.landmarkId,
    required this.userName,
    required this.userAvatar,
    required this.rating,
    required this.comment,
    required this.date,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'],
      landmarkId: json['landmark_id'] ?? 0,
      userName: json['user_name'] ?? '',
      userAvatar: json['user_avatar'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      comment: json['comment'] ?? '',
      date: json['date'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'landmark_id': landmarkId,
      'user_name': userName,
      'user_avatar': userAvatar,
      'rating': rating,
      'comment': comment,
      'date': date,
    };
  }
}