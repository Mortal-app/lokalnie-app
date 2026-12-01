import 'package:flutter/material.dart';

import '../models/announcement.dart';
import '../models/tradesperson_marketplace.dart';
import '../theme/widzew_ui.dart';
import '../utils/neighbor_contact.dart';
import '../utils/relative_time.dart';
import '../utils/utf8_text_guard.dart';
import '../widgets/app_pull_refresh.dart';
import '../widgets/dialog_text_owner.dart';
import '../widgets/empty_announcements.dart';

class NeighborHelpBoardScreen extends StatelessWidget {
  final List<NeighborHelpPost> posts;
  final bool isProActive;
  final String clientName;
  final String tradespersonName;
  final ValueChanged<NeighborHelpPost> onAdd;
  final ValueChanged<NeighborHelpPost> onAccept;
  final VoidCallback onNeedSubscription;
  final Future<void> Function()? onRefresh;

  const NeighborHelpBoardScreen({
    super.key,
    required this.posts,
    required this.isProActive,
    required this.clientName,
    required this.tradespersonName,
    required this.onAdd,
    required this.onAccept,
    required this.onNeedSubscription,
    this.onRefresh,
  });

  List<NeighborHelpPost> _sorted(List<NeighborHelpPost> items) {
    final next = [...items];
    next.sort((a, b) {
      if (a.isUrgent == b.isUrgent) return 0;
      return a.isUrgent ? -1 : 1;
    });
    return next;
  }

  Future<void> _compose(BuildContext context) async {
    var district = Announcement.subDistricts.first;
    var urgent = false;
    var saving = false;
    final created = await showDialog<NeighborHelpPost>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return DialogTextOwner(
          initialValues: const ['', ''],
          builder: (dialogContext, controllers, focusNodes) {
            final title = controllers[0];
            final description = controllers[1];
            return StatefulBuilder(
              builder: (context, setDialogState) {
                return AlertDialog(
                  title: const Text('Szukam fachowca'),
                  content: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextField(
                          controller: title,
                          focusNode: focusNodes[0],
                          decoration: const InputDecoration(
                            labelText: 'Temat (np. cieknący kran)',
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: description,
                          focusNode: focusNodes[1],
                          minLines: 3,
                          maxLines: 5,
                          decoration: const InputDecoration(
                            labelText: 'Opis problemu',
                          ),
                        ),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          initialValue: district,
                          decoration: const InputDecoration(labelText: 'Rejon'),
                          items: [
                            for (final item in Announcement.subDistricts)
                              DropdownMenuItem(value: item, child: Text(item)),
                          ],
                          onChanged: (value) {
                            if (value == null) return;
                            setDialogState(() => district = value);
                          },
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Awaria / Pilne'),
                          subtitle: const Text(
                            'Wyróżni na giełdzie czerwoną etykietą',
                          ),
                          value: urgent,
                          onChanged: (value) {
                            setDialogState(() => urgent = value);
                          },
                        ),
                      ],
                    ),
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
                              if (Utf8TextGuard.sanitize(title.text).isEmpty ||
                                  Utf8TextGuard.sanitize(description.text)
                                      .isEmpty) {
                                return;
                              }
                              setDialogState(() => saving = true);
                              popDialogSafely(
                                dialogContext,
                                NeighborHelpPost(
                                  id: DateTime.now().millisecondsSinceEpoch
                                      .toString(),
                                  title: Utf8TextGuard.sanitize(title.text),
                                  description: Utf8TextGuard.sanitize(
                                    description.text,
                                  ),
                                  subDistrict: district,
                                  clientName: clientName,
                                  createdAt: DateTime.now(),
                                  isUrgent: urgent,
                                ),
                              );
                            },
                      child: const Text('Opublikuj'),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
    if (created == null || !context.mounted) return;
    onAdd(created);
  }

  void _accept(BuildContext context, NeighborHelpPost post) {
    if (!isProActive) {
      onNeedSubscription();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Przyjmowanie zleceń jest dostępne tylko z aktywnym abonamentem PRO.',
          ),
        ),
      );
      return;
    }
    onAccept(post);
    if (post.clientPhone.isNotEmpty) {
      NeighborContact.callNumber(context, post.clientPhone);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Przyjęto zlecenie „${post.title}”. Skontaktuj się z ${post.clientName} w aplikacji.',
          ),
        ),
      );
    }
  }

  Widget _helpPostCard(BuildContext context, NeighborHelpPost post) {
    return RepaintBoundary(
      child: Card(
        key: ValueKey('help-post-${post.id}'),
        margin: const EdgeInsets.only(bottom: 10),
        elevation: 0,
        child: Padding(
          padding: WidzewUi.insets,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      post.title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  if (post.isUrgent)
                    const Chip(
                      backgroundColor: Color(0xFFFDE0E0),
                      side: BorderSide(color: Color(0xFFD32F2F)),
                      label: Text(
                        'Pilne',
                        style: TextStyle(
                          color: Color(0xFFD32F2F),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${post.subDistrict} · ${post.clientName} · ${RelativeTime.format(post.createdAt)}',
              ),
              const SizedBox(height: 8),
              Text(post.description),
              const SizedBox(height: 8),
              if (post.isOpen)
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.tonalIcon(
                    onPressed: () => _accept(context, post),
                    icon: const Icon(Icons.handshake_outlined),
                    label: const Text('Odpowiedz / Przyjmij zlecenie'),
                  ),
                )
              else
                Text(
                  'Przyjęte przez ${post.acceptedBy}',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sortedPosts = _sorted(posts);
    return Stack(
      children: [
        AppPullRefresh(
          indicatorKey: const ValueKey('help-board-refresh'),
          onRefresh: onRefresh ?? AppPullRefresh.settle,
          child: CustomScrollView(
          scrollCacheExtent: WidzewUi.listCacheExtent,
          shrinkWrap: false,
          physics: AppPullRefresh.physics,
          slivers: [
            const SliverPadding(
              padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
              sliver: SliverToBoxAdapter(
                child: Text(
                  'Szukam Fachowca / Szukam Pomocy — krótkie zlecenia od mieszkańców okolicy. Kontakt z klientem po przyjęciu zlecenia mają tylko fachowcy PRO.',
                ),
              ),
            ),
            if (sortedPosts.isEmpty)
              SliverPadding(
                padding: const EdgeInsets.all(24),
                sliver: SliverToBoxAdapter(
                  child: EmptyAnnouncements(
                    message: 'Brak zapytań. Dodaj pierwsze zlecenie.',
                    hint:
                        'Opisz krótko, czego potrzebujesz — fachowcy z okolicy to zobaczą.',
                    icon: Icons.handyman_outlined,
                    onAddAnnouncement: () => _compose(context),
                    actionLabel: 'Dodaj zapytanie',
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) =>
                        _helpPostCard(context, sortedPosts[index]),
                    childCount: sortedPosts.length,
                    addAutomaticKeepAlives: false,
                    addRepaintBoundaries: true,
                  ),
                ),
              ),
          ],
        ),
        ),
        Positioned(
          right: 16,
          bottom: 16,
          child: WidzewUi.safeFab(
            FloatingActionButton.extended(
              onPressed: () => _compose(context),
              icon: const Icon(Icons.add),
              label: const Text('Dodaj zapytanie'),
            ),
          ),
        ),
      ],
    );
  }
}
