import 'package:rick_and_morty_characters/data/dtos/info_characters_dto.dart';
import 'package:rick_and_morty_characters/data/dtos/result_charactes_dto.dart';
import 'package:rick_and_morty_characters/domain/models/characters_data.dart';

class ResponseCharactersDto {
  final InfoCharactersDto info;
  final List<ResultCharactersDto> results;

  ResponseCharactersDto({required this.info, required this.results});

  factory ResponseCharactersDto.fromJson(Map<String, dynamic> json) {
    return ResponseCharactersDto(
      info: InfoCharactersDto.fromJson(json["info"]),
      results: (json["results"] as List)
          .map((e) => ResultCharactersDto.fromJson(e))
          .toList(),
    );
  }

  CharactersData toDomain() => CharactersData(
    pagination: info.toDomain(),
    characters: results.map((e) => e.toDomain()).toList(),
  );
}
