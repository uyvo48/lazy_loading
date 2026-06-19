import '../entity/dragonball_character_page_entity.dart';
import '../repository/dragonball_repository.dart';

class GetDragonBallCharacters {
  final DragonBallRepository repository;

  GetDragonBallCharacters({required this.repository});

  Future<DragonBallCharacterPageEntity> call({int page = 1, int limit = 10}) {
    return repository.getCharacters(page: page, limit: limit);
  }
}
