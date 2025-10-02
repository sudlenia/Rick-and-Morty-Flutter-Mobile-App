import 'package:rick_and_morty_characters/domain/models/character.dart';

abstract class ICharactersRepository {
  Future<List<Character>> allCharacters();

  Future<void> insertCharacters(List<Character> characters);

  Future<void> deleteAllCharacters();
}