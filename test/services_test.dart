import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:media_tracking/data/database.dart';
import 'package:media_tracking/features/services.dart';

import 'support/fixtures.dart';

void main() {
  test('prices keep the currency they were entered in', () async {
    final (repo, _) = testRepository();
    addTearDown(repo.db.close);
    await repo.putService('Netflix', monthlyPrice: 649, currency: '₹');
    await repo.putService('Prime Video', monthlyPrice: 299, currency: '₹');
    await repo.putService('NOW', monthlyPrice: 9.99, currency: '£');
    await repo.putService('Apple TV');
    await repo.setSetting('region', 'GB');
    expect(monthlyTotal(await repo.watchServices().first), '₹948 + £9.99');
  });

  test('prices saved before currencies existed get the region one', () async {
    final db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) => raw.execute('''
CREATE TABLE settings ("key" TEXT NOT NULL PRIMARY KEY, value TEXT NOT NULL);
INSERT INTO settings VALUES ('region', 'GB');
CREATE TABLE user_services (service TEXT NOT NULL PRIMARY KEY, monthly_price REAL,
  updated_at INTEGER NOT NULL, deleted INTEGER NOT NULL DEFAULT 0);
INSERT INTO user_services VALUES ('NOW', 9.99, 1, 0), ('Netflix', NULL, 1, 0);
PRAGMA user_version = 1;
'''),
      ),
    );
    addTearDown(db.close);
    final rows = await (db.select(
      db.userServices,
    )..orderBy([(t) => OrderingTerm(expression: t.service)])).get();
    expect(
      [for (final r in rows) (r.service, r.monthlyPrice, r.currency)],
      [('NOW', 9.99, '£'), ('Netflix', null, null)],
    );
  });
}
