import 'package:flutter/material.dart';
import '../constant/app_dimensions.dart';

enum LoadingStyle { circular, linear, shimmer, dots }

class LoadingIndicator extends StatelessWidget {
  final LoadingStyle style;
  final Color? color;
  final double? size;
  final double? strokeWidth;
  final String? message;
  final bool isOverlay;
  final Color? backgroundColor;
  final double? value; // For determinate progress indicators

  const LoadingIndicator({
    Key? key,
    this.style = LoadingStyle.circular,
    this.color,
    this.size,
    this.strokeWidth,
    this.message,
    this.isOverlay = false,
    this.backgroundColor,
    this.value,
  }) : super(key: key);

  // Utility method for creating a full screen loading overlay
  static Widget fullScreen({
    LoadingStyle style = LoadingStyle.circular,
    Color? color,
    double? size,
    double? strokeWidth,
    String? message,
    Color? backgroundColor,
  }) {
    return LoadingIndicator(
      style: style,
      color: color,
      size: size,
      strokeWidth: strokeWidth,
      message: message,
      isOverlay: true,
      backgroundColor: backgroundColor,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final indicatorColor = color ?? theme.primaryColor;

    Widget indicator;

    switch (style) {
      case LoadingStyle.circular:
        indicator = _buildCircularIndicator(indicatorColor, theme);
        break;
      case LoadingStyle.linear:
        indicator = _buildLinearIndicator(indicatorColor, theme);
        break;
      case LoadingStyle.shimmer:
        indicator = _buildShimmerIndicator(indicatorColor, theme);
        break;
      case LoadingStyle.dots:
        indicator = _buildDotsIndicator(indicatorColor, theme);
        break;
    }

    // Add message if provided
    if (message != null) {
      indicator = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          indicator,
          SizedBox(height: AppDimensions.spacingM),
          Text(
            message!,
            style: theme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      );
    }

    // Wrap in overlay if needed
    if (isOverlay) {
      return Container(
        color: backgroundColor ?? Colors.black.withOpacity(0.5),
        child: Center(
          child: Container(
            padding: EdgeInsets.all(AppDimensions.paddingL),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: indicator,
          ),
        ),
      );
    }

    return Center(child: indicator);
  }

  Widget _buildCircularIndicator(Color color, ThemeData theme) {
    return SizedBox(
      width: size ?? 40.0,
      height: size ?? 40.0,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth ?? 4.0,
        valueColor: AlwaysStoppedAnimation<Color>(color),
        value: value,
      ),
    );
  }

  Widget _buildLinearIndicator(Color color, ThemeData theme) {
    return SizedBox(
      width: size ?? 200.0,
      child: LinearProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(color),
        backgroundColor: color.withOpacity(0.3),
        value: value,
      ),
    );
  }

  Widget _buildShimmerIndicator(Color color, ThemeData theme) {
    // A simple shimmer effect implementation
    return SizedBox(
      width: size ?? 200.0,
      height: size ?? 40.0,
      child: _ShimmerEffect(
        color: color,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppDimensions.radiusS),
          ),
        ),
      ),
    );
  }

  Widget _buildDotsIndicator(Color color, ThemeData theme) {
    return SizedBox(
      width: size ?? 80.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          3,
          (index) => _JumpingDot(
            color: color,
            size: (size ?? 40.0) / 3,
            delay: index * 0.2,
          ),
        ),
      ),
    );
  }
}

// Simple shimmer effect implementation
class _ShimmerEffect extends StatefulWidget {
  final Widget child;
  final Color color;

  const _ShimmerEffect({
    Key? key,
    required this.child,
    required this.color,
  }) : super(key: key);

  @override
  _ShimmerEffectState createState() => _ShimmerEffectState();
}

class _ShimmerEffectState extends State<_ShimmerEffect> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    _animation = Tween<double>(begin: -2.0, end: 2.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOutSine,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                widget.color.withOpacity(0.5),
                widget.color,
                widget.color.withOpacity(0.5),
              ],
              stops: [
                0.1,
                0.3 + _animation.value * 0.2,
                0.6,
              ],
            ).createShader(bounds);
          },
          child: widget.child,
        );
      },
    );
  }
}

// Jumping dot animation for dot style indicator
class _JumpingDot extends StatefulWidget {
  final Color color;
  final double size;
  final double delay;

  const _JumpingDot({
    Key? key,
    required this.color,
    required this.size,
    required this.delay,
  }) : super(key: key);

  @override
  _JumpingDotState createState() => _JumpingDotState();
}

class _JumpingDotState extends State<_JumpingDot> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    Future.delayed(Duration(milliseconds: (widget.delay * 1000).toInt()), () {
      if (mounted) {
        _controller.repeat(reverse: true);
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
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -5 * _animation.value),
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: widget.color,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }
}
