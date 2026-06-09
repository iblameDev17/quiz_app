import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LeaderboardService {
  static const String _key = 'quiz_leaderboard';

  /// Loads the full leaderboard list from SharedPreferences
  static Future<List<Map<String, dynamic>>> loadLeaderboard() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_key);
    if (jsonString == null || jsonString.isEmpty) return [];
    try {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.cast<Map<String, dynamic>>();
    } catch (e) {
      return [];
    }
  }

  /// Saves a new score entry, adds to list, sorts desc by score, limits to 50
  static Future<void> saveScore(String name, int age, int score) async {
    final prefs = await SharedPreferences.getInstance();
    List<Map<String, dynamic>> leaderboard = await loadLeaderboard();
    leaderboard.add({
      'name': name.trim().isEmpty ? 'Anonymous' : name.trim(),
      'age': age,
      'score': score,
      'date': DateTime.now().toIso8601String(),
    });
    // Sort by score desc
    leaderboard.sort((a, b) => (b['score'] as int).compareTo(a['score'] as int));
    // Limit to top 50
    if (leaderboard.length > 50) {
      leaderboard = leaderboard.sublist(0, 50);
    }
    final jsonString = json.encode(leaderboard);
    await prefs.setString(_key, jsonString);
  }

  /// Gets top N scores, sorted desc
  static Future<List<Map<String, dynamic>>> getTopScores({int limit = 10}) async {
    final all = await loadLeaderboard();
    all.sort((a, b) => (b['score'] as int).compareTo(a['score'] as int));
    return all.take(limit).toList();
  }
}
