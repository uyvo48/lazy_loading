import '../../domain/entity/dragonball_character_page_entity.dart';
import 'dragonball_character_model.dart';
import 'dragonball_links_model.dart';
import 'dragonball_meta_model.dart';

class DragonBallCharacterListResponse {
  final List<DragonBallCharacterModel> items;
  final DragonBallMetaModel meta;
  final DragonBallLinksModel links;

  DragonBallCharacterListResponse({
    required this.items,
    required this.meta,
    required this.links,
  });

  factory DragonBallCharacterListResponse.fromJson(Map<String, dynamic> json) {
    return DragonBallCharacterListResponse(
      items: (json['items'] as List<dynamic>? ?? [])
          .map((item) =>
              DragonBallCharacterModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      meta: DragonBallMetaModel.fromJson(
        json['meta'] as Map<String, dynamic>? ?? {},
      ),
      links: DragonBallLinksModel.fromJson(
        json['links'] as Map<String, dynamic>? ?? {},
      ),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => item.toJson()).toList(),
      'meta': meta.toJson(),
      'links': links.toJson(),
    };
  }

  DragonBallCharacterPageEntity toEntity() {
    return DragonBallCharacterPageEntity(
      characters: items.map((character) => character.toEntity()).toList(),
      currentPage: meta.currentPage,
      totalPages: meta.totalPages,
      totalItems: meta.totalItems,
      itemsPerPage: meta.itemsPerPage,
      hasNextPage: links.next.isNotEmpty,
      hasPreviousPage: links.previous.isNotEmpty,
    );
  }
}
