import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'database/app_database.dart';
import 'security/pin_hasher.dart';

/// Base ouverte au démarrage ; surchargée dans `ProviderScope`.
final appDatabaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('appDatabaseProvider non initialisé'),
);

final pinHasherProvider = Provider<PinHasher>((ref) => const PinHasher());

/// Horloge injectable (epoch ms) pour des tests déterministes.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);
