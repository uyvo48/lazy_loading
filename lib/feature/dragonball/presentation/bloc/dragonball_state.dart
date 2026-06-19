part of 'dragonball_bloc.dart';

enum DragonBallStatus { initial, loading, loadingMore, success, failure }

@immutable
final class DragonBallState {
  final List<DragonBallCharacterEntity> characters;
  final int page;
  final int limit;
  final bool hasMore;
  final DragonBallStatus status;
  final String errorMessage;
  final int currentPage;
  final int totalPages;

  const DragonBallState({
    this.currentPage = 0,
    this.totalPages = 0,
    this.characters = const [],
    this.page = 1,
    this.limit = 10,
    this.hasMore = true,
    this.status = DragonBallStatus.initial,
    this.errorMessage = '',
  });

  DragonBallState copyWith({
    List<DragonBallCharacterEntity>? characters,
    int? page,
    int? limit,
    bool? hasMore,
    DragonBallStatus? status,
    String? errorMessage,
    int? currentPage,
    int? totalPages,
  }) {
    return DragonBallState(
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      characters: characters ?? this.characters,
      page: page ?? this.page,
      limit: limit ?? this.limit,
      hasMore: hasMore ?? this.hasMore,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
