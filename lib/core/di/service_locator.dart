import 'package:get_it/get_it.dart';

import '../services/api_client.dart';
import '../services/token_storage.dart';

final GetIt sl = GetIt.instance;

/// Dipanggil sekali di main() sebelum runApp.
void setupServiceLocator() {
  sl.registerLazySingleton<TokenStorage>(() => TokenStorage());
  sl.registerLazySingleton<ApiClient>(() => ApiClient(sl<TokenStorage>()));
}