import 'package:rick_and_morty_characters/domain/models/character.dart';
import 'package:rick_and_morty_characters/domain/models/pagination.dart';

class CharactersData {
  final Pagination pagination;
  final List<Character> characters;

  CharactersData({required this.pagination, required this.characters});
}
