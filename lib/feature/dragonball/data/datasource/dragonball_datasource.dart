import '../model/dragonball_character_list_response.dart';

abstract class DragonBallDatasource {
  Future<DragonBallCharacterListResponse> getCharacters({
    int page = 1,
    int limit = 10,
  });
}
