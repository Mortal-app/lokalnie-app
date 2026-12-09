import 'package:flutter/material.dart';

import '../models/tradesperson_marketplace.dart';
import '../theme/widzew_ui.dart';
import '../utils/neighbor_contact.dart';
import 'quality_guarantee_badge.dart';
import 'verified_tradesperson_badge.dart';

class TradespersonListingCard extends StatelessWidget {
  static const cardMargin = EdgeInsets.only(bottom: 14);

  final TradespersonListing listing;
  final bool isFavorite;
  final VoidCallback onOpen;
  final VoidCallback onToggleFavorite;
  final VoidCallback? onActivatePro;

  const TradespersonListingCard({
    super.key,
    required this.listing,
    required this.isFavorite,
    required this.onOpen,
    required this.onToggleFavorite,
    this.onActivatePro,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final outline = scheme.outline.withValues(alpha: 0.7);

    return RepaintBoundary(
      child: Card(
        key: ValueKey('tradesperson-${listing.id}'),
        margin: cardMargin,
        elevation: 0,
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: WidzewUi.borderRadius,
          side: BorderSide(color: outline, width: 1.2),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          borderRadius: WidzewUi.borderRadius,
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Header(
                  name: listing.displayName,
                  isFavorite: isFavorite,
                  onToggleFavorite: onToggleFavorite,
                ),
                const SizedBox(height: 8),
                if (_metaLine(listing).isNotEmpty)
                  Text(
                    _metaLine(listing),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                if (listing.description.trim().isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    listing.description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
                const SizedBox(height: 12),
                Wrap(
                  key: ValueKey('tradesperson-badges-${listing.id}'),
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(
                      avatar: Icon(
                        Icons.workspace_premium,
                        size: 16,
                        color: listing.isPro
                            ? scheme.primary
                            : scheme.onSurfaceVariant,
                      ),
                      label: Text(listing.proStatusLabel),
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    VerifiedTradespersonBadge(
                      visible: listing.showsVerifiedBadge,
                      compact: true,
                    ),
                    QualityGuaranteeBadge(
                      visible: listing.hasQualityGuarantee,
                      compact: true,
                    ),
                    if (listing.isMine) const Chip(label: Text('Twoja oferta')),
                  ],
                ),
                const SizedBox(height: 12),
                Divider(
                  height: 1,
                  thickness: 1,
                  color: scheme.outline.withValues(alpha: 0.35),
                ),
                const SizedBox(height: 10),
                _ContactBar(
                  listing: listing,
                  onActivatePro: onActivatePro,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _metaLine(TradespersonListing listing) {
    final parts = <String>[
      if (listing.hasTrade) listing.trade.trim(),
      if (listing.rateLabel.trim().isNotEmpty) listing.rateLabel.trim(),
    ];
    return parts.join(' · ');
  }
}

class _Header extends StatelessWidget {
  final String name;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const _Header({
    required this.name,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 6, right: 8),
            child: Text(
              name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                height: 1.25,
              ),
            ),
          ),
        ),
        IconButton(
          tooltip: isFavorite ? 'Usuń z ulubionych' : 'Dodaj do ulubionych',
          visualDensity: VisualDensity.compact,
          onPressed: onToggleFavorite,
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Theme.of(context).colorScheme.primary : null,
          ),
        ),
      ],
    );
  }
}

class _ContactBar extends StatelessWidget {
  final TradespersonListing listing;
  final VoidCallback? onActivatePro;

  const _ContactBar({
    required this.listing,
    required this.onActivatePro,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (!listing.isPro) {
      return DecoratedBox(
        key: ValueKey('tradesperson-contact-${listing.id}'),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: scheme.outline.withValues(alpha: 0.25)),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Numer telefonu i bezpośredni kontakt są zablokowane bez aktywnego abonamentu PRO.',
              ),
              if (onActivatePro != null) ...[
                const SizedBox(height: 8),
                FilledButton.icon(
                  key: ValueKey('activate-pro-${listing.id}'),
                  onPressed: onActivatePro,
                  icon: const Icon(Icons.workspace_premium_outlined),
                  label: const Text('Aktywuj abonament PRO'),
                ),
              ],
            ],
          ),
        ),
      );
    }

    if (listing.phone.isEmpty) {
      return const Text(
        'Numer telefonu nie jest udostępniony na tej wizytówce.',
      );
    }

    return DecoratedBox(
      key: ValueKey('tradesperson-contact-${listing.id}'),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.outline.withValues(alpha: 0.28)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
        child: Row(
          children: [
            Icon(Icons.phone_outlined, size: 18, color: scheme.onSurfaceVariant),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                listing.phone,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            IconButton(
              tooltip: 'Zadzwoń',
              visualDensity: VisualDensity.compact,
              onPressed: () => NeighborContact.callNumber(
                context,
                listing.phone,
              ),
              icon: const Icon(Icons.call_outlined),
            ),
            Tooltip(
              message: 'SMS',
              child: FilledButton.tonalIcon(
                key: ValueKey('tradesperson-message-${listing.id}'),
                onPressed: () => NeighborContact.sendSmsToNumber(
                  context,
                  listing.phone,
                  body:
                      'Cześć! Piszę z aplikacji Lokalnie w sprawie usługi „${listing.trade}”.',
                ),
                icon: const Icon(Icons.sms_outlined, size: 18),
                label: const Text('Napisz'),
                style: FilledButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
