import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rick_and_morty_characters/domain/interfaces/i_favourites_repository.dart';
import 'package:rick_and_morty_characters/domain/models/character.dart';

part 'favourites_event.dart';
part 'favourites_state.dart';
part 'favourites_bloc.freezed.dart';

class FavouritesBloc extends Bloc<FavouritesEvent, FavouritesState> {
  final IFavouritesRepository _favouritesRepository;

  FavouritesBloc(this._favouritesRepository)
    : super(const FavouritesState.loadingFavouritesPage()) {
    on<FavouritesEvent>((event, emit) async {
      await event.map(
        toFavouritesPage: (event) => _toFavouritesPage(event, emit),
        addFavourite: (event) => _addFavourite(event, emit),
        removeFavourite: (event) => _removeFavourite(event, emit),
        changeSorting: (event) => _changeSorting(event, emit),
      );
    });
  }

  FutureOr<void> _toFavouritesPage(
    _ToFavouritesPage event,
    Emitter<FavouritesState> emit,
  ) async {
    emit(FavouritesState.loadingFavouritesPage());
    final sortingBy = event.sortingBy == "" ? "without" : event.sortingBy;
    final favourites = await _favouritesRepository.allFavourites(sortingBy);
    emit(
      FavouritesState.favouritesPage(
        favourites: favourites,
        sortingBy: sortingBy,
      ),
    );
  }

  FutureOr<void> _addFavourite(
    _AddFavourite event,
    Emitter<FavouritesState> emit,
  ) async {
    final sortingBy = event.sortingBy;
    await _favouritesRepository.insertFavourite(event.character);
    final favourites = await _favouritesRepository.allFavourites(sortingBy);
    emit(
      FavouritesState.favouritesPage(
        favourites: favourites,
        sortingBy: sortingBy,
      ),
    );
  }

  FutureOr<void> _removeFavourite(
    _RemoveFavourite event,
    Emitter<FavouritesState> emit,
  ) async {
    final sortingBy = event.sortingBy;
    final character = event.character;
    if (await _favouritesRepository.isFavouriteById(character.id)) {
      await _favouritesRepository.deleteFavourite(character);
    }
    final favourites = await _favouritesRepository.allFavourites(sortingBy);
    emit(
      FavouritesState.favouritesPage(
        favourites: favourites,
        sortingBy: sortingBy,
      ),
    );
  }

  FutureOr<void> _changeSorting(
    _ChangeSorting event,
    Emitter<FavouritesState> emit,
  ) async {
    final sortingBy = event.sortingBy;
    final favourites = await _favouritesRepository.allFavourites(sortingBy);
    emit(
      FavouritesState.favouritesPage(
        favourites: favourites,
        sortingBy: sortingBy,
      ),
    );
  }
}
