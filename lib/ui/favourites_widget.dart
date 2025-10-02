import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_characters/bloc/favourites_bloc/favourites_bloc.dart';
import 'package:rick_and_morty_characters/domain/enums/sorting_type.dart';
import 'package:rick_and_morty_characters/domain/models/character.dart';
import 'package:rick_and_morty_characters/ui/character_card_widget.dart';

class FavouritesWidget extends StatelessWidget {
  final List<Character> characters;

  const FavouritesWidget({super.key, required this.characters});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavouritesBloc, FavouritesState>(
      builder: (context, state) {
        final currentSorting = state.maybeMap(
          favouritesPage: (state) => state.sortingBy,
          orElse: () => 'without',
        );

        final sortingType = SortingType.fromValue(currentSorting);

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              child: Row(
                children: [
                  const Text('Sorting:', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 20),
                  DropdownButton<SortingType>(
                    value: sortingType,
                    onChanged: (newSorting) {
                      if (newSorting != null) {
                        context.read<FavouritesBloc>().add(
                          FavouritesEvent.changeSorting(
                            sortingBy: newSorting.value,
                          ),
                        );
                      }
                    },
                    items: SortingType.values.map((criteria) {
                      return DropdownMenuItem(
                        value: criteria,
                        child: Text(criteria.displayName),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: _buildCharactersList(state),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCharactersList(FavouritesState state) {
    return state.maybeMap(
      favouritesPage: (state) {
        final characters = state.favourites;
        if (characters.isEmpty) {
          return const Center(
            child: Text('No favourites yet'),
          );
        }

        return ListView.separated(
          itemBuilder: (context, index) => CharacterCardWidget(
            character: characters[index],
            isFromFavouritesPage: true,
          ),
          itemCount: characters.length,
          separatorBuilder: (context, index) => const SizedBox(height: 10),
        );
      },
      loadingFavouritesPage: (_) => const Center(
        child: CircularProgressIndicator(),
      ),
      orElse: () => const Center(
        child: Text('Error loading favourites'),
      ),
    );
  }
}