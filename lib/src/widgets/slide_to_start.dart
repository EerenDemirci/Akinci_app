import 'package:flutter/material.dart';

class SlideToUnlock extends StatefulWidget {
  final VoidCallback? onUnlock;
  final double width;
  final double height;

  const SlideToUnlock({
    super.key,
    this.onUnlock,
    this.width = 320,
    this.height = 64,
  });

  @override
  State<SlideToUnlock> createState() => _SlideToUnlockState();
}

class _SlideToUnlockState extends State<SlideToUnlock>
    with SingleTickerProviderStateMixin {
  double dragPosition = 0;
  bool isUnlocked = false;
  late AnimationController resetController;
  late Animation<double> resetAnimation;

  @override
  void initState() {
    super.initState();
    resetController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    resetAnimation = Tween<double>(begin: 0, end: 0).animate(resetController)
      ..addListener(() {
        setState(() {
          dragPosition = resetAnimation.value;
        });
      });
  }

  @override
  void dispose() {
    resetController.dispose();
    super.dispose();
  }

  void onPanUpdate(DragUpdateDetails details) {
    if (isUnlocked) return;
    setState(() {
      dragPosition =
          (dragPosition + details.delta.dx).clamp(0.0, _maxDragDistance);
    });
    if (dragPosition >= _maxDragDistance * 0.9) {
      unlock();
    }
  }

  void onPanEnd(DragEndDetails details) {
    if (!isUnlocked && dragPosition < _maxDragDistance * 0.9) {
      resetPosition();
    }
  }

  void unlock() {
    setState(() {
      isUnlocked = true;
      dragPosition = _maxDragDistance;
    });
    // Hemen callback'i çağır, fade animasyonu splash sayfasında yapılacak
    widget.onUnlock?.call();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          isUnlocked = false;
          dragPosition = 0;
        });
      }
    });
  }

  void resetPosition() {
    resetAnimation = Tween<double>(
      begin: dragPosition,
      end: 0,
    ).animate(
      CurvedAnimation(
        parent: resetController,
        curve: Curves.easeOut,
      ),
    );
    resetController.forward(from: 0);
  }

  double get _maxDragDistance => widget.width - buttonSize - (2 * padding);
  double get buttonSize => widget.height - (2 * padding);
  double get padding => 6.0;

  @override
  Widget build(BuildContext context) {
    final progress = dragPosition / _maxDragDistance;
    final textOpacity = (1 - (progress * 2)).clamp(0.0, 1.0);
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(widget.height / 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Text "Kaydır"
          Positioned.fill(
            child: Center(
              child: Opacity(
                opacity: textOpacity,
                child: const Text(
                  'Kaydır',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF666666),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
          // Chevron icons on the right
          Positioned(
            right: 20,
            top: 0,
            bottom: 0,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (index) {
                return Padding(
                  padding: EdgeInsets.only(left: index == 0 ? 0 : 2),
                  child: Icon(
                    Icons.chevron_right,
                    color: const Color(0xFFCCCCCC),
                    size: 28,
                  ),
                );
              }),
            ),
          ),
          // Draggable button
          Positioned(
            left: padding + dragPosition,
            top: padding,
            child: GestureDetector(
              onPanUpdate: onPanUpdate,
              onPanEnd: onPanEnd,
              child: Container(
                width: buttonSize,
                height: buttonSize,
                decoration: BoxDecoration(
                  color: isUnlocked ? Colors.green : const Color(0xFF4CAF50),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  isUnlocked ? Icons.check : Icons.chevron_right,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
