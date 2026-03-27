import 'package:flutter/material.dart';

/// Custom page route transition with slide animation
class SlidePageRoute extends PageRouteBuilder {
  final Widget page;

  SlidePageRoute({required this.page})
    : super(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;

          var tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 600),
      );
}

/// Fade page route transition
class FadePageRoute extends PageRouteBuilder {
  final Widget page;

  FadePageRoute({required this.page})
    : super(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation.drive(Tween(begin: 0.0, end: 1.0)),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 500),
      );
}

/// Staggered list animation
class StaggeredListView extends StatefulWidget {
  final List<Widget> children;
  final int itemCount;
  final Duration duration;
  final Duration staggerDuration;

  const StaggeredListView({
    required this.children,
    required this.itemCount,
    this.duration = const Duration(milliseconds: 800),
    this.staggerDuration = const Duration(milliseconds: 100),
    super.key,
  });

  @override
  State<StaggeredListView> createState() => _StaggeredListViewState();
}

class _StaggeredListViewState extends State<StaggeredListView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.itemCount,
      itemBuilder: (context, index) {
        var delay = widget.staggerDuration * index;
        var begin = delay.inMilliseconds / widget.duration.inMilliseconds;

        var tween = Tween(
          begin: 0.0,
          end: 1.0,
        ).chain(CurveTween(curve: Interval(begin, 1.0, curve: Curves.easeOut)));

        return FadeTransition(
          opacity: _controller.drive(tween),
          child: SlideTransition(
            position: _controller.drive(
              Tween<Offset>(
                begin: const Offset(0.3, 0.0),
                end: Offset.zero,
              ).chain(CurveTween(curve: Interval(begin, 1.0))),
            ),
            child: widget.children[index],
          ),
        );
      },
    );
  }
}

/// Fade in and fade out widget
class FadeInOutWidget extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const FadeInOutWidget({
    required this.child,
    this.duration = const Duration(milliseconds: 500),
    super.key,
  });

  @override
  State<FadeInOutWidget> createState() => _FadeInOutWidgetState();
}

class _FadeInOutWidgetState extends State<FadeInOutWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _controller, child: widget.child);
  }
}

/// Animated container with multiple property animations
class AnimatedCustomContainer extends StatefulWidget {
  final double width;
  final double height;
  final Color color;
  final BorderRadius? borderRadius;
  final Widget? child;
  final BoxDecoration decoration;
  final Duration duration;

  const AnimatedCustomContainer({
    required this.width,
    required this.height,
    required this.color,
    required this.decoration,
    this.borderRadius,
    this.child,
    this.duration = const Duration(milliseconds: 400),
    super.key,
  });

  @override
  State<AnimatedCustomContainer> createState() =>
      _AnimatedCustomContainerState();
}

class _AnimatedCustomContainerState extends State<AnimatedCustomContainer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween(begin: 0.8, end: 1.0).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
      ),
      child: FadeTransition(
        opacity: _controller,
        child: AnimatedContainer(
          duration: widget.duration,
          width: widget.width,
          height: widget.height,
          decoration: widget.decoration,
          child: widget.child,
        ),
      ),
    );
  }
}

/// Hero animation wrapper
class HeroAnimationWrapper extends StatelessWidget {
  final String tag;
  final Widget child;

  const HeroAnimationWrapper({
    required this.tag,
    required this.child,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(tag: tag, child: child);
  }
}
