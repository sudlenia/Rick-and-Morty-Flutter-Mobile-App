import 'package:rick_and_morty_characters/domain/models/characters_data.dart';

abstract class IHttpService {
  Future<CharactersData> fetchCharactersData(String? url);
}