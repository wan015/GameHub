import 'package:flutter/foundation.dart';

import '../data/dummy_games.dart';
import '../models/game.dart';

class GameProvider extends ChangeNotifier {
  final List<Game> _games = dummyGames;
  final Set<String> _favoriteIds = {};
  String _query = '';
  String _selectedGenre = 'All';

  List<Game> get games => List.unmodifiable(_games);
  String get selectedGenre => _selectedGenre;
  String get query => _query;

  List<String> get genres => const ['All', 'Action', 'Adventure', 'RPG', 'Racing'];

  List<Game> get filteredGames {
    return _games.where((game) {
      final matchesQuery = game.title.toLowerCase().contains(_query.toLowerCase());
      final matchesGenre = _selectedGenre == 'All' || game.genre == _selectedGenre;
      return matchesQuery && matchesGenre;
    }).toList();
  }

  List<Game> get favoriteGames =>
      _games.where((game) => _favoriteIds.contains(game.id)).toList();

  bool isFavorite(String id) => _favoriteIds.contains(id);

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void selectGenre(String genre) {
    _selectedGenre = genre;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    if (!_favoriteIds.add(id)) {
      _favoriteIds.remove(id);
    }
    notifyListeners();
  }
}
