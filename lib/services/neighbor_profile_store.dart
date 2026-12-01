import 'package:shared_preferences/shared_preferences.dart';

class NeighborProfileStore {
  static const avatarIndexKey = 'neighbor_avatar_index';
  static const avatarPhotoKey = 'neighbor_avatar_photo_path';
  static const _legacyLocationVerifiedKey = 'location_verified_widzew';
  static const _legacyLocationLatKey = 'location_verified_lat';
  static const _legacyLocationLngKey = 'location_verified_lng';
  static const _legacyExploredDistrictsKey = 'explored_subdistricts';

  static Future<(int avatarIndex, String? photoPath)> load() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      await _removeLegacyLocationKeys(preferences);
      final photo = preferences.getString(avatarPhotoKey);
      return (
        preferences.getInt(avatarIndexKey) ?? 0,
        photo == null || photo.isEmpty ? null : photo,
      );
    } catch (_) {
      return (0, null);
    }
  }

  static Future<bool> saveAvatarIndex(int index) async {
    try {
      final preferences = await SharedPreferences.getInstance();
      return await preferences.setInt(avatarIndexKey, index);
    } catch (_) {
      return false;
    }
  }

  static Future<bool> saveAvatarPhotoPath(String? path) async {
    try {
      final preferences = await SharedPreferences.getInstance();
      if (path == null || path.isEmpty) {
        return await preferences.remove(avatarPhotoKey);
      }
      return await preferences.setString(avatarPhotoKey, path);
    } catch (_) {
      return false;
    }
  }

  static Future<void> clear() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.remove(avatarIndexKey);
      await preferences.remove(avatarPhotoKey);
      await _removeLegacyLocationKeys(preferences);
    } catch (_) {}
  }

  static Future<void> _removeLegacyLocationKeys(
    SharedPreferences preferences,
  ) async {
    await preferences.remove(_legacyLocationVerifiedKey);
    await preferences.remove(_legacyLocationLatKey);
    await preferences.remove(_legacyLocationLngKey);
    await preferences.remove(_legacyExploredDistrictsKey);
  }
}
