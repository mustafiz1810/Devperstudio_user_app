import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class SliderButton extends StatefulWidget {
  final Widget? child;
  final double radius;
  final double height;
  final double width;
  final double buttonSize;
  final double padding; // Added padding from edges
  final Color backgroundColor;
  final Color baseColor;
  final Color highlightedColor;
  final Color buttonColor;
  final Text label;
  final Alignment alignLabel;
  final BoxShadow boxShadow;
  final Widget icon;
  final Function action;
  final bool shimmer;
  final bool dismissible;
  final bool vibrationFlag;
  final bool disable;

  SliderButton({
    required this.action,
    this.radius = 100,
    this.boxShadow = const BoxShadow(
      color: Colors.white,
      blurRadius: 0,
    ),
    this.child,
    this.vibrationFlag = true,
    this.shimmer = true,
    this.height = 70,
    this.buttonSize = 60,
    this.width = 300,
    this.padding = 10, // Default padding
    this.alignLabel = const Alignment(0.0, 0),
    this.backgroundColor = const Color(0xffe0e0e0),
    this.baseColor = Colors.white,
    this.buttonColor = Colors.white,
    this.highlightedColor = Colors.black87,
    this.label = const Text(
      "Slide to unlock!",
      style: TextStyle(fontWeight: FontWeight.w400, fontSize: 18),
    ),
    this.icon = const Icon(
      Icons.arrow_forward,
      color: Colors.red,
      size: 30.0,
    ),
    this.dismissible = true,
    this.disable = false,
  });

  @override
  _SliderButtonState createState() => _SliderButtonState();
}

class _SliderButtonState extends State<SliderButton> {
  late double position;
  bool isSliding = false;

  @override
  void initState() {
    super.initState();
    position = widget.padding; // Start with padding
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      width: widget.width,
      decoration: BoxDecoration(
        color: widget.disable ? Colors.grey.shade700 : widget.backgroundColor,
        borderRadius: BorderRadius.circular(widget.radius),
      ),
      child: Stack(
        children: [
          // Shimmer label
          Positioned.fill(
            child: Align(
              alignment: widget.alignLabel,
              child: widget.shimmer && !widget.disable
                  ? Shimmer.fromColors(
                baseColor: widget.disable ? Colors.grey : widget.baseColor,
                highlightColor: widget.highlightedColor,
                child: widget.label,
              )
                  : widget.label,
            ),
          ),

          // Slider icon with padding from edges
          AnimatedPositioned(
            duration: Duration(milliseconds: isSliding ? 0 : 300),
            curve: Curves.easeOut,
            left: position,
            top: (widget.height - widget.buttonSize) / 2,
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                setState(() {
                  isSliding = true;
                  position += details.delta.dx;
                  position = position.clamp(widget.padding, widget.width - widget.buttonSize - widget.padding);
                });
              },
              onHorizontalDragEnd: (details) {
                if (position >= widget.width - widget.buttonSize - widget.padding - 10) {
                  setState(() {
                    position = widget.width - widget.buttonSize - widget.padding;
                  });
                  widget.action();
                } else {
                  setState(() {
                    position = widget.padding; // Reset to start padding
                  });
                }
              },
              child: Container(
                width: widget.buttonSize,
                height: widget.buttonSize,
                decoration: BoxDecoration(
                  color: widget.buttonColor,
                  borderRadius: BorderRadius.circular(widget.radius),
                  boxShadow: [widget.boxShadow],
                ),
                child: Center(child: widget.icon),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
