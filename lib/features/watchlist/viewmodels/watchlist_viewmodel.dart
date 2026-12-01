
import 'package:get/get.dart';

import '../../../data/models/watchlist_model.dart';
import '../../../data/repositories/watchlist_repository.dart';

class WatchlistViewModel extends GetxController {
  final WatchlistRepository _repository =
      LocalWatchlistRepository();

  final watchlists = <WatchlistModel>[].obs;
  final selectedIndex = 0.obs;
  final isLoading = true.obs;

  WatchlistModel get selectedWatchlist =>
      watchlists[selectedIndex.value];

  @override
  void onInit() {
    super.onInit();
    loadWatchlists();
  }

  Future<void> loadWatchlists() async {
    try {
      isLoading.value = true;

      final savedWatchlists =
          await _repository.fetchWatchlists();

      if (savedWatchlists.isEmpty) {
        watchlists.assignAll(_defaultWatchlists());
        await _saveWatchlists();
      } else {
        watchlists.assignAll(savedWatchlists);
      }

      selectedIndex.value = 0;
    } catch (e) {
      watchlists.assignAll(_defaultWatchlists());
    } finally {
      isLoading.value = false;
    }
  }

  List<WatchlistModel> _defaultWatchlists() {
    return [
      WatchlistModel(
        id: '1',
        name: 'My Watchlist',
        symbols: ['RELIANCE', 'TCS', 'INFY'],
      ),
      WatchlistModel(
        id: '2',
        name: 'Banking',
        symbols: ['HDFCBANK', 'ICICIBANK', 'SBIN'],
      ),
    ];
  }

  Future<void> _saveWatchlists() async {
    await _repository.saveWatchlists(watchlists.toList());
  }

  void selectWatchlist(int index) {
    if (index >= 0 && index < watchlists.length) {
      selectedIndex.value = index;
    }
  }

  Future<void> createWatchlist(String name) async {
    if (name.trim().isEmpty) return;

    watchlists.add(
      WatchlistModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: name.trim(),
        symbols: [],
      ),
    );

    selectedIndex.value = watchlists.length - 1;

    await _saveWatchlists();
  }

  Future<void> renameWatchlist(String name) async {
    if (name.trim().isEmpty || watchlists.isEmpty) return;

    selectedWatchlist.name = name.trim();
    watchlists.refresh();

    await _saveWatchlists();
  }

  Future<void> deleteWatchlist() async {
    if (watchlists.length <= 1) return;

    watchlists.removeAt(selectedIndex.value);

    if (selectedIndex.value >= watchlists.length) {
      selectedIndex.value = watchlists.length - 1;
    }

    await _saveWatchlists();
  }

  Future<void> addStock(String symbol) async {
    if (watchlists.isEmpty) return;

    if (!selectedWatchlist.symbols.contains(symbol)) {
      selectedWatchlist.symbols.add(symbol);
      watchlists.refresh();

      await _saveWatchlists();
    }
  }

  Future<void> removeStock(String symbol) async {
    if (watchlists.isEmpty) return;

    selectedWatchlist.symbols.remove(symbol);
    watchlists.refresh();

    await _saveWatchlists();
  }

  Future<void> reorderStocks(
    int oldIndex,
    int newIndex,
  ) async {
    if (watchlists.isEmpty) return;

    final symbols = selectedWatchlist.symbols;

    if (newIndex > oldIndex) {
      newIndex--;
    }

    if (oldIndex < 0 ||
        oldIndex >= symbols.length ||
        newIndex < 0 ||
        newIndex >= symbols.length) {
      return;
    }

    final item = symbols.removeAt(oldIndex);
    symbols.insert(newIndex, item);

    watchlists.refresh();

    await _saveWatchlists();
  }
}
