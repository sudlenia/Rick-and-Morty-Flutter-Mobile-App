part of 'favourites_bloc.dart';

@freezed
class FavouritesEvent with _$FavouritesEvent {
  FavouritesEvent._();
  factory FavouritesEvent.toFavouritesPage({required String sortingBy}) =
      _ToFavouritesPage;
  factory FavouritesEvent.addFavourite({
    required Character character,
    required String sortingBy,
  }) = _AddFavourite;
  factory FavouritesEvent.removeFavourite({
    required Character character,
    required String sortingBy,
  }) = _RemoveFavourite;
  factory FavouritesEvent.changeSorting({required String sortingBy}) =
      _ChangeSorting;

  @override
  String get sortingBy => map(
      toFavouritesPage: (event) => event.sortingBy,
      addFavourite: (event) => event.sortingBy,
      removeFavourite: (event) => event.sortingBy,
      changeSorting: (event) => event.sortingBy,
    );
}
