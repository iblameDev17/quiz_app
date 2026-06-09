import 'package:flutter/foundation.dart';

import '../models/leaderboard_entry.dart';
import '../services/local_storage_service.dart';

class LeaderboardProvider extends ChangeNotifier {
  static const _key = 'leaderboard_entries';

  List<LeaderboardEntry> _entries = const [];
  bool _isLoading = false;

  List<LeaderboardEntry> get entries => _entries;
  bool get isLoading => _isLoading;

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    final raw = await LocalStorageService.instance.getList(_key);
    _entries = raw.map(LeaderboardEntry.fromMap).toList();
    _entries.sort((a, b) => b.score.compareTo(a.score));

    _isLoading = false;
    notifyListeners();
  }

  Future<void> saveScore(LeaderboardEntry entry) async {
    _entries = [..._entries, entry];
    _entries.sort((a, b) => b.score.compareTo(a.score));
    if (_entries.length > 30) {
      _entries = _entries.take(30).toList();
    }
    await LocalStorageService.instance.saveList(_key, _entries.map((e) => e.toMap()).toList());
    notifyListeners();
  }
}
