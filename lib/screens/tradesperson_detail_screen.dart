import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/tradesperson_marketplace.dart';
import '../theme/widzew_ui.dart';
import '../utils/neighbor_contact.dart';
import '../utils/neighbor_share.dart';
import '../utils/utf8_text_guard.dart';
import '../widgets/app_page_route.dart';
import '../widgets/dialog_text_owner.dart';
import '../widgets/quality_guarantee_badge.dart';
import '../widgets/route_pop_scope.dart';
import '../widgets/verified_tradesperson_badge.dart';
import 'path_photo_gallery_screen.dart';
import 'tradesperson_job_request_screen.dart';
import 'tradesperson_quote_sheet.dart';

class TradespersonDetailScreen extends StatefulWidget {
  final TradespersonListing listing;
  final String clientName;
  final ValueChanged<TradespersonJobRequest> onSubmitJob;
  final ValueChanged<TradespersonReview>? onAddReview;
  final bool isFavorite;
  final VoidCallback? onToggleFavorite;
  final VoidCallback? onOpenPortfolio;
  final VoidCallback? onOpenPriceList;
  final VoidCallback? onActivatePro;
  final VoidCallback? onEditCard;

  const TradespersonDetailScreen({
    super.key,
    required this.listing,
    required this.clientName,
    required this.onSubmitJob,
    this.onAddReview,
    this.isFavorite = false,
    this.onToggleFavorite,
    this.onOpenPortfolio,
    this.onOpenPriceList,
    this.onActivatePro,
    this.onEditCard,
  });

  @override
  State<TradespersonDetailScreen> createState() =>
      _TradespersonDetailScreenState();
}

class _TradespersonDetailScreenState extends State<TradespersonDetailScreen> {
  late List<TradespersonReview> _reviews;
  late bool _favorite;

  TradespersonListing get listing => widget.listing;
  String get clientName => widget.clientName;
  ValueChanged<TradespersonJobRequest> get onSubmitJob => widget.onSubmitJob;
  VoidCallback? get onOpenPortfolio => widget.onOpenPortfolio;
  VoidCallback? get onOpenPriceList => widget.onOpenPriceList;
  VoidCallback? get onEditCard => widget.onEditCard;

  @override
  void initState() {
    super.initState();
    _reviews = List.of(widget.listing.reviews);
    _favorite = widget.isFavorite;
  }

  @override
  void didUpdateWidget(covariant TradespersonDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isFavorite != widget.isFavorite) {
      _favorite = widget.isFavorite;
    }
  }

  bool get _hasQualityGuarantee {
    if (_reviews.isEmpty) return false;
    final sum = _reviews.fold<int>(0, (total, item) => total + item.stars);
    final rating = sum / _reviews.length;
    final positive = _reviews.where((item) => item.isPositive).length;
    return rating > 4.8 && positive >= 5;
  }

  Future<void> _openLink(String raw) async {
    final href = TradespersonCard.normalizeLink(raw);
    if (href.isEmpty) return;
    final uri = Uri.tryParse(href);
    if (uri == null) return;
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  Future<void> _addReview() async {
    var stars = 5;
    var saving = false;
    final created = await showDialog<TradespersonReview>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return DialogTextOwner(
          builder: (dialogContext, controllers, focusNodes) {
            final text = controllers.first;
            return StatefulBuilder(
              builder: (context, setDialogState) {
                return AlertDialog(
                  title: const Text('Opinia o ofercie PRO'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Slider(
                        value: stars.toDouble(),
                        min: 1,
                        max: 5,
                        divisions: 4,
                        label: '$stars / 5',
                        onChanged: (value) {
                          setDialogState(() => stars = value.round());
                        },
                      ),
                      TextField(
                        controller: text,
                        focusNode: focusNodes.first,
                        minLines: 2,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: 'Krótka opinia',
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => popDialogSafely(dialogContext),
                      child: const Text('Anuluj'),
                    ),
                    FilledButton(
                      onPressed: saving
                          ? null
                          : () {
                              setDialogState(() => saving = true);
                              popDialogSafely(
                                dialogContext,
                                TradespersonReview(
                                  listingId: listing.id,
                                  authorName: clientName,
                                  stars: stars,
                                  text: Utf8TextGuard.sanitize(text.text).isEmpty
                                      ? 'Polecam tę ofertę PRO z okolicy.'
                                      : Utf8TextGuard.sanitize(text.text),
                                  createdAt: DateTime.now(),
                                ),
                              );
                            },
                      child: const Text('Zapisz opinię'),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
    if (created == null || !mounted) return;
    setState(() => _reviews = [created, ..._reviews]);
    widget.onAddReview?.call(created);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: Text(
          listing.isMine
              ? 'Twoja wizytówka'
              : (listing.hasTrade ? listing.trade : listing.displayName),
        ),
        actions: [
          IconButton(
            tooltip: 'Udostępnij profil',
            onPressed: () {
              NeighborShare.shareText(
                context,
                text: NeighborShare.tradespersonMessage(listing),
                subject: 'Polecam profil PRO ${listing.displayName}',
                copiedMessage: 'Skopiowano polecenie oferty PRO do schowka.',
              );
            },
            icon: const Icon(Icons.share_outlined),
          ),
          if (widget.onToggleFavorite != null)
            IconButton(
              tooltip: _favorite
                  ? 'Usuń z ulubionych'
                  : 'Dodaj do ulubionych',
              onPressed: () {
                setState(() => _favorite = !_favorite);
                widget.onToggleFavorite?.call();
              },
              icon: Icon(
                _favorite ? Icons.favorite : Icons.favorite_border,
                color: _favorite
                    ? Theme.of(context).colorScheme.primary
                    : null,
              ),
            ),
        ],
      ),
      body: ListView(
        padding: WidzewUi.insetsWide.copyWith(bottom: WidzewUi.fabScrollBottom),
        children: [
          Text(
            listing.displayName,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          if (listing.isMine)
            _MineSummary(
              listing: listing,
              onEditCard: onEditCard,
              onActivatePro: widget.onActivatePro,
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (listing.hasTrade) Chip(label: Text(listing.trade)),
                VerifiedTradespersonBadge(visible: listing.showsVerifiedBadge),
                QualityGuaranteeBadge(visible: _hasQualityGuarantee),
                if (listing.companyVerified)
                  const Chip(label: Text('NIP / dowód')),
                Chip(label: Text(listing.proStatusLabel)),
              ],
            ),
          const SizedBox(height: 16),
          Text(listing.description),
          const SizedBox(height: 8),
          Text(
            'Stawka: ${listing.rateLabel}',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 16),
          if (listing.isPro && listing.phone.isNotEmpty) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.phone_outlined),
              title: Text(listing.phone),
              subtitle: Text(
                listing.isMine
                    ? 'Numer z Twojej wizytówki — nie kopiuj do ogłoszeń poza aplikacją'
                    : 'Numer z profilu PRO — nie kopiuj do ogłoszeń poza aplikacją',
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () =>
                        NeighborContact.callNumber(context, listing.phone),
                    icon: const Icon(Icons.call_outlined),
                    label: const Text('Zadzwoń'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => NeighborContact.sendSmsToNumber(
                      context,
                      listing.phone,
                      body:
                          'Cześć! Piszę z aplikacji Lokalnie w sprawie usługi „${listing.trade}”.',
                    ),
                    icon: const Icon(Icons.sms_outlined),
                    label: const Text('SMS'),
                  ),
                ),
              ],
            ),
          ] else
            Card(
              child: Padding(
                padding: WidzewUi.insets,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      listing.isPro
                          ? 'Numer telefonu jest ukryty w katalogu. Skorzystaj z formularza zleceń w aplikacji.'
                          : 'Bez aktywnego abonamentu PRO oferta nie udostępnia numeru i nie publikuje wizytówki.',
                    ),
                    if (widget.onActivatePro != null && !listing.isMine) ...[
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        key: const ValueKey('activate-pro-detail'),
                        onPressed: widget.onActivatePro,
                        icon: const Icon(Icons.workspace_premium_outlined),
                        label: const Text('Aktywuj abonament PRO'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          if (listing.website.trim().isNotEmpty)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.language_outlined),
              title: const Text('Strona WWW'),
              subtitle: Text(listing.website),
              onTap: () => _openLink(listing.website),
            ),
          if (listing.socialUrl.trim().isNotEmpty)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.share_outlined),
              title: const Text('Social media'),
              subtitle: Text(listing.socialUrl),
              onTap: () => _openLink(listing.socialUrl),
            ),
          if (!listing.isMine) ...[
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                TradespersonQuoteSheet.show(
                  context,
                  listing: listing,
                  clientName: clientName,
                  onSubmit: onSubmitJob,
                );
              },
              icon: const Icon(Icons.request_quote_outlined),
              label: const Text('Poproś o wycenę'),
            ),
          ],
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Zdjęcia moich prac',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (listing.isMine && onOpenPortfolio != null)
                TextButton(
                  onPressed: onOpenPortfolio,
                  child: const Text('Edytuj'),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (listing.portfolio.isEmpty)
            const Text('Brak zdjęć realizacji Przed / Po.')
          else
            PortfolioRealizationStrip(
              photos: listing.portfolio,
              onOpenAt: (index) {
                Navigator.of(context).push(
                  AppPageRoute<void>(
                    builder: (_) => PathPhotoGalleryScreen(
                      photos: listing.portfolio,
                      initialIndex: index,
                    ),
                  ),
                );
              },
            ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Orientacyjny Cennik',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (listing.isMine && onOpenPriceList != null)
                TextButton(
                  onPressed: onOpenPriceList,
                  child: const Text('Edytuj'),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (listing.priceList.isEmpty)
            const Text('Brak stawek. Cennik uzupełnisz w profilu PRO.')
          else
            Card(
              child: Table(
                columnWidths: const {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(1),
                },
                children: [
                  const TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: Text(
                          'Usługa',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: Text(
                          'Stawka',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  for (final item in listing.priceList)
                    TableRow(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(item.service),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(item.rate),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Opinie mieszkańców',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (!listing.isMine)
                TextButton(
                  onPressed: _addReview,
                  child: const Text('Dodaj opinię'),
                ),
            ],
          ),
          if (_reviews.isEmpty)
            const Text('Brak opinii. Bądź pierwszy.')
          else ...[
            Text(
              '${( _reviews.fold<int>(0, (total, item) => total + item.stars) / _reviews.length).toStringAsFixed(1)} ★ · ${_reviews.length} opinii'
              '${_hasQualityGuarantee ? ' · Gwarancja Jakości Lokalnie' : ''}',
            ),
            const SizedBox(height: 8),
            for (final review in _reviews.take(5))
              ListTile(
                key: ValueKey(
                  'review-${review.listingId}-${review.authorName}-${review.createdAt.toIso8601String()}',
                ),
                contentPadding: EdgeInsets.zero,
                title: Text('${review.stars}/5 · ${review.authorName}'),
                subtitle: Text(review.text),
              ),
          ],
          if (!listing.isMine) ...[
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  AppPageRoute<void>(
                    builder: (_) => TradespersonJobRequestScreen(
                      listing: listing,
                      clientName: clientName,
                      onSubmit: onSubmitJob,
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.assignment_outlined),
              label: const Text('Wyślij zlecenie w aplikacji'),
            ),
          ],
        ],
      ),
    );
  }
}

class _MineSummary extends StatelessWidget {
  final TradespersonListing listing;
  final VoidCallback? onEditCard;
  final VoidCallback? onActivatePro;

  const _MineSummary({
    required this.listing,
    required this.onEditCard,
    required this.onActivatePro,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final specialty = listing.hasTrade
        ? listing.trade
        : 'Uzupełnij kategorię w edycji wizytówki PRO';
    final visibility = listing.isPro
        ? 'Oferta i kontakt są widoczne w katalogu dla klientów.'
        : 'Oferta i kontakt nie są widoczne dla klientów. Aktywuj PRO, aby publikować wizytówkę.';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _InfoRow(
          icon: Icons.handyman_outlined,
          label: 'Kategoria',
          value: specialty,
        ),
        if (listing.subDistrict.trim().isNotEmpty)
          _InfoRow(
            icon: Icons.place_outlined,
            label: 'Okolica',
            value: listing.subDistrict.trim(),
          ),
        _InfoRow(
          icon: Icons.workspace_premium_outlined,
          label: 'Abonament',
          value: listing.proStatusLabel,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            visibility,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            Chip(label: Text(listing.proStatusLabel)),
            VerifiedTradespersonBadge(visible: listing.showsVerifiedBadge),
            if (listing.companyVerified)
              const Chip(label: Text('NIP / dowód')),
          ],
        ),
        const SizedBox(height: 12),
        if (onEditCard != null)
          FilledButton.icon(
            key: const ValueKey('edit-tradesperson-card'),
            onPressed: onEditCard,
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Edytuj wizytówkę'),
          ),
        if (onActivatePro != null && !listing.isPro) ...[
          const SizedBox(height: 8),
          OutlinedButton.icon(
            key: const ValueKey('activate-pro-mine-summary'),
            onPressed: onActivatePro,
            icon: const Icon(Icons.workspace_premium_outlined),
            label: const Text('Aktywuj abonament PRO'),
          ),
        ],
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(value, style: theme.textTheme.bodyLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
