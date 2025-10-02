import 'package:rick_and_morty_characters/data/database/app_database.dart';

class Character {
  final int id;
  final String name;
  final String status;
  final String species;
  final String type;
  final String gender;
  final String image;

  Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.image,
  });

  Character copyWith({
    int? id,
    String? name,
    String? status,
    String? species,
    String? type,
    String? gender,
    String? image,
  }) {
    return Character(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      species: species ?? this.species,
      type: type ?? this.type,
      gender: gender ?? this.gender,
      image: image ?? this.image,
    );
  }

  CharacterItemsCompanion toCharacterItem() => CharacterItemsCompanion.insert(
    networkId: id,
    name: name,
    status: status,
    species: species,
    type: type,
    gender: gender,
    image: image,
  );

  FavouriteItemsCompanion toFavouriteItem() => FavouriteItemsCompanion.insert(
    networkId: id,
    name: name,
    status: status,
    species: species,
    type: type,
    gender: gender,
    image: image,
  );

  static Character fromCharacterItem(CharacterItem item) => Character(
    id: item.networkId,
    name: item.name,
    status: item.status,
    species: item.species,
    type: item.type,
    gender: item.gender,
    image: item.image,
  );

  static Character fromFavouriteItem(FavouriteItem item) => Character(
    id: item.networkId,
    name: item.name,
    status: item.status,
    species: item.species,
    type: item.type,
    gender: item.gender,
    image: item.image,
  );
}
