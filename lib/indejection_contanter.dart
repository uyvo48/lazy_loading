import 'package:get_it/get_it.dart';

import 'feature/dragonball/data/datasource/dragonball_datasource.dart';
import 'feature/dragonball/data/datasource/dragonball_datasource_impl.dart';
import 'feature/dragonball/data/datasource/local_datasource.dart';
import 'feature/dragonball/data/repository_impl/dragonball_repository_impl.dart';
import 'feature/dragonball/domain/repository/dragonball_repository.dart';
import 'feature/dragonball/domain/usecase/get_dragonball_characters.dart';

final sl = GetIt.instance;
void dragonDi() {
  // datasource
  sl.registerLazySingleton<LocalDatasource>(() => LocalDatasource());
  sl.registerLazySingleton<DragonBallDatasource>(
      () => DragonBallDatasourceImpl());
// repository
  sl.registerLazySingleton<DragonBallRepository>(
    () => DragonBallRepositoryImpl(datasource: sl(), localDatasource: sl()),
  );
//use_case
  sl.registerLazySingleton(() => GetDragonBallCharacters(repository: sl()));
}
