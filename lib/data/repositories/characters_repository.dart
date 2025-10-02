import 'package:rick_and_morty_characters/data/database/app_database.dart';
import 'package:rick_and_morty_characters/data/storages/image_storage_service.dart';
import 'package:rick_and_morty_characters/domain/interfaces/i_characters_repository.dart';
import 'package:rick_and_morty_characters/domain/models/character.dart';

class CharactersRepository implements ICharactersRepository {
  final db = AppDataBaseSingleton.instanse;
  final _imageStorage = ImageStorageService();

  @override
  Future<List<Character>> allCharacters() async {
    final characterItems = await db.allCharacters;
    final characters = characterItems
        .map((e) => Character.fromCharacterItem(e))
        .toList();

    return characters;
  }

  @override
  Future<void> deleteAllCharacters() async {
    _imageStorage.clearImageCache();
    return await db.deleteAllCharacters();
  }

  @override
  Future<void> insertCharacters(List<Character> characters) async {
    final imageFutures = characters.map((character) async {
      final localPath = await _imageStorage.downloadAndSaveImageToCache(
        character.image,
      );
      return character.copyWith(image: localPath ?? character.image);
    }).toList();

    final updatedCharacters = await Future.wait(imageFutures);
    return await db.insertCharacters(updatedCharacters);
  }
}
