import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_characters/bloc/characters_bloc/characters_bloc.dart';
import 'package:rick_and_morty_characters/domain/models/characters_data.dart';
import 'package:rick_and_morty_characters/ui/character_card_widget.dart';

class CharactersWidget extends StatefulWidget {
  final CharactersData charactersData;
  final bool isLoading;
  const CharactersWidget({
    super.key,
    required this.charactersData,
    required this.isLoading,
  });

  @override
  State<CharactersWidget> createState() => _CharactersWidgetState();
}

class _CharactersWidgetState extends State<CharactersWidget> {
  late ScrollController _controller;

  @override
  void initState() {
    _controller = ScrollController()..addListener(_loadNextCharacters);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _loadNextCharacters() {
    if (_controller.position.pixels == _controller.position.maxScrollExtent) {
      context.read<CharactersBloc>().add(CharactersEvent.loadNextCharacters());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: ListView.separated(
        controller: _controller,
        itemBuilder: (context, index) {
          if (index < widget.charactersData.characters.length) {
            return CharacterCardWidget(
              character: widget.charactersData.characters[index],
              isFromFavouritesPage: false,
            );
          } else {
            return Padding(padding: EdgeInsets.all(10),child: Center(child: CircularProgressIndicator()));
          }
        },
        itemCount:
            widget.charactersData.characters.length +
            (widget.isLoading ? 1 : 0),
        separatorBuilder: (context, index) => const SizedBox(height: 10),
      ),
    );
  }
}
