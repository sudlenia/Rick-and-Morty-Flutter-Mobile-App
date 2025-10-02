part of 'favourites_bloc.dart';

@freezed
class FavouritesState with _$FavouritesState {
  const factory FavouritesState.loadingFavouritesPage() = _LoadingFavouritesPage;
  const factory FavouritesState.favouritesPage({
    required List<Character> favourites,
    required String sortingBy,
  }) = _FavouritesPage;
}
