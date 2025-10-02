import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:rick_and_morty_characters/data/dtos/response_characters_dto.dart';
import 'package:rick_and_morty_characters/domain/interfaces/i_http_service.dart';
import 'package:rick_and_morty_characters/domain/models/characters_data.dart';

class HttpService implements IHttpService {
  @override
  Future<CharactersData> fetchCharactersData(String? url) async {
    try {
      final response = await http.get(Uri.parse(url!));
      final jsonList = jsonDecode(response.body);
      final charactersData = ResponseCharactersDto.fromJson(
        jsonList,
      ).toDomain();

      return charactersData;
    } catch (e) {
      rethrow;
    }
  }
}
