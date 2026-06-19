import '../../domain/entity/dragonball_character_entity.dart';

class DragonBallCharacterModel {
  final int id;
  final String name;
  final String ki;
  final String maxKi;
  final String race;
  final String gender;
  final String description;
  final String image;
  final String affiliation;
  final String? deletedAt;

  DragonBallCharacterModel({
    required this.id,
    required this.name,
    required this.ki,
    required this.maxKi,
    required this.race,
    required this.gender,
    required this.description,
    required this.image,
    required this.affiliation,
    this.deletedAt,
  });

  factory DragonBallCharacterModel.fromJson(Map<String, dynamic> json) {
    return DragonBallCharacterModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      ki: json['ki'] ?? '',
      maxKi: json['maxKi'] ?? '',
      race: json['race'] ?? '',
      gender: json['gender'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      affiliation: json['affiliation'] ?? '',
      deletedAt: json['deletedAt'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'ki': ki,
      'maxKi': maxKi,
      'race': race,
      'gender': gender,
      'description': description,
      'image': image,
      'affiliation': affiliation,
      'deletedAt': deletedAt,
    };
  }

  DragonBallCharacterEntity toEntity() {
    return DragonBallCharacterEntity(
      id: id,
      name: name,
      imageUrl: image,
      ki: ki,
      maxKi: maxKi,
      race: race,
      gender: gender,
      description: description,
      affiliation: affiliation,
    );
  }
}
