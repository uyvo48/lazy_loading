import 'package:dio/dio.dart';

import '../model/dragonball_character_list_response.dart';
import 'dragonball_datasource.dart';

class DragonBallDatasourceImpl implements DragonBallDatasource {
  @override
  Future<DragonBallCharacterListResponse> getCharacters({
    int page = 1,
    int limit = 10,
  }) async {
    final dio = Dio();
    final response = await dio.get(
      'https://dragonball-api.com/api/characters',
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );
    if (response.statusCode == 200) {
      final data = DragonBallCharacterListResponse.fromJson(response.data);
      return data;
    } else {
      throw Exception('Failed to load characters');
    }
  }
}
