import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

abstract interface class LocalDatabase {
  Future<Database> open();
}

class SqfliteLocalDatabase implements LocalDatabase {
  const SqfliteLocalDatabase({
    this.databaseName = 'flutter_template.db',
    this.version = 1,
  });

  final String databaseName;
  final int version;

  @override
  Future<Database> open() async {
    final path = p.join(await getDatabasesPath(), databaseName);
    return openDatabase(
      path,
      version: version,
      onCreate: (database, _) async {
        await database.execute('''
          CREATE TABLE IF NOT EXISTS app_cache (
            key TEXT PRIMARY KEY,
            value TEXT NOT NULL,
            updated_at INTEGER NOT NULL
          )
        ''');
      },
    );
  }
}

final localDatabaseProvider = Provider<LocalDatabase>((ref) {
  return const SqfliteLocalDatabase();
});
