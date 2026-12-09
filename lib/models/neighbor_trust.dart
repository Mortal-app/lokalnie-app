class NeighborTrust {
  static const verifiedLikes = 3;
  static const verifiedListings = 3;

  final int likesCount;
  final int listingCount;

  const NeighborTrust({this.likesCount = 0, this.listingCount = 0});

  factory NeighborTrust.forAuthor(
    String authorName, {
    int likesCount = 0,
    int listingCount = 0,
  }) {
    return NeighborTrust(
      likesCount: likesCount,
      listingCount: listingCount,
    );
  }

  bool get isVerified =>
      likesCount >= verifiedLikes || listingCount >= verifiedListings;

  String get summary {
    if (listingCount <= 0 && likesCount <= 0) {
      return 'Autor ogłoszenia';
    }
    final parts = <String>[];
    if (listingCount > 0) {
      parts.add(listingCount == 1 ? '1 ogłoszenie' : '$listingCount ogłoszeń');
    }
    if (likesCount > 0) {
      parts.add(likesCount == 1 ? '1 polubienie' : '$likesCount polubień');
    }
    return parts.join(' · ');
  }
}
