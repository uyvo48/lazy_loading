import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

import '../../domain/entity/dragonball_character_entity.dart';
import '../../domain/usecase/get_dragonball_characters.dart';

part 'dragonball_event.dart';
part 'dragonball_state.dart';

class DragonBallBloc extends Bloc<DragonBallEvent, DragonBallState> {
  DragonBallBloc() : super(const DragonBallState()) {
    on<GetDragonBallCharactersEvent>(_onGetDragonBallCharacters);
  }

  Future<void> _onGetDragonBallCharacters(
    GetDragonBallCharactersEvent event,
    Emitter<DragonBallState> emit,
  ) async {
    if (state.status == DragonBallStatus.loading ||
        state.status == DragonBallStatus.loadingMore) {
      return;
    }

    emit(state.copyWith(
      status: state.characters.isEmpty
          ? DragonBallStatus.loading
          : DragonBallStatus.loadingMore,
    ));

    try {
      final newDragon = GetIt.instance<GetDragonBallCharacters>();
      final response = await newDragon(
        page: event.page,
        limit: state.limit,
      );
      emit(state.copyWith(
        characters: [...state.characters, ...response.characters],
        currentPage: response.currentPage,
        totalPages: response.totalPages,
        hasMore: response.hasNextPage,
        status: DragonBallStatus.success,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: DragonBallStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}
