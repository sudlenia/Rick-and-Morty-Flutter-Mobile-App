import 'package:rick_and_morty_characters/data/database/app_database.dart';
import 'package:rick_and_morty_characters/data/storages/image_storage_service.dart';
import 'package:rick_and_morty_characters/domain/interfaces/i_favourites_repository.dart';
import 'package:rick_and_morty_characters/domain/models/character.dart';

class FavouritesRepository implements IFavouritesRepository {
  final db = AppDataBaseSingleton.instanse;
  final _imageStorage = ImageStorageService();

  @override
  Future<List<Character>> allFavourites(String orderBy) async {
    List<FavouriteItem> characterItems = [];
    switch (orderBy) {
      case "without":
        characterItems = await db.allFavourites;
        break;
      case "name":
        characterItems = await db.allFavouritesOrderByName;
        break;
      case "species":
        characterItems = await db.allFavouritesOrderBySpecies;
        break;
    }
    final characters = characterItems
        .map((e) => Character.fromFavouriteItem(e))
        .toList();
    return characters;
  }

  @override
  Future<bool> isFavouriteById(int id) async {
    return (await db.getFavouriteById(id)) != null;
  }

  @override
  Future<void> deleteFavourite(Character character) async {
    _imageStorage.deleteFromFavourites(character.image);
    return await db.deleteFavourite(character.id);
  }

  @override
  Future<int> insertFavourite(Character character) async {
    String imageToSave = character.image;

    if (character.image.startsWith('http')) {
      final localPath = await _imageStorage.downloadAndSaveToFavourites(
        character.image,
      );
      if (localPath != null) {
        imageToSave = localPath;
      }
    } else if (character.image.startsWith('/data/')) {
      final newPath = await _imageStorage.copyToFavourites(character.image);
      if (newPath != null) {
        imageToSave = newPath;
      }
    }

    final characterWithImage = character.copyWith(image: imageToSave);
    return await db.insertFavourite(characterWithImage.toFavouriteItem());
  }
}
