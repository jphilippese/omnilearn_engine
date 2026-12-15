import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/bootstrap.dart';
import 'core/content/seed/seed_importer.dart';
import 'core/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Licences des polices embarquées, affichées avec les autres licences.
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(
      ['AtkinsonHyperlegible'],
      await rootBundle.loadString('assets/fonts/AtkinsonHyperlegible-OFL.txt'),
    );
    yield LicenseEntryWithLineBreaks(
      ['NotoSans'],
      await rootBundle.loadString('assets/fonts/NotoSans-OFL.txt'),
    );
  });
  final database = await openAppDatabase();
  await SeedImporter(database).importFromAssets(rootBundle);
  runApp(
    ProviderScope(
      overrides: [appDatabaseProvider.overrideWithValue(database)],
      child: const OmniLearnApp(),
    ),
  );
}
