// ignore_for_file: invalid_use_of_protected_member

part of 'filter_imports.dart';

class FilterController {
  final TextEditingController filter = TextEditingController();
  final FocusNode focusNode = FocusNode();
  late final FilterRequester filterRequester = FilterRequester(params: getParams());
  final GetCatsRequester catsRequester = GetCatsRequester();
  final ObsValue<List<String>> recentObs = ObsValue.withInit(const []);

  /// Current query text, used to switch between discovery and results.
  final ObsValue<String> queryObs = ObsValue.withInit('');

  /// Active search filters (distance → API, the rest applied locally).
  final ObsValue<SearchFilters> filtersObs = ObsValue.withInit(const SearchFilters());

  SearchFilters get filters => filtersObs.getValue();
  final debouncer = Debouncer(milliseconds: 400);

  static const _kRecent = 'recent_searches';
  static const _maxRecent = 8;
  static const minChars = 2;

  FilterController() {
    _loadRecent();
    catsRequester.request(fromRemote: false);
  }

  void dispose() {
    filter.dispose();
    focusNode.dispose();
  }

  void onChanged(String value) {
    final q = value.trim();
    queryObs.setValue(q);
    if (q.isEmpty) {
      // Filter-only browsing keeps showing results without a query.
      filters.canBrowse ? _search('') : filterRequester.reset();
      return;
    }
    // Was 3 chars and never cleared old results when the text was erased.
    if (q.length >= minChars) debouncer.run(() => _search(q));
  }

  void submit(BuildContext context) {
    final q = filter.text.trim();
    if (q.length < minChars) return;
    _search(q);
    _saveRecent(q);
    focusNode.unfocus();
  }

  void searchFor(String q) {
    filter.text = q;
    filter.selection = TextSelection.collapsed(offset: q.length);
    queryObs.setValue(q);
    _search(q);
    _saveRecent(q);
    focusNode.unfocus();
  }

  void clear() {
    filter.clear();
    onChanged('');
    focusNode.requestFocus();
  }

  Future<void> searchRequest(BuildContext context) async {
    final q = filter.text.trim();
    if (q.length >= minChars || filters.canBrowse) await filterRequester.request(params: getParams());
  }

  void _search(String q) => filterRequester.request(params: getParams(q));

  /// Applies new filters; re-queries only when the API needs to (distance
  /// changed, or browsing without text). The rest re-filters locally.
  void setFilters(SearchFilters next) {
    final prev = filters;
    if (next == prev) return;
    filtersObs.setValue(next);
    final q = filter.text.trim();
    final hasQuery = q.length >= minChars;
    if (!hasQuery && !next.canBrowse) {
      filterRequester.reset();
    } else if (next.distanceKm != prev.distanceKm || (!hasQuery && !prev.canBrowse) || filterRequester.data == null) {
      _search(hasQuery ? q : '');
    }
  }

  /// Optimistic favourite toggle. The old version indexed an always-empty
  /// list (`filteredPlacesObs`) and crashed with a RangeError.
  void onFavourite(BuildContext context, int placeId) async {
    final isAuth = context.read<DeviceCubit>().state.model.auth == true;
    if (!isAuth) {
      Utilities.showAuthDialog(context);
      return;
    }
    final list = filterRequester.data;
    // Match by id: results are sorted / filtered, so list positions differ.
    final index = list?.indexWhere((p) => p.id == placeId) ?? -1;
    if (list == null || index < 0) return;
    final place = list[index];
    final wasFav = place.isFav;
    HapticFeedback.lightImpact();
    place.isFav = !wasFav;
    filterRequester.successState(List.of(list));
    final ok = await addToFavourites(wasFav, place.id!, context);
    if (!ok) {
      place.isFav = wasFav;
      final current = filterRequester.data;
      if (current != null) filterRequester.successState(List.of(current));
    }
  }

  Future<bool> addToFavourites(bool isFav, int placeId, BuildContext context) async {
    var data = await getIt<HomeRemoteDataSource>().favourite(AddToFavParams(placeId: placeId));
    return data.when(
      isSuccess: (_) {
        AppSnackBar.showSimpleToast(
          msg: isFav ? Translate.s.itemDeletedFromFav : Translate.s.itemAddedToFav,
          type: ToastType.success,
        );
        return true;
      },
      isError: (error) {
        AppSnackBar.showSimpleToast(msg: error.message);
        return false;
      },
    );
  }

  Future<void> _loadRecent() async {
    final prefs = await SharedPreferences.getInstance();
    recentObs.setValue(prefs.getStringList(_kRecent) ?? const []);
  }

  Future<void> _saveRecent(String q) async {
    final list = [q, ...recentObs.getValue().where((e) => e != q)].take(_maxRecent).toList();
    recentObs.setValue(list);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kRecent, list);
  }

  Future<void> removeRecent(String q) async {
    final list = recentObs.getValue().where((e) => e != q).toList();
    recentObs.setValue(list);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kRecent, list);
  }

  Future<void> clearRecent() async {
    recentObs.setValue(const []);
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kRecent);
  }

  SearchParams getParams([String? q]) => SearchParams(
        showLoader: false,
        search: q ?? filter.text.trim(),
        distanceKm: filters.distanceKm ?? 1000,
      );
}
