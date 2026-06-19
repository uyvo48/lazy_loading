import '../../domain/entity/dragonball_character_page_entity.dart';
import '../../domain/repository/dragonball_repository.dart';
import '../datasource/dragonball_datasource.dart';
import '../datasource/local_datasource.dart';

class DragonBallRepositoryImpl implements DragonBallRepository {
  final DragonBallDatasource datasource;
  final LocalDatasource localDatasource;
  DragonBallRepositoryImpl({
    required this.datasource,
    required this.localDatasource,
  });
  @override
  Future<DragonBallCharacterPageEntity> getCharacters({
    int page = 1,
    int limit = 10,
  }) async {
    final local =
        await localDatasource.getCharacterResponse(page: page, limit: limit);
    if (local != null) {
      return local.toEntity();
    }
    final remoteResponse = await datasource.getCharacters(
      page: page,
      limit: limit,
    );
    await localDatasource.saveCharacterResponse(
      page: page,
      limit: limit,
      response: remoteResponse,
    );
    return remoteResponse.toEntity();
  }
}
