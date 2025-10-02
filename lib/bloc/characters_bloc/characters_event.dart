part of 'characters_bloc.dart';

@freezed
class CharactersEvent with _$CharactersEvent {
  const factory CharactersEvent.loadingCharactersPage() = _LoadingCharactersPage;
  const factory CharactersEvent.toCharactersPage() = _ToCharactersPage;
  const factory CharactersEvent.loadNextCharacters() = _LoadNextCharacters;
}
 