part of 'filter_imports.dart';

enum SearchSort { nearest, topRated, mostViewed }

/// Search filters, all applied to the returned places (the search API ignores
/// distance and needs text, see FilterRequester).
@immutable
class SearchFilters {
  static const distanceOptions = <double?>[null, 1, 5, 10, 25];

  final SearchSort sort;
  final double? distanceKm;
  final int? catId;
  final String? catName;
  final bool specialOnly;
  final bool rating4Plus;

  const SearchFilters({
    this.sort = SearchSort.nearest,
    this.distanceKm,
    this.catId,
    this.catName,
    this.specialOnly = false,
    this.rating4Plus = false,
  });

  /// Number of filters that narrow results (sort doesn't count).
  int get activeCount =>
      (distanceKm != null ? 1 : 0) + (catId != null ? 1 : 0) + (specialOnly ? 1 : 0) + (rating4Plus ? 1 : 0);

  bool get isDefault => activeCount == 0 && sort == SearchSort.nearest;

  /// True when results can be shown without typing (filter-only browsing).
  bool get canBrowse => catId != null || distanceKm != null || specialOnly || rating4Plus;

  SearchFilters copyWith({
    SearchSort? sort,
    double? Function()? distanceKm,
    int? Function()? catId,
    String? Function()? catName,
    bool? specialOnly,
    bool? rating4Plus,
  }) {
    return SearchFilters(
      sort: sort ?? this.sort,
      distanceKm: distanceKm != null ? distanceKm() : this.distanceKm,
      catId: catId != null ? catId() : this.catId,
      catName: catName != null ? catName() : this.catName,
      specialOnly: specialOnly ?? this.specialOnly,
      rating4Plus: rating4Plus ?? this.rating4Plus,
    );
  }

  List<PlaceModel> apply(List<PlaceModel> places) {
    final list = places.where((p) {
      // The API ignores its distance parameter, so distance is applied here.
      if (distanceKm != null && !(p.distance > 0 && p.distance <= distanceKm!)) return false;
      if (catId != null && p.catId != catId) return false;
      if (specialOnly && !p.isSpecial) return false;
      if (rating4Plus && (p.rate ?? 0) < 4) return false;
      return true;
    }).toList();
    switch (sort) {
      case SearchSort.nearest:
        double d(PlaceModel p) => p.distance > 0 ? p.distance.toDouble() : double.infinity;
        list.sort((a, b) => d(a).compareTo(d(b)));
      case SearchSort.topRated:
        list.sort((a, b) {
          final r = (b.rate ?? 0).compareTo(a.rate ?? 0);
          return r != 0 ? r : b.totalRatings.compareTo(a.totalRatings);
        });
      case SearchSort.mostViewed:
        list.sort((a, b) => b.countView.compareTo(a.countView));
    }
    return list;
  }

  @override
  bool operator ==(Object other) =>
      other is SearchFilters &&
      other.sort == sort &&
      other.distanceKm == distanceKm &&
      other.catId == catId &&
      other.specialOnly == specialOnly &&
      other.rating4Plus == rating4Plus;

  @override
  int get hashCode => Object.hash(sort, distanceKm, catId, specialOnly, rating4Plus);
}
