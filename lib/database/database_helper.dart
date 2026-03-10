import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/landmark.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('touristar.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE landmarks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        city TEXT NOT NULL,
        country TEXT NOT NULL,
        description TEXT NOT NULL,
        historical_fact TEXT NOT NULL,
        image_url TEXT NOT NULL,
        latitude REAL NOT NULL,
        longitude REAL NOT NULL,
        rating REAL NOT NULL,
        review_count INTEGER NOT NULL,
        category TEXT NOT NULL,
        navigation_info TEXT NOT NULL,
        is_favorite INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE reviews (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        landmark_id INTEGER NOT NULL,
        user_name TEXT NOT NULL,
        user_avatar TEXT NOT NULL,
        rating REAL NOT NULL,
        comment TEXT NOT NULL,
        date TEXT NOT NULL,
        FOREIGN KEY (landmark_id) REFERENCES landmarks (id)
      )
    ''');
  }

  Future<int> insertLandmark(Landmark landmark) async {
    final db = await database;
    final id = await db.insert('landmarks', landmark.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
    for (final review in landmark.reviews) {
      await insertReview(review.copyWith(landmarkId: id));
    }
    return id;
  }

  Future<List<Landmark>> getAllLandmarks() async {
    final db = await database;
    final landmarkMaps = await db.query('landmarks');
    final List<Landmark> landmarks = [];
    for (final map in landmarkMaps) {
      final reviews = await getReviewsForLandmark(map['id'] as int);
      landmarks.add(Landmark.fromJson(
          {...map, 'reviews': reviews.map((r) => r.toMap()).toList()}));
    }
    return landmarks;
  }

  Future<List<Landmark>> getFavoriteLandmarks() async {
    final db = await database;
    final maps =
    await db.query('landmarks', where: 'is_favorite = ?', whereArgs: [1]);
    final List<Landmark> landmarks = [];
    for (final map in maps) {
      final reviews = await getReviewsForLandmark(map['id'] as int);
      landmarks.add(Landmark.fromJson(
          {...map, 'reviews': reviews.map((r) => r.toMap()).toList()}));
    }
    return landmarks;
  }

  Future<int> updateFavorite(int id, bool isFavorite) async {
    final db = await database;
    return await db.update('landmarks', {'is_favorite': isFavorite ? 1 : 0},
        where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearAndReinsert(List<Landmark> landmarks) async {
    final db = await database;
    await db.delete('reviews');
    await db.delete('landmarks');
    for (final landmark in landmarks) {
      await insertLandmark(landmark);
    }
  }

  Future<int> insertReview(Review review) async {
    final db = await database;
    return await db.insert('reviews', review.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Review>> getReviewsForLandmark(int landmarkId) async {
    final db = await database;
    final maps = await db.query('reviews',
        where: 'landmark_id = ?', whereArgs: [landmarkId]);
    return maps.map((m) => Review.fromJson(m)).toList();
  }
}

extension ReviewCopyWith on Review {
  Review copyWith({
    int? id,
    int? landmarkId,
    String? userName,
    String? userAvatar,
    double? rating,
    String? comment,
    String? date,
  }) {
    return Review(
      id: id ?? this.id,
      landmarkId: landmarkId ?? this.landmarkId,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      date: date ?? this.date,
    );
  }
}
