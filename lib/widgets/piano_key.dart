import 'package:flutter/material.dart';

class PianoKey extends StatefulWidget {
  final String label;
  final bool isBlack;
  final VoidCallback onPressed;

  const PianoKey({
    super.key,
    required this.label,
    required this.onPressed,
    this.isBlack = false,
  });

  @override
  State<PianoKey> createState() => _PianoKeyState();
}

class _PianoKeyState extends State<PianoKey> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  void _handleTapDown(TapDownDetails details) {
    _controller.forward();
    widget.onPressed();
    setState(() => _isPressed = true);
  }

  void _handleTapUp(TapUpDetails details) {
    _controller.reverse();
    setState(() => _isPressed = false);
  }

  void _handleTapCancel() {
    _controller.reverse();
    setState(() => _isPressed = false);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gradientColors = widget.isBlack
        ? [
            Colors.black87,
            Colors.black,
          ]
        : [
            Colors.white,
            const Color(0xFFF5F5F5),
          ];

    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: ScaleTransition(
        scale: _animation,
        child: Container(
          margin: EdgeInsets.all(widget.isBlack ? 0 : 2),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: gradientColors,
            ),
            border: Border.all(
              color: widget.isBlack ? Colors.black : Colors.grey[300]!,
              width: widget.isBlack ? 1 : 1.5,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(widget.isBlack ? 4 : 8),
              bottomRight: Radius.circular(widget.isBlack ? 4 : 8),
            ),
            boxShadow: [
              if (!_isPressed)
                BoxShadow(
                  color: Colors.black.withOpacity(widget.isBlack ? 0.4 : 0.2),
                  spreadRadius: 1,
                  blurRadius: 2,
                  offset: Offset(0, widget.isBlack ? 1 : 2),
                ),
            ],
          ),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Text(
                widget.label,
                style: TextStyle(
                  fontSize: widget.isBlack ? 14 : 18,
                  fontWeight: FontWeight.bold,
                  color: widget.isBlack ? Colors.white70 : Colors.black87,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
