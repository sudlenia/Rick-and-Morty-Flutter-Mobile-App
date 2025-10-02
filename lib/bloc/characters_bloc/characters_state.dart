part of 'characters_bloc.dart';

@freezed
class CharactersState with _$CharactersState {
  const CharactersState._();

  const factory CharactersState.loadingCharacters() = _LoadingCharacters;
  const factory CharactersState.failure({required String errorText}) = _Failure;
  const factory CharactersState.loadedCharacters({
    required CharactersData charactersData,
    required bool isOffline,
  }) = _LoadedCharacters;
  const factory CharactersState.nextCharactersLoading({
    required CharactersData charactersData,
  }) = _NextCharactersLoading;

  CharactersData? get charactersData {
    return map(
      loadingCharacters: (_) => null,
      failure: (_) => null,
      loadedCharacters: (value) => value.charactersData,
      nextCharactersLoading: (value) => value.charactersData,
    );
  }
}
