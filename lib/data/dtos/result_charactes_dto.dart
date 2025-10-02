import 'package:rick_and_morty_characters/data/dtos/location_dto.dart';
import 'package:rick_and_morty_characters/data/dtos/origin_dto.dart';
import 'package:rick_and_morty_characters/domain/models/character.dart';

class ResultCharactersDto {
  final int id;
  final String name;
  final String status;
  final String species;
  final String type;
  final String gender;
  final OriginDto origin;
  final LocationDto location;
  final String image;
  final List<String> episode;
  final String url;
  final DateTime created;

  ResultCharactersDto({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.origin,
    required this.location,
    required this.image,
    required this.episode,
    required this.url,
    required this.created,
  });

  factory ResultCharactersDto.fromJson(Map<String, dynamic> json) =>
      ResultCharactersDto(
        id: json["id"],
        name: json["name"],
        status: json["status"],
        species: json["species"],
        type: json["type"],
        gender: json["gender"],
        origin: OriginDto.fromJson(json["origin"]),
        location: LocationDto.fromJson(json["location"]),
        image: json["image"],
        episode: List<String>.from(json["episode"]),
        url: json["url"],
        created: DateTime.parse(json["created"]),
      );

  Character toDomain() => Character(
    id: id,
    name: name,
    status: status,
    species: species,
    type: type,
    gender: gender,
    image: image,
  );
}
