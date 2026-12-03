
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();

  static final DatabaseHelper instance =
      DatabaseHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  // Initialize database
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'weatherly.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
    );
  }

  // Create all tables
  Future<void> _createDatabase(
    Database db,
    int version,
  ) async {

    await db.execute('''
      CREATE TABLE weather_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        city TEXT NOT NULL,
        temperature REAL,
        feels_like REAL,
        condition TEXT,
        humidity INTEGER,
        wind_speed REAL,
        fetched_at TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE favorite_cities (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        city TEXT NOT NULL UNIQUE,
        country TEXT,
        added_at TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE search_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        city TEXT NOT NULL,
        searched_at TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE weather_cache (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        city TEXT NOT NULL UNIQUE,
        temperature REAL,
        feels_like REAL,
        condition TEXT,
        humidity INTEGER,
        wind_speed REAL,
        updated_at TEXT
      )
    ''');
  }

  // Save weather history and update offline cache
  Future<void> saveWeather(
    Map<String, dynamic> weather,
  ) async {
    final db = await database;

    final now = DateTime.now().toIso8601String();

    final data = {
      'city': weather['city'],
      'temperature': weather['temperature'],
      'feels_like': weather['feels_like'],
      'condition': weather['condition'],
      'humidity': weather['humidity'],
      'wind_speed': weather['wind_speed'],
    };

    await db.transaction((txn) async {
      await txn.insert(
        'weather_history',
        {
          ...data,
          'fetched_at': now,
        },
      );

      await txn.insert(
        'weather_cache',
        {
          ...data,
          'updated_at': now,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });
  }

  // Get latest cached weather for offline use
  Future<Map<String, dynamic>?> getCachedWeather(
    String city,
  ) async {
    final db = await database;

    final result = await db.query(
      'weather_cache',
      where: 'city = ?',
      whereArgs: [city],
      limit: 1,
    );

    if (result.isEmpty) return null;

    return result.first;
  }

  // Get all weather history
  Future<List<Map<String, dynamic>>> getWeatherHistory() async {
    final db = await database;

    return await db.query(
      'weather_history',
      orderBy: 'id DESC',
    );
  }

  // Delete a weather history record
  Future<int> deleteWeatherHistory(int id) async {
    final db = await database;

    return await db.delete(
      'weather_history',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Add a favorite city
  Future<void> addFavorite(String city) async {
    final db = await database;

    await db.insert(
      'favorite_cities',
      {
        'city': city,
        'added_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  // Get favorite cities
  Future<List<Map<String, dynamic>>> getFavorites() async {
    final db = await database;

    return await db.query(
      'favorite_cities',
      orderBy: 'id DESC',
    );
  }

  // Remove favorite city
  Future<int> removeFavorite(String city) async {
    final db = await database;

    return await db.delete(
      'favorite_cities',
      where: 'city = ?',
      whereArgs: [city],
    );
  }

  // Check if city is favorite
  Future<bool> isFavorite(String city) async {
    final db = await database;

    final result = await db.query(
      'favorite_cities',
      where: 'city = ?',
      whereArgs: [city],
      limit: 1,
    );

    return result.isNotEmpty;
  }

  // Save search history
  Future<void> saveSearch(String city) async {
    final db = await database;

    await db.insert(
      'search_history',
      {
        'city': city,
        'searched_at': DateTime.now().toIso8601String(),
      },
    );

    // Keep only the latest 30 searches
    await db.execute('''
      DELETE FROM search_history
      WHERE id NOT IN (
        SELECT id FROM search_history
        ORDER BY id DESC
        LIMIT 30
      )
    ''');
  }

  // Get search history
  Future<List<Map<String, dynamic>>> getSearchHistory() async {
    final db = await database;

    return await db.query(
      'search_history',
      orderBy: 'id DESC',
      limit: 30,
    );
  }

  // Clear search history
  Future<int> clearSearchHistory() async {
    final db = await database;

    return await db.delete('search_history');
  }

  // Close database
  Future<void> closeDatabase() async {
    final db = await database;

    await db.close();
    _database = null;
  }
}
