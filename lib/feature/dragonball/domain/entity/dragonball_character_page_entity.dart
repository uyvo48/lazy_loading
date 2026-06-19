import 'dragonball_character_entity.dart';

class DragonBallCharacterPageEntity {
  final List<DragonBallCharacterEntity> characters;
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final int itemsPerPage;
  final bool hasNextPage;
  final bool hasPreviousPage;

  DragonBallCharacterPageEntity({
    required this.characters,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.itemsPerPage,
    required this.hasNextPage,
    required this.hasPreviousPage,
  });
}
