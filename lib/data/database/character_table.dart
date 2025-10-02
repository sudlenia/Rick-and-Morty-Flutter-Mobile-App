import 'package:drift/drift.dart';


class CharacterItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get networkId => integer()();
  TextColumn get name => text()();
  TextColumn get status => text()();
  TextColumn get species => text()();
  TextColumn get type => text()();
  TextColumn get gender => text()();
  TextColumn get image => text()();
}
