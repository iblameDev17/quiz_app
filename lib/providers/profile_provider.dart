import 'package:flutter/foundation.dart';

import '../models/user_profile.dart';
import '../services/local_storage_service.dart';

class ProfileProvider extends ChangeNotifier {
  static const _profileKey = 'kid_profile';

  UserProfile _profile = UserProfile.initial;
  UserProfile get profile => _profile;

  final List<String> availableAvatars = const ['fox', 'panda', 'lion', 'rabbit', 'owl', 'whale'];

  Future<void> init() async {
    final raw = await LocalStorageService.instance.getMap(_profileKey);
    if (raw != null) {
      _profile = UserProfile.fromMap(raw);
      notifyListeners();
    }
  }

  Future<void> updateProfile({required String name, required int age, required String favorite}) async {
    _profile = _profile.copyWith(
      name: name.trim().isEmpty ? 'Little Learner' : name.trim(),
      age: age < 3 ? 3 : age,
      favorite: favorite,
    );
    await LocalStorageService.instance.saveMap(_profileKey, _profile.toMap());
    notifyListeners();
  }

  Future<void> selectAvatar(String avatar) async {
    _profile = _profile.copyWith(avatar: avatar);
    await LocalStorageService.instance.saveMap(_profileKey, _profile.toMap());
    notifyListeners();
  }
}
