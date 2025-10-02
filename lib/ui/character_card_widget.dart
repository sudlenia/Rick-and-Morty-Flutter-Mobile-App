import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_characters/bloc/characters_bloc/characters_bloc.dart';
import 'package:rick_and_morty_characters/bloc/favourites_bloc/favourites_bloc.dart';
import 'package:rick_and_morty_characters/data/repositories/favourites_repository.dart';
import 'package:rick_and_morty_characters/domain/models/character.dart';

class CharacterCardWidget extends StatelessWidget {
  final Character character;
  final bool isFromFavouritesPage;
  const CharacterCardWidget({
    super.key,
    required this.character,
    required this.isFromFavouritesPage,
  });

  Future<void> _toggleFavourite(BuildContext context) async {
    try {
      final favouritesBloc = context.read<FavouritesBloc>();
      final favouritesState = favouritesBloc.state;

      final currentSorting = favouritesState.map(
        loadingFavouritesPage: (_) => '',
        favouritesPage: (state) => state.sortingBy,
      );
      final isCurrentlyFavourite = await FavouritesRepository().isFavouriteById(
        character.id,
      );

      if (isFromFavouritesPage) {
        favouritesBloc.add(
          FavouritesEvent.removeFavourite(
            character: character,
            sortingBy: currentSorting,
          ),
        );
      } else if (!isFromFavouritesPage && !isCurrentlyFavourite) {
        favouritesBloc.add(
          FavouritesEvent.addFavourite(
            character: character,
            sortingBy: currentSorting,
          ),
        );
      }

      final charactersState = context.read<CharactersBloc>().state;
      final isOffline = charactersState.mapOrNull(
        loadedCharacters: (event) => event.isOffline,
      );

      if (isOffline != null) {
        context.read<CharactersBloc>().add(
          CharactersEvent.loadNextCharacters(),
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: FavouritesRepository().isFavouriteById(character.id),
      builder: (context, snapshot) {
        final isFavourite = snapshot.data ?? false;
        return Stack(
          children: [
            Card.outlined(
              child: Row(
                children: [
                  Stack(
                    alignment: AlignmentDirectional.center,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Icon(Icons.photo, size: 100),
                      ),
                      Container(
                        height: 160,
                        width: 160,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: character.image.startsWith('http')
                                ? NetworkImage(character.image)
                                : FileImage(File(character.image)),
                          ),
                          borderRadius: BorderRadius.only(
                            topLeft: const Radius.circular(14),
                            bottomLeft: const Radius.circular(14),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(width: 10),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsetsGeometry.all(6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Name: ${character.name}", softWrap: true),
                          Text("Status: ${character.status}", softWrap: true),
                          Text("Species: ${character.species}", softWrap: true),
                          Text(
                            "Type: ${character.type != "" ? character.type : "-"}",
                            softWrap: true,
                          ),
                          Text("Gender: ${character.gender}", softWrap: true),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: Icon(isFavourite ? Icons.star : Icons.star_border),
                onPressed: () => _toggleFavourite(context),
              ),
            ),
          ],
        );
      },
    );
  }
}
