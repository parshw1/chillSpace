import '../domain/model.dart';

abstract class HomeRepository {
  Future<List<Room>> popularRooms();
  Future<List<ActiveUser>> activeUsers();
}

class MockHomeRepository implements HomeRepository {
  @override
  Future<List<Room>> popularRooms() async => const [
        (name: 'Gaming', emoji: '🎮', online: '12.4k'),
        (name: 'Chill Zone', emoji: '😊', online: '8.7k'),
        (name: 'Anime', emoji: '🌸', online: '6.1k'),
      ];

  @override
  Future<List<ActiveUser>> activeUsers() async => const [
        (name: 'nova', avatar: '🦊'),
        (name: 'pixel', avatar: '🐼'),
        (name: 'echo', avatar: '🐸'),
        (name: 'mochi', avatar: '🐱'),
        (name: 'boo', avatar: '👻'),
      ];
}