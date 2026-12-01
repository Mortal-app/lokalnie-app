import 'package:flutter/material.dart';

/// Owns [TextEditingController]s and [FocusNode]s for a dialog route.
///
/// Disposing them in the parent right after [Navigator.pop] races with the
/// still-mounted overlay [TextField] and can trip InheritedElement
/// `_dependents.isEmpty` on cancel.
class DialogTextOwner extends StatefulWidget {
  final List<String> initialValues;
  final Widget Function(
    BuildContext context,
    List<TextEditingController> controllers,
    List<FocusNode> focusNodes,
  )
  builder;

  const DialogTextOwner({
    super.key,
    this.initialValues = const [''],
    required this.builder,
  });

  @override
  State<DialogTextOwner> createState() => _DialogTextOwnerState();
}

class _DialogTextOwnerState extends State<DialogTextOwner> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = [
      for (final text in widget.initialValues) TextEditingController(text: text),
    ];
    _focusNodes = [
      for (var i = 0; i < widget.initialValues.length; i++) FocusNode(),
    ];
  }

  @override
  void dispose() {
    for (final node in _focusNodes) {
      node.dispose();
    }
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _controllers, _focusNodes);
  }
}

/// Unfocuses IME, then pops after the current frame so overlay dependents
/// can detach from inherited widgets before the route is removed.
void popDialogSafely<T extends Object?>(BuildContext context, [T? result]) {
  FocusManager.instance.primaryFocus?.unfocus();
  final navigator = Navigator.of(context);
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!navigator.mounted || !navigator.canPop()) return;
    navigator.pop<T>(result);
  });
}
