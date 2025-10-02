import 'package:rick_and_morty_characters/domain/models/character.dart';

abstract class IFavouritesRepository {
  Future<List<Character>> allFavourites(String orderBy);
 
  Future<bool> isFavouriteById(int networkId);

  Future<int> insertFavourite(Character character);

  Future<void> deleteFavourite(Character character);
}