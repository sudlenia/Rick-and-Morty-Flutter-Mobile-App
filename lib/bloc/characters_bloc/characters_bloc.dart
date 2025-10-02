import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rick_and_morty_characters/domain/interfaces/i_characters_repository.dart';
import 'package:rick_and_morty_characters/domain/interfaces/i_http_service.dart';
import 'package:rick_and_morty_characters/domain/models/characters_data.dart';
import 'package:rick_and_morty_characters/domain/models/pagination.dart';

part 'characters_event.dart';
part 'characters_state.dart';
part 'characters_bloc.freezed.dart';

class CharactersBloc extends Bloc<CharactersEvent, CharactersState> {
  final ICharactersRepository _charactersRepository;
  final IHttpService _httpService;

  CharactersBloc(this._charactersRepository, this._httpService)
    : super(const CharactersState.loadingCharacters()) {
    on<CharactersEvent>((event, emit) async {
      await event.map(
        loadingCharactersPage: (_) => _loadingCharactersPage(emit),
        toCharactersPage: (_) => _toCharactersPage(emit),
        loadNextCharacters: (_) => _loadNextCharacters(emit),
      );
    });
  }

  FutureOr<void> _loadingCharactersPage(Emitter<CharactersState> emit) async {
    emit(const CharactersState.loadingCharacters());
    try {
      final charactersData = await _httpService.fetchCharactersData(
        "https://rickandmortyapi.com/api/character",
      );

      await _charactersRepository.deleteAllCharacters();

      await _charactersRepository.insertCharacters(charactersData.characters);
      emit(
        CharactersState.loadedCharacters(
          charactersData: charactersData,
          isOffline: false,
        ),
      );
    } catch (e) {
      emit(const CharactersState.failure(errorText: "No internet access"));
      final characters = await _charactersRepository.allCharacters();
      emit(
        CharactersState.loadedCharacters(
          charactersData: CharactersData(
            characters: characters,
            pagination: Pagination(next: null),
          ),
          isOffline: true,
        ),
      );
    }
  }

  FutureOr<void> _toCharactersPage(Emitter<CharactersState> emit) async {
    try {
      final charactersData = await _httpService.fetchCharactersData(
        "https://rickandmortyapi.com/api/character",
      );

      await _charactersRepository.deleteAllCharacters();

      await _charactersRepository.insertCharacters(charactersData.characters);
      emit(
        CharactersState.loadedCharacters(
          charactersData: charactersData,
          isOffline: false,
        ),
      );
    } catch (e) {
      emit(const CharactersState.failure(errorText: "No internet access"));
      final characters = await _charactersRepository.allCharacters();
      emit(
        CharactersState.loadedCharacters(
          charactersData: CharactersData(
            characters: characters,
            pagination: Pagination(next: null),
          ),
          isOffline: true,
        ),
      );
    }
  }

  FutureOr<void> _loadNextCharacters(Emitter<CharactersState> emit) async {
    emit(
      CharactersState.nextCharactersLoading(
        charactersData: state.charactersData!,
      ),
    );
    final nextUrl = state.charactersData!.pagination.next;

    try {
      final charactersData = await _httpService.fetchCharactersData(nextUrl);
      final newCharactersData = CharactersData(
        characters: [
          ...state.charactersData!.characters,
          ...charactersData.characters,
        ],
        pagination: Pagination(next: charactersData.pagination.next),
      );
      await _charactersRepository.insertCharacters(charactersData.characters);
      emit(
        CharactersState.loadedCharacters(
          charactersData: newCharactersData,
          isOffline: false,
        ),
      );
    } catch (e) {
      const CharactersState.failure(errorText: "Error loading data");
    }
  }
}
