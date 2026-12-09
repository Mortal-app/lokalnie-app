import 'package:flutter/material.dart';

/// Cross-fade + short slide between the five main shell tabs.
///
/// Every child stays mounted under a stable wrapper so switching back keeps
/// scroll position and form state. During a switch the previous tab stays
/// painted while the next one fades in — the body never drops to an empty
/// scaffold behind the [NavigationBar].
class MainTabSwitcher extends StatefulWidget {
  static const Key hostKey = ValueKey<String>('main-tab-switcher');
  static const Duration switchDuration = Duration(milliseconds: 160);

  final int index;
  final List<Widget> children;
  final Duration? duration;

  const MainTabSwitcher({
    super.key,
    required this.index,
    required this.children,
    this.duration,
  });

  static bool get _inTest => WidgetsBinding.instance.runtimeType
      .toString()
      .contains('TestWidgets');

  static Duration get defaultDuration =>
      _inTest ? Duration.zero : switchDuration;

  @override
  State<MainTabSwitcher> createState() => _MainTabSwitcherState();
}

class _MainTabSwitcherState extends State<MainTabSwitcher>
    with SingleTickerProviderStateMixin {
  static const _hidden = AlwaysStoppedAnimation<double>(0);
  static const _noSlide = AlwaysStoppedAnimation<Offset>(Offset.zero);

  late final AnimationController _controller;
  late Animation<double> _incoming;
  late Animation<double> _outgoing;
  late Animation<Offset> _slide;
  late int _index;
  late int _previousIndex;
  var _direction = 1;

  @override
  void initState() {
    super.initState();
    _index = widget.index;
    _previousIndex = widget.index;
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration ?? MainTabSwitcher.defaultDuration,
      value: 1,
    );
    _controller.addStatusListener(_onStatus);
    _rebuildAnimations();
  }

  void _rebuildAnimations() {
    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _incoming = curved;
    _outgoing = Tween<double>(begin: 1, end: 0).animate(curved);
    _slide = Tween<Offset>(
      begin: Offset(0.035 * _direction, 0),
      end: Offset.zero,
    ).animate(curved);
  }

  void _onStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed) return;
    if (_previousIndex == _index) return;
    setState(() => _previousIndex = _index);
  }

  @override
  void didUpdateWidget(MainTabSwitcher oldWidget) {
    super.didUpdateWidget(oldWidget);
    final nextDuration = widget.duration ?? MainTabSwitcher.defaultDuration;
    if (_controller.duration != nextDuration) {
      _controller.duration = nextDuration;
    }
    if (widget.index == _index) return;
    _direction = widget.index >= _index ? 1 : -1;
    _previousIndex = _index;
    _index = widget.index;
    _rebuildAnimations();
    if (nextDuration == Duration.zero) {
      _controller.value = 1;
      _previousIndex = _index;
    } else {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_onStatus);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final last = widget.children.isEmpty ? 0 : widget.children.length - 1;
    final incomingIndex = _index.clamp(0, last);
    final outgoingIndex = _previousIndex.clamp(0, last);
    return IndexedStack(
      index: 0,
      sizing: StackFit.expand,
      children: [
        ClipRect(
          child: Stack(
            fit: StackFit.expand,
            children: [
              for (var i = 0; i < widget.children.length; i++)
                _layer(
                  index: i,
                  incomingIndex: incomingIndex,
                  outgoingIndex: outgoingIndex,
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _layer({
    required int index,
    required int incomingIndex,
    required int outgoingIndex,
  }) {
    final incoming = index == incomingIndex;
    final outgoing = index == outgoingIndex && index != incomingIndex;
    return Offstage(
      offstage: !incoming && !outgoing,
      child: TickerMode(
        enabled: incoming,
        child: IgnorePointer(
          ignoring: !incoming,
          child: FadeTransition(
            key: ValueKey<String>('tab-fade-$index'),
            opacity: incoming
                ? _incoming
                : outgoing
                    ? _outgoing
                    : _hidden,
            child: SlideTransition(
              position: incoming ? _slide : _noSlide,
              child: HeroMode(
                enabled: incoming,
                child: RepaintBoundary(child: widget.children[index]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
