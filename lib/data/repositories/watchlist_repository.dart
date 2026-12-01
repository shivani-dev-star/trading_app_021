
import 'dart:convert';

import '../../core/services/storage_service.dart';
import '../models/watchlist_model.dart';

abstract interface class WatchlistRepository {
  Future<List<WatchlistModel>> fetchWatchlists();

  Future<void> saveWatchlists(List<WatchlistModel> watchlists);
}

class LocalWatchlistRepository implements WatchlistRepository {
  static const String _watchlistsKey = 'saved_watchlists';

  @override
  Future<List<WatchlistModel>> fetchWatchlists() async {
    final savedData = StorageService.getString(_watchlistsKey);

    if (savedData == null || savedData.isEmpty) {
      return [];
    }

    final List<dynamic> decoded = jsonDecode(savedData);

    return decoded
        .map(
          (item) => WatchlistModel.fromJson(
            Map<String, dynamic>.from(item),
          ),
        )
        .toList();
  }

  @override
  Future<void> saveWatchlists(
    List<WatchlistModel> watchlists,
  ) async {
    final jsonData = jsonEncode(
      watchlists.map((watchlist) => watchlist.toJson()).toList(),
    );

    await StorageService.setString(_watchlistsKey, jsonData);
  }
}
