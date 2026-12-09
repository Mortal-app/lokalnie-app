import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../models/neighborhood_geo.dart';
import '../theme/widzew_ui.dart';
import '../utils/flutter_runtime.dart';
import '../widgets/osm_map_tiles.dart';

class MapLocationPick {
  final double? lat;
  final double? lng;

  const MapLocationPick({this.lat, this.lng});

  const MapLocationPick.clear() : lat = null, lng = null;

  bool get hasPoint => lat != null && lng != null;
}

class PickMapLocationScreen extends StatefulWidget {
  final double? initialLat;
  final double? initialLng;

  const PickMapLocationScreen({
    super.key,
    this.initialLat,
    this.initialLng,
  });

  @override
  State<PickMapLocationScreen> createState() => _PickMapLocationScreenState();
}

class _PickMapLocationScreenState extends State<PickMapLocationScreen> {
  late final MapController _controller;
  late LatLng _center;

  bool get _isWidgetTest => isFlutterWidgetTest;

  @override
  void initState() {
    super.initState();
    _controller = MapController();
    final lat = widget.initialLat;
    final lng = widget.initialLng;
    _center = lat != null && lng != null
        ? LatLng(lat, lng)
        : NeighborhoodGeo.lodzCenter;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _confirm() {
    Navigator.of(context).pop(
      MapLocationPick(lat: _center.latitude, lng: _center.longitude),
    );
  }

  void _clear() {
    Navigator.of(context).pop(const MapLocationPick.clear());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lokalizacja na mapie'),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Text(
              'Przesuń mapę lub kliknij punkt, żeby ustawić pinezkę. GPS nie jest używany.',
            ),
          ),
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                FlutterMap(
                  mapController: _controller,
                  options: MapOptions(
                    initialCenter: _center,
                    initialZoom: 13,
                    onTap: (_, point) {
                      setState(() => _center = point);
                      _controller.move(point, _controller.camera.zoom);
                    },
                    onPositionChanged: (camera, hasGesture) {
                      if (!hasGesture) return;
                      setState(() => _center = camera.center);
                    },
                    interactionOptions: InteractionOptions(
                      flags: _isWidgetTest
                          ? InteractiveFlag.none
                          : InteractiveFlag.all,
                    ),
                  ),
                  children: [
                    OsmMapTiles.layer(),
                  ],
                ),
                const IgnorePointer(
                  child: Icon(
                    Icons.location_on,
                    color: Colors.red,
                    size: 44,
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    '${_center.latitude.toStringAsFixed(5)}, '
                    '${_center.longitude.toStringAsFixed(5)}',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    key: const ValueKey('confirm-map-location'),
                    onPressed: _confirm,
                    child: const Text('Zatwierdź lokalizację'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    key: const ValueKey('clear-map-location'),
                    style: OutlinedButton.styleFrom(
                      shape: const RoundedRectangleBorder(
                        borderRadius: WidzewUi.borderRadius,
                      ),
                    ),
                    onPressed: _clear,
                    child: const Text('Usuń lokalizację z mapy'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
