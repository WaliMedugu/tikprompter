import 'package:flutter/material.dart';

/// Core teleprompter scrolling display widget.
/// Used both in-app (on the camera screen) and in the overlay Flutter UI.
class TeleprompterDisplay extends StatefulWidget {
  final String text;
  final double textSize;
  final Color textColor;
  final double bgOpacity;
  final bool mirrorH;
  final bool mirrorV;
  final String orientation; // 'portrait' | 'landscape'
  final bool isPlaying;
  final double scrollSpeed; // pixels per second
  final ScrollController? scrollController;

  const TeleprompterDisplay({
    super.key,
    required this.text,
    required this.textSize,
    required this.textColor,
    required this.bgOpacity,
    required this.mirrorH,
    required this.mirrorV,
    required this.orientation,
    required this.isPlaying,
    required this.scrollSpeed,
    this.scrollController,
  });

  @override
  State<TeleprompterDisplay> createState() => _TeleprompterDisplayState();
}

class _TeleprompterDisplayState extends State<TeleprompterDisplay>
    with SingleTickerProviderStateMixin {
  late ScrollController _scrollController;
  bool _ownsController = false;

  // Animation tick
  DateTime? _lastTick;

  @override
  void initState() {
    super.initState();
    if (widget.scrollController != null) {
      _scrollController = widget.scrollController!;
    } else {
      _scrollController = ScrollController();
      _ownsController = true;
    }
  }

  @override
  void didUpdateWidget(TeleprompterDisplay old) {
    super.didUpdateWidget(old);
    if (widget.isPlaying != old.isPlaying) {
      if (widget.isPlaying) {
        _lastTick = DateTime.now();
        _scheduleTick();
      }
    }
  }

  void _scheduleTick() {
    if (!mounted || !widget.isPlaying) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _tick();
    });
  }

  void _tick() {
    if (!mounted || !widget.isPlaying) return;

    final now = DateTime.now();
    final dt = _lastTick == null
        ? 0.0
        : now.difference(_lastTick!).inMicroseconds / 1e6;
    _lastTick = now;

    if (_scrollController.hasClients) {
      final maxExtent = _scrollController.position.maxScrollExtent;
      final current = _scrollController.offset;
      final delta = widget.scrollSpeed * dt;
      final next = (current + delta).clamp(0.0, maxExtent);
      _scrollController.jumpTo(next);
    }

    _scheduleTick();
  }

  @override
  void dispose() {
    if (_ownsController) _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Container(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: widget.bgOpacity),
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        controller: _scrollController,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Text(
          widget.text.isEmpty ? '...' : widget.text,
          style: TextStyle(
            fontFamily: 'SpaceGrotesk',
            fontSize: widget.textSize,
            fontWeight: FontWeight.w700,
            color: widget.textColor,
            height: 1.5,
          ),
          softWrap: true,
        ),
      ),
    );

    // Apply mirroring transforms
    if (widget.mirrorH || widget.mirrorV) {
      content = Transform(
        alignment: Alignment.center,
        transform: Matrix4.identity()
          ..scale(
            widget.mirrorH ? -1.0 : 1.0,
            widget.mirrorV ? -1.0 : 1.0,
          ),
        child: content,
      );
    }

    // Apply orientation rotation (landscape is 90 degrees/1 quarter turn)
    if (widget.orientation == 'landscape') {
      content = RotatedBox(
        quarterTurns: 1,
        child: content,
      );
    }

    return content;
  }
}
