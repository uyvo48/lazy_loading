import '../entity/dragonball_character_page_entity.dart';

abstract class DragonBallRepository {
  Future<DragonBallCharacterPageEntity> getCharacters({
    int page = 1,
    int limit = 10,
  });
}
