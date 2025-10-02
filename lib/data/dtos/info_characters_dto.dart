import 'package:rick_and_morty_characters/domain/models/pagination.dart';

class InfoCharactersDto {
  final int count;
  final int pages;
  final String? next;
  final String? prev;

  InfoCharactersDto({
    required this.count,
    required this.pages,
    required this.next,
    required this.prev,
  });

  factory InfoCharactersDto.fromJson(Map<String, dynamic> json) => InfoCharactersDto(
    count: json["count"],
    pages: json["pages"],
    next: json["next"],
    prev: json["prev"],
  );

  Pagination toDomain() => Pagination(next: next);
}