import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../data/transport_repository.dart';
import '../domain/transport_models.dart';

final transportRepositoryProvider = Provider<TransportRepository>((ref) {
  return TransportRepository(ref.watch(appDatabaseProvider));
});

final transportMethodsProvider = StreamProvider<List<TransportMethod>>((ref) {
  return ref.watch(transportRepositoryProvider).watchMethods();
});

final transportLocationsProvider =
    StreamProvider<List<TransportLocation>>((ref) {
  return ref.watch(transportRepositoryProvider).watchLocations();
});

final frequentRoutesProvider = StreamProvider<List<FrequentRoute>>((ref) {
  return ref.watch(transportRepositoryProvider).watchFrequentRoutes();
});
