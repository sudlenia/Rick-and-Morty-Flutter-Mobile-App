import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/material.dart' hide Table;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:rick_and_morty_characters/data/database/character_table.dart';
import 'package:rick_and_morty_characters/data/database/favourite_table.dart';
import 'package:rick_and_morty_characters/domain/models/character.dart';

part 'app_database.g.dart';

class AppDataBaseSingleton {
  static AppDatabase _instanse = AppDatabase();

  static Future<void> initialize() async {
    WidgetsFlutterBinding.ensureInitialized();

    final dbFolder = await getApplicationDocumentsDirectory();
    final file = p.join(dbFolder.path, 'favourites.db');

    _instanse = AppDatabase(NativeDatabase(File(file)));
  }

  static AppDatabase get instanse => _instanse;
}

@DriftDatabase(tables: [CharacterItems, FavouriteItems])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  Future<List<CharacterItem>> get allCharacters async =>
      await select(characterItems).get();

  Future<int> insertCharacter(CharacterItemsCompanion entry) async {
    return await into(characterItems).insert(entry);
  }

  Future<void> insertCharacters(List<Character> characters) async {
    await batch((batch) {
      batch.insertAll(
        characterItems,
        characters.map((e) => e.toCharacterItem()),
      );
    });
  }

  Future<void> deleteAllCharacters() async => await delete(characterItems).go();

  Future<List<FavouriteItem>> get allFavourites async => await (select(
    favouriteItems,
  )..orderBy([(t) => OrderingTerm(expression: t.networkId)])).get();

  Future<List<FavouriteItem>> get allFavouritesOrderByName async =>
      await (select(
        favouriteItems,
      )..orderBy([(t) => OrderingTerm(expression: t.name)])).get();

  Future<List<FavouriteItem>> get allFavouritesOrderBySpecies async =>
      await (select(
        favouriteItems,
      )..orderBy([(t) => OrderingTerm(expression: t.species)])).get();

  Future<FavouriteItem?> getFavouriteById(int networkId) async {
    return await (select(
      favouriteItems,
    )..where((t) => t.networkId.equals(networkId))).getSingleOrNull();
  }

  Future<int> insertFavourite(FavouriteItemsCompanion entry) async {
    return await into(favouriteItems).insert(entry);
  }

  Future<void> deleteFavourite(int networkId) async => await (delete(
    favouriteItems,
  )..where((t) => t.networkId.equals(networkId))).go();


  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'characters_database',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }
}
