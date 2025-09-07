import 'package:flutter/material.dart';

class HoverButton extends StatefulWidget {
  final String text;
  final double fontSize;
  final String fontFamily;
  final FontWeight fontWeight;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;

  const HoverButton({
    super.key,
    required this.text,
    required this.fontSize,
    required this.fontFamily,
    required this.fontWeight,
    required this.backgroundColor,
    required this.textColor,
    required this.onPressed,
  });

  @override
  State<HoverButton> createState() => _HoverButtonState();
}

class _HoverButtonState extends State<HoverButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: isHovered ? Colors.black : widget.backgroundColor,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(
            widget.text,
            style: TextStyle(
              color: isHovered ? Colors.white : widget.textColor,
              fontSize: widget.fontSize,
              fontFamily: widget.fontFamily,
              fontWeight: widget.fontWeight,
            ),
          ),
        ),
      ),
    );
  }
}
