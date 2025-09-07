import 'package:flutter/material.dart';

class HoverElevatedButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String text;
  final Color defaultColor;
  final Color hoverColor;
  final Color textColor;
  final double fontSize;
  final String fontFamily;
  final FontWeight fontWeight;
  final EdgeInsets padding;

  const HoverElevatedButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.defaultColor,
    required this.hoverColor,
    required this.textColor,
    required this.fontSize,
    required this.fontFamily,
    required this.fontWeight,
    required this.padding,
  });

  @override
  State<HoverElevatedButton> createState() => _HoverElevatedButtonState();
}

class _HoverElevatedButtonState extends State<HoverElevatedButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: ElevatedButton(
        onPressed: widget.onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isHovered ? widget.hoverColor : widget.defaultColor,
          foregroundColor: widget.textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: widget.padding,
        ),
        child: Text(
          widget.text,
          style: TextStyle(
            fontSize: widget.fontSize,
            fontFamily: widget.fontFamily,
            fontWeight: widget.fontWeight,
          ),
        ),
      ),
    );
  }
}
