/// One provider as the listing screens need it.
///
/// Everything here is read from a `ServiceProviders` document or from a count
/// over `Bookings`. Nothing is defaulted to a plausible value: when a field is
/// absent the label says so, so a tile can never print a number the database
/// does not hold.
class ProviderListingItem {
  final String id;
  final String name;
  final String trade;
  final String radius;
  final String experience;
  final String hours;
  final double? rate;
  final bool isVerified;

  /// Completed bookings, or null while the count is still loading. A null count
  /// is not zero: the tile hides the line instead of claiming "New on Fixit".
  final int? completedJobs;

  const ProviderListingItem({
    required this.id,
    required this.name,
    required this.trade,
    required this.radius,
    required this.experience,
    required this.hours,
    required this.rate,
    required this.isVerified,
    required this.completedJobs,
  });

  factory ProviderListingItem.fromDocument(
    Map<String, dynamic> doc, {
    int? completedJobs,
  }) {
    final String rawRate = (doc['hourlyPay'] ?? '').toString().trim();
    final double? parsedRate = double.tryParse(rawRate);
    return ProviderListingItem(
      id: (doc['id'] ?? '').toString(),
      name: _text(doc['name'], fallback: 'Service provider'),
      // serviceArea holds the trade (the sign-up screen writes it from the
      // Services list). Two direct-added documents hold a place name instead;
      // they render exactly as stored rather than being corrected here.
      trade: _text(doc['serviceArea']),
      // serviceTypes holds the travel radius, not a type.
      radius: _radius(doc['serviceTypes']),
      experience: _text(doc['experience']),
      hours: _hours(doc['workingFrom'], doc['workingTo']),
      rate: (parsedRate != null && parsedRate > 0) ? parsedRate : null,
      isVerified: doc['isVerified'] == true,
      completedJobs: completedJobs,
    );
  }

  bool get hasRate => rate != null;

  /// "₹333" when a rate exists, otherwise the words the design uses.
  String get rateLabel {
    final double? value = rate;
    if (value == null) return 'Rate on request';
    if (value == value.roundToDouble()) return '₹${value.toStringAsFixed(0)}';
    return '₹${value.toStringAsFixed(2)}';
  }

  /// "Plumbing · 20+ km", or whichever half exists.
  String get metaLabel {
    final List<String> parts = <String>[
      trade.isEmpty ? 'Service provider' : trade,
      if (radius.isNotEmpty) radius,
    ];
    return parts.join(' · ');
  }

  /// "5 jobs done · 2-4 yrs", "New on Fixit · 2-4 yrs", or empty while the
  /// count is unknown.
  String get trustLabel {
    final int? jobs = completedJobs;
    if (jobs == null) return '';
    final String proof = jobs > 0
        ? '$jobs ${jobs == 1 ? 'job' : 'jobs'} done'
        : 'New on Fixit';
    return experience.isEmpty ? proof : '$proof · $experience';
  }

  /// True when the trust line leads with the "New on Fixit" words, so the tile
  /// can colour that half differently.
  bool get isNew => completedJobs == 0;

  static String _text(Object? value, {String fallback = ''}) {
    final String text = (value ?? '').toString().trim();
    return text.isEmpty ? fallback : text;
  }

  /// "20+ k.m" is stored as typed; the screen prints "20+ km".
  static String _radius(Object? value) {
    final String text = (value ?? '').toString().trim();
    if (text.isEmpty) return '';
    return text.replaceAll('k.m', 'km').replaceAll('k.m.', 'km');
  }

  /// "09:40" and "23:29" become "9:40 AM – 11:29 PM". Anything that is not two
  /// parseable times is dropped rather than printed as a half range.
  static String _hours(Object? from, Object? to) {
    final String? start = _clock(from);
    final String? end = _clock(to);
    if (start == null || end == null) return '';
    return '$start – $end';
  }

  static String? _clock(Object? value) {
    final String raw = (value ?? '').toString().trim();
    if (raw.isEmpty) return null;
    final List<String> parts = raw.split(':');
    if (parts.length != 2) return null;
    final int? hour24 = int.tryParse(parts[0]);
    final int? minute = int.tryParse(parts[1]);
    if (hour24 == null || minute == null) return null;
    if (hour24 < 0 || hour24 > 23 || minute < 0 || minute > 59) return null;
    final String suffix = hour24 < 12 ? 'AM' : 'PM';
    int hour12 = hour24 % 12;
    if (hour12 == 0) hour12 = 12;
    return '$hour12:${minute.toString().padLeft(2, '0')} $suffix';
  }

  /// Cheapest first, the app's existing default sort. Providers with no rate
  /// sort last rather than being treated as free.
  static List<ProviderListingItem> cheapestFirst(
    List<ProviderListingItem> items,
  ) {
    final List<ProviderListingItem> sorted = List<ProviderListingItem>.of(items);
    sorted.sort((ProviderListingItem a, ProviderListingItem b) {
      final double? left = a.rate;
      final double? right = b.rate;
      if (left == null && right == null) return a.name.compareTo(b.name);
      if (left == null) return 1;
      if (right == null) return -1;
      return left.compareTo(right);
    });
    return sorted;
  }
}
