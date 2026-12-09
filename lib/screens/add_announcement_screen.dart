import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../models/announcement.dart';
import '../services/announcement_storage.dart';
import '../services/cloud_error_messages.dart';
import '../services/email_verification.dart';
import '../services/app_image_picker.dart';
import '../services/board_safety.dart';
import '../services/firestore_write_limits.dart';
import '../services/form_draft_store.dart';
import '../services/photo_moderation.dart';
import '../utils/base64_image_cache.dart';
import '../utils/flutter_runtime.dart';
import '../services/local_image_compressor.dart';
import '../services/nominatim_places.dart';
import '../theme/widzew_ui.dart';
import '../widgets/announcement_photo.dart';
import '../widgets/app_page_route.dart';
import '../widgets/email_verification_panel.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/route_pop_scope.dart';
import 'pick_map_location_screen.dart';

class AddAnnouncementScreen extends StatefulWidget {
  final String initialSubDistrict;
  final String authorName;
  final AppImagePicker imagePicker;
  final Announcement? existing;
  final String? initialCategory;

  const AddAnnouncementScreen({
    super.key,
    this.initialSubDistrict = 'Twoja okolica',
    this.authorName = 'Sąsiad',
    this.imagePicker = const AppImagePicker(),
    this.existing,
    this.initialCategory,
  });

  @override
  State<AddAnnouncementScreen> createState() => _AddAnnouncementScreenState();
}

class _AddAnnouncementScreenState extends State<AddAnnouncementScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _placeController = TextEditingController();
  String _category = Announcement.formCategories.first;
  String _subDistrict = Announcement.subDistricts.first;
  String? _imagePath;
  String? _imageUrl;
  String? _imageBase64;
  var _uploading = false;
  var _photoBusy = false;
  final _publishGuard = OnceSubmitGuard();
  var _photoReviewSuggested = false;
  var _photoMarkedForReview = false;
  Timer? _placeDebounce;
  var _placeLookupGen = 0;
  List<String> _placeSuggestions = const [];
  double? _mapLat;
  double? _mapLng;

  static const _categories = Announcement.formCategories;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    if (existing != null) {
      _titleController.text = existing.title;
      _descriptionController.text = existing.description;
      _priceController.text = existing.price ?? '';
      _category = _formCategory(existing.category);
      _subDistrict = existing.subDistrict;
      _placeController.text = existing.subDistrict;
      _imagePath = existing.imagePath;
      _imageUrl = existing.imageUrl;
      _imageBase64 = existing.imageBase64;
      _photoMarkedForReview = existing.contentFlagged;
      _mapLat = existing.latitude;
      _mapLng = existing.longitude;
    } else {
      _subDistrict = widget.initialSubDistrict;
      _placeController.text = widget.initialSubDistrict;
      final initialCategory = widget.initialCategory;
      if (initialCategory != null) {
        _category = _formCategory(initialCategory);
      }
      final peek = FormDraftStore.peek(FormDraftStore.addAnnouncement);
      if (peek.isNotEmpty) {
        _titleController.text = peek['title'] ?? '';
        _descriptionController.text = peek['description'] ?? '';
        _priceController.text = peek['price'] ?? '';
        final category = peek['category'];
        if (category != null) {
          _category = _formCategory(category);
        }
        final subDistrict = peek['subDistrict'];
        if (subDistrict != null && subDistrict.trim().isNotEmpty) {
          _subDistrict = subDistrict;
          _placeController.text = subDistrict;
        }
      }
      _titleController.addListener(_persistDraft);
      _descriptionController.addListener(_persistDraft);
      _priceController.addListener(_persistDraft);
      unawaited(_restoreDraft());
    }
  }

  Future<void> _restoreDraft() async {
    final draft = await FormDraftStore.load(FormDraftStore.addAnnouncement);
    if (!mounted || draft.isEmpty) return;
    setState(() {
      _titleController.text = draft['title'] ?? _titleController.text;
      _descriptionController.text =
          draft['description'] ?? _descriptionController.text;
      _priceController.text = draft['price'] ?? _priceController.text;
      final category = draft['category'];
      if (category != null) {
        _category = _formCategory(category);
      }
      final subDistrict = draft['subDistrict'];
      if (subDistrict != null && subDistrict.trim().isNotEmpty) {
        _subDistrict = subDistrict;
        _placeController.text = subDistrict;
      }
    });
  }

  void _persistDraft() {
    if (_isEditing) return;
    FormDraftStore.save(FormDraftStore.addAnnouncement, {
      'title': _titleController.text,
      'description': _descriptionController.text,
      'price': _priceController.text,
      'category': _category,
      'subDistrict': _subDistrict,
    });
  }

  void _onPlaceChanged(String value) {
    _subDistrict = value.trim().isEmpty
        ? Announcement.subDistricts.first
        : value.trim();
    if (isFlutterWidgetTest) {
      _persistDraft();
      return;
    }
    _placeDebounce?.cancel();
    _placeDebounce = Timer(WidzewUi.searchDebounce, () {
      if (!mounted) return;
      _persistDraft();
      unawaited(_lookupPlace(value));
    });
  }

  Future<void> _lookupPlace(String value) async {
    final gen = ++_placeLookupGen;
    final suggestions = await NominatimPlaces.lookup(value);
    if (!mounted || gen != _placeLookupGen) return;
    setState(() => _placeSuggestions = suggestions);
  }

  Future<void> _pickMapLocation() async {
    final picked = await Navigator.of(context).push<MapLocationPick>(
      AppPageRoute(
        builder: (_) => PickMapLocationScreen(
          initialLat: _mapLat,
          initialLng: _mapLng,
        ),
      ),
    );
    if (!mounted || picked == null) return;
    setState(() {
      _mapLat = picked.lat;
      _mapLng = picked.lng;
    });
  }

  void _applyPlaceSuggestion(String suggestion) {
    _placeDebounce?.cancel();
    _placeLookupGen += 1;
    _placeController.value = TextEditingValue(
      text: suggestion,
      selection: TextSelection.collapsed(offset: suggestion.length),
    );
    _subDistrict = suggestion;
    setState(() => _placeSuggestions = const []);
    _persistDraft();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _placeDebounce?.cancel();
    _placeController.dispose();
    super.dispose();
  }

  static String _formCategory(String category) {
    final mapped = Announcement.canonicalizeCategory(category);
    return _categories.contains(mapped) ? mapped : Announcement.otherCategory;
  }

  IconData get _categoryIcon {
    if (_category == Announcement.alertCategory ||
        _category == Announcement.wildlifeCategory) {
      return Icons.warning_amber_rounded;
    }
    if (_category == Announcement.petCategory ||
        _category == Announcement.petsCareCategory) {
      return Icons.pets_outlined;
    }
    if (_category == Announcement.otherCategory) {
      return Icons.more_horiz;
    }
    return Icons.campaign;
  }

  bool get _needsEmailVerification =>
      !_isEditing && !EmailVerification.canPublishAnnouncement;

  bool get _publishLocked =>
      _uploading || _publishGuard.isBusy || _needsEmailVerification;

  Future<void> _submit() async {
    if (_needsEmailVerification) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(EmailVerification.blockedMessage)),
        );
      return;
    }
    if (!_publishGuard.tryStart()) return;
    if (!_formKey.currentState!.validate()) {
      _publishGuard.finish();
      return;
    }
    final filter = ContentFilter.inspect(
      '${_titleController.text} ${_descriptionController.text} ${_priceController.text}',
    );
    if (filter.blocked) {
      _publishGuard.finish();
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(key: const ValueKey('banned-word-message'), content: Text(filter.message)),
        );
      return;
    }
    setState(() {});
    final place = FirestoreWriteLimits.clip(
      _placeController.text,
      FirestoreWriteLimits.subDistrict,
    );
    _subDistrict = place.isEmpty ? Announcement.subDistricts.first : place;
    final price = FirestoreWriteLimits.clip(
      _priceController.text,
      FirestoreWriteLimits.price,
    );
    var imageUrl = _imageUrl;
    var imageBase64 = _imageBase64;
    final path = _imagePath;
    final needsEncode =
        path != null &&
        path.isNotEmpty &&
        (imageBase64 == null || imageBase64.isEmpty) &&
        !isFlutterWidgetTest;
    if (needsEncode) {
      setState(() => _uploading = true);
      final upload = await AnnouncementStorage.uploadResult(localPath: path);
      if (!mounted) return;
      setState(() => _uploading = false);
      imageBase64 = upload.imageBase64;
      _imageBase64 = imageBase64;
      if (!upload.isOk) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(upload.errorMessage ?? CloudErrorMessages.photoFailed),
          ),
        );
      }
    }
    FormDraftStore.clear(FormDraftStore.addAnnouncement);
    if (imageBase64 != null && imageBase64.isNotEmpty) {
      final photo = PhotoModeration.inspectBase64(imageBase64);
      if (photo.reviewSuggested) {
        _photoReviewSuggested = true;
      }
    }
    final existing = widget.existing;
    final flagged = filter.flagged || _photoMarkedForReview;
    if (existing != null) {
      Navigator.of(context).pop(
        existing.copyWith(
          title: FirestoreWriteLimits.clip(
            _titleController.text,
            FirestoreWriteLimits.title,
          ),
          category: _category,
          subDistrict: _subDistrict,
          description: FirestoreWriteLimits.clip(
            _descriptionController.text,
            FirestoreWriteLimits.description,
          ),
          icon: _categoryIcon,
          imagePath: _imagePath,
          imageUrl: imageUrl,
          imageBase64: imageBase64,
          clearImageMedia: _imagePath == null &&
              (imageBase64 == null || imageBase64.isEmpty) &&
              (imageUrl == null || imageUrl.isEmpty),
          price: price,
          borrowTerms: existing.borrowTerms,
          contentFlagged: flagged,
          latitude: _mapLat,
          longitude: _mapLng,
          clearMapLocation: _mapLat == null || _mapLng == null,
        ),
      );
      return;
    }
    Navigator.of(context).pop(
      Announcement(
        title: FirestoreWriteLimits.clip(
          _titleController.text,
          FirestoreWriteLimits.title,
        ),
        category: _category,
        subDistrict: _subDistrict,
        time: 'Teraz',
        icon: _categoryIcon,
        publishedAt: DateTime.now(),
        description: FirestoreWriteLimits.clip(
          _descriptionController.text,
          FirestoreWriteLimits.description,
        ),
        isMine: true,
        authorName: widget.authorName,
        imagePath: _imagePath,
        imageUrl: imageUrl,
        imageBase64: imageBase64,
        price: price.isEmpty ? null : price,
        contentFlagged: flagged,
        latitude: _mapLat,
        longitude: _mapLng,
      ),
    );
  }

  bool get _hasPhoto {
    final path = _imagePath;
    final encoded = _imageBase64;
    return (path != null && path.isNotEmpty) ||
        (encoded != null && encoded.isNotEmpty);
  }

  Uint8List? get _previewBytes {
    final encoded = _imageBase64;
    if (encoded == null || encoded.isEmpty) return null;
    return Base64ImageCache.decode(encoded);
  }

  bool get _showFilePreview {
    final path = _imagePath;
    if (kIsWeb || path == null || path.isEmpty) return false;
    if (WidgetsBinding.instance.runtimeType.toString().contains(
      'TestWidgets',
    )) {
      return false;
    }
    return true;
  }

  void _clearPhoto() {
    setState(() {
      _imagePath = null;
      _imageUrl = null;
      _imageBase64 = null;
      _photoReviewSuggested = false;
      _photoMarkedForReview = false;
    });
  }

  Future<void> _refreshPhotoModeration() async {
    final result = PhotoModeration.inspectBase64(_imageBase64);
    if (!mounted) return;
    setState(() {
      _photoReviewSuggested = result.reviewSuggested;
      if (!result.reviewSuggested) {
        _photoMarkedForReview = false;
      }
    });
  }

  Future<void> _pickImage() async {
    try {
      final path = await widget.imagePicker.pickFromGallery();
      if (path == null || !mounted) return;
      setState(() {
        _imagePath = path;
        _imageUrl = null;
        _imageBase64 = null;
        _photoMarkedForReview = false;
        _photoBusy = !isFlutterWidgetTest;
      });
      if (!isFlutterWidgetTest) {
        final encoded = await LocalImageCompressor.encodeListingBase64(path);
        if (!mounted) return;
        setState(() {
          _photoBusy = false;
          if (encoded != null && encoded.isNotEmpty) {
            _imageBase64 = encoded;
          }
        });
      }
      await _refreshPhotoModeration();
    } catch (_) {
      if (!mounted) return;
      setState(() => _photoBusy = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nie udało się wybrać zdjęcia. Spróbuj ponownie.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return RoutePopScope(
      child: Scaffold(
      appBar: AppBar(
        leading: ModalRoute.of(context)?.impliesAppBarDismissal == true
            ? const AppBarBackButton()
            : null,
        title: Text(_isEditing ? 'Edytuj ogłoszenie' : 'Dodaj ogłoszenie'),
      ),
      body: FadeSlideIn(
        child: Stack(
          children: [
            Form(
          key: _formKey,
          child: ListView(
            key: const ValueKey('add-announcement-list'),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: WidzewUi.insetsWide.copyWith(
              bottom: WidzewUi.scrollBottom,
            ),
            children: [
              if (_needsEmailVerification) ...[
                EmailVerificationPanel(
                  onVerified: () => setState(() {}),
                ),
                const SizedBox(height: 16),
              ],
              TextFormField(
                controller: _titleController,
                maxLength: FirestoreWriteLimits.title,
                decoration: const InputDecoration(
                  labelText: 'Tytuł ogłoszenia',
                  counterText: '',
                  border: OutlineInputBorder(
                    borderRadius: WidzewUi.borderRadius,
                  ),
                ),
                textCapitalization: TextCapitalization.sentences,
                validator: (value) {
                  final title = value?.trim() ?? '';
                  if (title.isEmpty) return 'Wpisz tytuł ogłoszenia';
                  if (title.length > FirestoreWriteLimits.title) {
                    return FirestoreWriteLimits.titleTooLong;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _placeController,
                maxLength: FirestoreWriteLimits.subDistrict,
                decoration: const InputDecoration(
                  labelText: 'Lokalizacja (opcjonalnie)',
                  hintText: 'Adres, osiedle lub Twoja okolica',
                  counterText: '',
                  border: OutlineInputBorder(
                    borderRadius: WidzewUi.borderRadius,
                  ),
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
                textCapitalization: TextCapitalization.sentences,
                onChanged: _onPlaceChanged,
              ),
              if (_placeSuggestions.isNotEmpty) ...[
                const SizedBox(height: 8),
                Material(
                  key: const ValueKey('place-suggestions'),
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  shape: WidzewUi.shape,
                  child: Column(
                    children: [
                      for (final suggestion in _placeSuggestions)
                        ListTile(
                          dense: true,
                          leading: const Icon(Icons.place_outlined, size: 18),
                          title: Text(
                            suggestion,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          onTap: () => _applyPlaceSuggestion(suggestion),
                        ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 16),
              OutlinedButton.icon(
                key: const ValueKey('pick-map-location'),
                onPressed: _pickMapLocation,
                icon: const Icon(Icons.map_outlined),
                label: Text(
                  _mapLat != null && _mapLng != null
                      ? 'Lokalizacja wskazana na mapie'
                      : 'Wskaż lokalizację na mapie (opcjonalnie)',
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _category,
                decoration: const InputDecoration(
                  labelText: 'Kategoria',
                  border: OutlineInputBorder(
                    borderRadius: WidzewUi.borderRadius,
                  ),
                ),
                items: _categories
                    .map(
                      (category) => DropdownMenuItem(
                        value: category,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (category == Announcement.alertCategory) ...[
                              const Icon(
                                Icons.warning_amber_rounded,
                                color: Color(0xFFE65100),
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                            ],
                            Text(category),
                          ],
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() => _category = value!);
                  _persistDraft();
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                maxLength: FirestoreWriteLimits.price,
                decoration: const InputDecoration(
                  labelText: 'Cena / warunki (opcjonalnie)',
                  counterText: '',
                  border: OutlineInputBorder(
                    borderRadius: WidzewUi.borderRadius,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                maxLength: FirestoreWriteLimits.description,
                decoration: const InputDecoration(
                  labelText: 'Opis',
                  hintText: 'Szczegóły ogłoszenia — możesz zostawić puste',
                  alignLabelWithHint: true,
                  counterText: '',
                  border: OutlineInputBorder(
                    borderRadius: WidzewUi.borderRadius,
                  ),
                ),
                minLines: 4,
                maxLines: 7,
                textCapitalization: TextCapitalization.sentences,
                validator: (value) {
                  final description = value?.trim() ?? '';
                  if (description.length > FirestoreWriteLimits.description) {
                    return FirestoreWriteLimits.descriptionTooLong;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Text(
                'Zdjęcie (opcjonalnie)',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (_hasPhoto) ...[
                const Text('Podgląd zdjęcia'),
                const SizedBox(height: 8),
                AnnouncementPhotoFrame(
                  overlay: Stack(
                    children: [
                      if (_photoBusy)
                        const ColoredBox(
                          color: Color(0x66000000),
                          child: Center(
                            child: SizedBox(
                              width: 28,
                              height: 28,
                              child: CircularProgressIndicator(strokeWidth: 2.4),
                            ),
                          ),
                        ),
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton.filled(
                          tooltip: 'Usuń wybrane zdjęcie',
                          onPressed: _photoBusy ? null : _clearPhoto,
                          icon: const Icon(Icons.close),
                        ),
                      ),
                    ],
                  ),
                  child: _showFilePreview
                      ? Image.file(
                          File(_imagePath!),
                          fit: BoxFit.contain,
                          gaplessPlayback: true,
                          cacheWidth: WidzewUi.listingThumbCachePixels(context),
                          cacheHeight: WidzewUi.imageCachePixels(
                            context,
                            400 / AnnouncementPhotoFrame.aspectRatio,
                          ),
                          errorBuilder: (_, _, _) => const ColoredBox(
                            color: Color(0xFFFFEBEE),
                            child: Center(
                              child: Icon(Icons.image_outlined),
                            ),
                          ),
                        )
                      : (_previewBytes != null
                            ? Image.memory(
                                _previewBytes!,
                                fit: BoxFit.contain,
                                cacheWidth: WidzewUi.listingThumbCachePixels(
                                  context,
                                ),
                                cacheHeight: WidzewUi.imageCachePixels(
                                  context,
                                  400 / AnnouncementPhotoFrame.aspectRatio,
                                ),
                                gaplessPlayback: true,
                                filterQuality: FilterQuality.low,
                                errorBuilder: (_, _, _) => const ColoredBox(
                                  color: Color(0xFFFFEBEE),
                                  child: Center(
                                    child: Icon(Icons.image_outlined),
                                  ),
                                ),
                              )
                            : const ColoredBox(
                                color: Color(0xFFFFEBEE),
                                child: Center(
                                  child: Icon(Icons.image_outlined),
                                ),
                              )),
                ),
                const SizedBox(height: 8),
              ],
              OutlinedButton.icon(
                key: const ValueKey('add-announcement-photo'),
                onPressed: _photoBusy ? null : _pickImage,
                icon: _photoBusy
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.photo_library_outlined),
                label: Text(
                  _photoBusy
                      ? 'Przygotowuję miniaturkę…'
                      : (_hasPhoto ? 'Zmień zdjęcie' : 'Dodaj zdjęcie'),
                ),
              ),
              if (_hasPhoto && _photoReviewSuggested) ...[
                const SizedBox(height: 8),
                DecoratedBox(
                  key: const ValueKey('photo-moderation-hint'),
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .secondaryContainer
                        .withValues(alpha: 0.55),
                    borderRadius: WidzewUi.borderRadius,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'To zdjęcie ma nietypowy udział odcieni skóry. '
                          'Zwykłe zdjęcia z wakacji, sportu i codzienności możesz zostawić. '
                          'W razie wątpliwości zmień zdjęcie albo oznacz je do sprawdzenia.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        if (_photoMarkedForReview)
                          const Padding(
                            padding: EdgeInsets.only(top: 8, bottom: 4),
                            child: Text('Oznaczone do sprawdzenia przez moderatora.'),
                          )
                        else
                          TextButton.icon(
                            key: const ValueKey('photo-mark-review-button'),
                            onPressed: () => setState(
                              () => _photoMarkedForReview = true,
                            ),
                            icon: const Icon(Icons.flag_outlined),
                            label: const Text('Oznacz do moderacji'),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
              if (_hasPhoto)
                TextButton.icon(
                  onPressed: _clearPhoto,
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Usuń zdjęcie'),
                ),
            ],
          ),
        ),
            if (_uploading)
              const ColoredBox(
                color: Color(0x66000000),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text(
                        'Przygotowujemy zdjęcie…',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.only(bottom: 8),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: FilledButton.icon(
            key: const ValueKey('add-announcement-submit'),
            onPressed: _publishLocked ? null : _submit,
            icon: Icon(_publishLocked ? Icons.cloud_upload : Icons.publish),
            label: Text(
              _uploading
                  ? 'Przygotowujemy zdjęcie…'
                  : (_isEditing ? 'Zapisz zmiany' : 'Opublikuj ogłoszenie'),
            ),
          ),
        ),
      ),
    ),
    );
  }
}
