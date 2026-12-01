import 'dart:async';

import 'package:flutter/material.dart';

import '../models/tradesperson_marketplace.dart';
import '../theme/widzew_ui.dart';
import '../utils/flutter_runtime.dart';
import '../widgets/app_page_route.dart';
import '../widgets/app_pull_refresh.dart';
import '../widgets/empty_announcements.dart';
import '../widgets/route_pop_scope.dart';
import '../widgets/tradesperson_listing_card.dart';
import 'neighbor_help_board_screen.dart';
import 'tradesperson_detail_screen.dart';

class TradespersonCatalogScreen extends StatefulWidget {
  final TradespersonAccount account;
  final String clientName;
  final List<NeighborHelpPost> helpPosts;
  final List<TradespersonReview> reviews;
  final List<String> favoriteListingIds;
  final int catalogTabIndex;
  final ValueChanged<TradespersonJobRequest> onSubmitJob;
  final ValueChanged<TradespersonReview>? onAddReview;
  final VoidCallback onOpenSubscription;
  final VoidCallback onPublishMine;
  final ValueChanged<NeighborHelpPost> onAddHelpPost;
  final ValueChanged<NeighborHelpPost> onAcceptHelpPost;
  final ValueChanged<String> onToggleFavorite;
  final List<String> searchHistory;
  final ValueChanged<String>? onRecordSearch;
  final ValueChanged<String>? onRemoveSearch;
  final VoidCallback? onOpenPortfolio;
  final VoidCallback? onOpenPriceList;
  final VoidCallback? onOpenCard;
  final Future<void> Function()? onRefresh;

  const TradespersonCatalogScreen({
    super.key,
    required this.account,
    required this.clientName,
    required this.helpPosts,
    this.reviews = const [],
    this.favoriteListingIds = const [],
    this.catalogTabIndex = 0,
    required this.onSubmitJob,
    this.onAddReview,
    required this.onOpenSubscription,
    required this.onPublishMine,
    required this.onAddHelpPost,
    required this.onAcceptHelpPost,
    required this.onToggleFavorite,
    this.searchHistory = const [],
    this.onRecordSearch,
    this.onRemoveSearch,
    this.onOpenPortfolio,
    this.onOpenPriceList,
    this.onOpenCard,
    this.onRefresh,
  });

  @override
  State<TradespersonCatalogScreen> createState() =>
      _TradespersonCatalogScreenState();
}

class _TradespersonCatalogScreenState extends State<TradespersonCatalogScreen>
    with SingleTickerProviderStateMixin {
  String _searchQuery = '';
  late final TextEditingController _search;
  late final TabController _tabs;
  Timer? _searchDebounce;
  var _tabIndex = 0;
  var _listingsStamp = 0;
  var _favoritesStamp = 0;
  List<TradespersonListing> _cachedListings = const [];
  List<TradespersonListing> _cachedFavorites = const [];

  @override
  void initState() {
    super.initState();
    _search = TextEditingController();
    _tabIndex = widget.catalogTabIndex.clamp(0, 2);
    _tabs = TabController(
      length: 3,
      vsync: this,
      initialIndex: _tabIndex,
    );
    _tabs.addListener(() {
      if (!mounted || _tabs.indexIsChanging) return;
      if (_tabIndex == _tabs.index) return;
      setState(() => _tabIndex = _tabs.index);
    });
  }

  @override
  void didUpdateWidget(covariant TradespersonCatalogScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.catalogTabIndex != widget.catalogTabIndex) {
      _tabs.animateTo(widget.catalogTabIndex.clamp(0, 2));
    }
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _tabs.dispose();
    _search.dispose();
    super.dispose();
  }

  List<TradespersonListing> _visibleListings() {
    return TradespersonCatalog.visible(
      widget.account,
      extraReviews: widget.reviews,
    );
  }

  List<TradespersonListing> _filterListings(List<TradespersonListing> all) {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return all;
    return all.where((item) {
      final haystack =
          '${item.displayName} ${item.trade} ${item.description} ${item.subDistrict}'
              .toLowerCase();
      return haystack.contains(query);
    }).toList();
  }

  List<TradespersonListing> _ensureVisibleListings(
    List<TradespersonListing> all,
  ) {
    final stamp = Object.hash(
      all.length,
      _searchQuery,
      Object.hashAll(all.map((item) => item.id)),
      Object.hashAll(widget.favoriteListingIds),
    );
    if (stamp == _listingsStamp) return _cachedListings;
    _listingsStamp = stamp;
    _cachedListings = _filterListings(all);
    return _cachedListings;
  }

  Future<void> _reload() {
    return widget.onRefresh?.call() ?? AppPullRefresh.settle();
  }

  List<TradespersonListing> _favoriteListings(List<TradespersonListing> all) {
    final stamp = Object.hash(
      all.length,
      Object.hashAll(all.map((item) => item.id)),
      Object.hashAll(widget.favoriteListingIds),
    );
    if (stamp == _favoritesStamp) return _cachedFavorites;
    _favoritesStamp = stamp;
    _cachedFavorites = all
        .where((item) => widget.favoriteListingIds.contains(item.id))
        .toList(growable: false);
    return _cachedFavorites;
  }

  void _openListing(TradespersonListing listing) {
    Navigator.of(context).push(
      AppPageRoute<void>(
        builder: (_) => TradespersonDetailScreen(
          listing: listing,
          clientName: widget.clientName,
          onSubmitJob: widget.onSubmitJob,
          onAddReview: widget.onAddReview,
          isFavorite: widget.favoriteListingIds.contains(listing.id),
          onToggleFavorite: () => widget.onToggleFavorite(listing.id),
          onOpenPortfolio: listing.isMine ? widget.onOpenPortfolio : null,
          onOpenPriceList: listing.isMine ? widget.onOpenPriceList : null,
          onActivatePro: listing.isMine && !listing.isPro
              ? widget.onOpenSubscription
              : null,
          onEditCard: listing.isMine ? widget.onOpenCard : null,
        ),
      ),
    );
  }

  void _applySearch(String value, {bool record = false}) {
    setState(() => _searchQuery = value);
    _search.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
    if (record) widget.onRecordSearch?.call(value);
  }

  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    if (isFlutterWidgetTest) {
      setState(() {
        _searchQuery = value;
        _listingsStamp = 0;
      });
      return;
    }
    _searchDebounce = Timer(WidzewUi.searchDebounce, () {
      if (!mounted || _searchQuery == value) return;
      setState(() {
        _searchQuery = value;
        _listingsStamp = 0;
      });
    });
  }

  Widget _listingCard(TradespersonListing listing) {
    return TradespersonListingCard(
      key: ValueKey('listing-${listing.id}'),
      listing: listing,
      isFavorite: widget.favoriteListingIds.contains(listing.id),
      onOpen: () => _openListing(listing),
      onToggleFavorite: () => widget.onToggleFavorite(listing.id),
      onActivatePro: listing.isMine && !listing.isPro
          ? widget.onOpenSubscription
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final allListings = _visibleListings();
    final listings = _ensureVisibleListings(allListings);
    final favorites = _favoriteListings(allListings);
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: const Text('Katalog Fachowców'),
        bottom: TabBar(
          controller: _tabs,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          dividerColor: Colors.transparent,
          labelPadding: const EdgeInsets.symmetric(horizontal: 16),
          labelStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: Colors.white,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Colors.white,
          ),
          overlayColor: WidgetStatePropertyAll(
            Colors.white.withValues(alpha: 0.16),
          ),
          tabs: const [
            Tab(text: 'Katalog'),
            Tab(text: 'Szukam Fachowca'),
            Tab(text: 'Ulubieni'),
          ],
        ),
      ),
      floatingActionButton: WidzewUi.maybeSafeFab(
        _tabIndex == 0 && widget.account.isTradesperson
            ? FloatingActionButton.extended(
                onPressed: widget.account.canPublishListing
                    ? widget.onPublishMine
                    : widget.onOpenSubscription,
                icon: const Icon(Icons.add),
                label: const Text('Publikuj ofertę'),
              )
            : null,
      ),
      body: TabBarView(
        controller: _tabs,
        children: [
          AppPullRefresh(
            indicatorKey: const ValueKey('catalog-refresh'),
            onRefresh: _reload,
            child: CustomScrollView(
            scrollCacheExtent: WidzewUi.listCacheExtent,
            shrinkWrap: false,
            physics: AppPullRefresh.physics,
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    widget.account.freeProForEveryone
                        ? 'Fachowcy w Twojej okolicy. Funkcje PRO są obecnie odblokowane bezpłatnie dla wszystkich na start.'
                        : 'Fachowcy w Twojej okolicy. W katalogu tylko wykonawcy z aktywnym abonamentem PRO.',
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                sliver: SliverToBoxAdapter(
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _search,
                    builder: (context, value, _) {
                      return TextField(
                        controller: _search,
                        textInputAction: TextInputAction.search,
                        decoration: InputDecoration(
                          hintText: 'Szukaj fachowca (np. hydraulik, zamek)',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: value.text.isEmpty
                              ? null
                              : IconButton(
                                  tooltip: 'Wyczyść',
                                  icon: const Icon(Icons.close),
                                  onPressed: () => _applySearch(''),
                                ),
                        ),
                        onChanged: _onSearchChanged,
                        onSubmitted: (value) =>
                            _applySearch(value, record: true),
                      );
                    },
                  ),
                ),
              ),
              if (widget.searchHistory.isNotEmpty &&
                  _searchQuery.trim().isEmpty)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ostatnie wyszukiwania',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        const SizedBox(height: 4),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            for (final phrase in widget.searchHistory.take(5))
                              InputChip(
                                label: Text(phrase),
                                onPressed: () =>
                                    _applySearch(phrase, record: true),
                                onDeleted: widget.onRemoveSearch == null
                                    ? null
                                    : () => widget.onRemoveSearch!(phrase),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              if (widget.account.isTradesperson)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  sliver: SliverToBoxAdapter(
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.workspace_premium_outlined),
                      title: Text(
                        'Twój status PRO: ${widget.account.subscriptionStatusLabel}',
                      ),
                      subtitle: Text(
                        widget.account.isProActive
                            ? (widget.account.listingPublished
                                  ? 'Oferta jest widoczna w katalogu'
                                  : 'Możesz opublikować ofertę')
                            : 'Kontakt i wysoka pozycja wymagają aktywnego PRO',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: widget.onOpenSubscription,
                    ),
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              if (listings.isEmpty)
                SliverPadding(
                  padding: WidzewUi.insetsWide,
                  sliver: SliverToBoxAdapter(
                    child: EmptyAnnouncements(
                      message: _searchQuery.trim().isEmpty
                          ? 'Nie ma jeszcze wizytówek fachowców. Gdy ktoś opublikuje ofertę, pojawi się tutaj.'
                          : 'Nie znaleziono fachowców dla tej frazy.',
                      hint: _searchQuery.trim().isEmpty
                          ? 'Opublikuj pierwszą ofertę albo wróć później — tablica działa bez katalogu.'
                          : 'Zmień frazę albo wyczyść wyszukiwanie.',
                      icon: Icons.handyman_outlined,
                      onResetFilters: _searchQuery.trim().isEmpty
                          ? null
                          : () => _applySearch(''),
                      resetLabel: 'Wyczyść wyszukiwanie',
                      onAddAnnouncement: widget.account.isTradesperson
                          ? (widget.account.canPublishListing
                                ? widget.onPublishMine
                                : widget.onOpenSubscription)
                          : null,
                      actionLabel: 'Publikuj ofertę',
                      actionIcon: Icons.add,
                    ),
                  ),
                )
              else
                SliverPadding(
                  key: const ValueKey('tradesperson-catalog-list'),
                  padding: const EdgeInsets.fromLTRB(
                    16,
                    0,
                    16,
                    WidzewUi.fabScrollBottom + 24,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _listingCard(listings[index]),
                      childCount: listings.length,
                      addAutomaticKeepAlives: false,
                      addRepaintBoundaries: true,
                      findChildIndexCallback: (key) {
                        if (key is! ValueKey<String>) return null;
                        final id = key.value.replaceFirst('listing-', '');
                        for (var i = 0; i < listings.length; i++) {
                          if (listings[i].id == id) return i;
                        }
                        return null;
                      },
                    ),
                  ),
                ),
            ],
          ),
          ),
          NeighborHelpBoardScreen(
            posts: widget.helpPosts,
            isProActive: widget.account.isProActive,
            clientName: widget.clientName,
            tradespersonName: widget.account.card.displayName.isEmpty
                ? widget.clientName
                : widget.account.card.displayName,
            onAdd: widget.onAddHelpPost,
            onAccept: widget.onAcceptHelpPost,
            onNeedSubscription: widget.onOpenSubscription,
            onRefresh: widget.onRefresh,
          ),
          AppPullRefresh(
            indicatorKey: const ValueKey('catalog-favorites-refresh'),
            onRefresh: _reload,
            child: CustomScrollView(
            scrollCacheExtent: WidzewUi.listCacheExtent,
            shrinkWrap: false,
            physics: AppPullRefresh.physics,
            slivers: [
              const SliverPadding(
                padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    'Ulubieni Fachowcy — Twoi zapisani, zaufani wykonawcy z okolicy.',
                  ),
                ),
              ),
              if (favorites.isEmpty)
                SliverPadding(
                  padding: WidzewUi.insetsWide,
                  sliver: SliverToBoxAdapter(
                    child: EmptyAnnouncements(
                      message:
                          'Brak ulubionych. Dodaj fachowca serduszkiem na karcie lub w profilu.',
                      hint:
                          'Otwórz katalog i zapisz zaufanego wykonawcę z okolicy.',
                      icon: Icons.favorite_border,
                      onAddAnnouncement: () => _tabs.animateTo(0),
                      actionLabel: 'Przeglądaj katalog',
                      actionIcon: Icons.handyman_outlined,
                    ),
                  ),
                )
              else
                SliverPadding(
                  key: const ValueKey('tradesperson-favorites-list'),
                  padding: const EdgeInsets.fromLTRB(
                    16,
                    0,
                    16,
                    WidzewUi.fabScrollBottom + 24,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _listingCard(favorites[index]),
                      childCount: favorites.length,
                      addAutomaticKeepAlives: false,
                      addRepaintBoundaries: true,
                    ),
                  ),
                ),
            ],
          ),
          ),
        ],
      ),
    );
  }
}
