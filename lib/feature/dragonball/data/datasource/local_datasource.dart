import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../model/dragonball_character_list_response.dart';

class LocalDatasource {
  String _cacheKey({
    required int page,
    required int limit,
  }) {
    return 'dragonball_characters_page_${page}_limit_$limit';
  }

  Future<void> saveCharacterResponse({
    required DragonBallCharacterListResponse response,
    required int page,
    required int limit,
  }) async {
    final pre = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(response.toJson());

    await pre.setString(
      _cacheKey(page: page, limit: limit),
      jsonString,
    );
  }

  Future<DragonBallCharacterListResponse?> getCharacterResponse({
    required int page,
    required int limit,
  }) async {
    final pre = await SharedPreferences.getInstance();
    final jsonString = pre.getString(_cacheKey(page: page, limit: limit));
    if (jsonString == null) {
      return null;
    }
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    return DragonBallCharacterListResponse.fromJson(json);
  }
}
