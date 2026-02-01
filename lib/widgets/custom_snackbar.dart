import 'package:flutter/material.dart';

class CustomSnackBar {
  static OverlayEntry? _currentEntry;

  static void show({
    required BuildContext context,
    required String message,
    required Color backgroundColor,
    Duration duration = const Duration(seconds: 2),
    double cornerRadius = 12.0,
    IconData? icon,
  }) {
    // Remove previous snackbar if exists
    _currentEntry?.remove();

    final overlay = Overlay.of(context);

    _currentEntry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: 16,
        left: 16,
        right: 16,
        child: _CustomSnackBarContent(
          message: message,
          backgroundColor: backgroundColor,
          cornerRadius: cornerRadius,
          icon: icon,
          duration: duration,
          onDismiss: () {
            _currentEntry?.remove();
            _currentEntry = null;
          },
        ),
      ),
    );

    overlay.insert(_currentEntry!);
  }

  // Convenience methods
  static void success(BuildContext context, String message, {IconData? icon}) {
    show(
      context: context,
      message: message,
      backgroundColor: const Color.fromARGB(255, 188, 116, 0),
      icon: icon ?? Icons.check_circle,
    );
  }

  static void error(BuildContext context, String message, {IconData? icon}) {
    show(
      context: context,
      message: message,
      backgroundColor: const Color.fromARGB(255, 180, 14, 2),
      icon: icon ?? Icons.error,
    );
  }

  static void warning(BuildContext context, String message, {IconData? icon}) {
    show(
      context: context,
      message: message,
      backgroundColor: Colors.orange,
      icon: icon ?? Icons.warning,
    );
  }

  static void info(BuildContext context, String message, {IconData? icon}) {
    show(
      context: context,
      message: message,
      backgroundColor: Colors.blue,
      icon: icon ?? Icons.info,
    );
  }
}

class _CustomSnackBarContent extends StatefulWidget {
  final String message;
  final Color backgroundColor;
  final double cornerRadius;
  final IconData? icon;
  final Duration duration;
  final VoidCallback onDismiss;

  const _CustomSnackBarContent({
    required this.message,
    required this.backgroundColor,
    required this.cornerRadius,
    this.icon,
    required this.duration,
    required this.onDismiss,
  });

  @override
  State<_CustomSnackBarContent> createState() => _CustomSnackBarContentState();
}

class _CustomSnackBarContentState extends State<_CustomSnackBarContent>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    );

    // Start show animation
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.forward();
    });

    // Schedule auto-dismiss
    Future.delayed(widget.duration, () {
      if (mounted) {
        _controller.reverse().then((_) {
          widget.onDismiss();
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: FadeTransition(
        opacity: _animation,
        child: Material(
          color: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              color: widget.backgroundColor,
              borderRadius: BorderRadius.circular(widget.cornerRadius),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 1,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                if (widget.icon != null) ...[
                  Icon(widget.icon, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                ],
                Flexible(
                  child: Text(
                    widget.message,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
