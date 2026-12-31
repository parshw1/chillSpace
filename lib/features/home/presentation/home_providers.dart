import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/home_repository.dart';

final homeRepositoryProvider =
    Provider<HomeRepository>((ref) => MockHomeRepository());

final popularRoomsProvider = FutureProvider(
    (ref) => ref.watch(homeRepositoryProvider).popularRooms());

final activeUsersProvider = FutureProvider(
    (ref) => ref.watch(homeRepositoryProvider).activeUsers());