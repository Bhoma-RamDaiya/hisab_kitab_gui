import 'package:flutter/material.dart';


 class SidebarAnimationWrapper extends StatefulWidget {
   final bool isCollapsed;
   final Duration duration;
   final Widget Function(
       BuildContext context,
       bool visuallyCollapsed,
       double currentWidth,
       AnimationController animationController,
       ) builder;

   const SidebarAnimationWrapper({
     super.key,
     required this.isCollapsed,
     required this.builder,
     this.duration = const Duration(milliseconds: 300),
   });

   @override
   State<SidebarAnimationWrapper> createState() => _SidebarAnimationWrapperState();
 }

 class _SidebarAnimationWrapperState extends State<SidebarAnimationWrapper>
     with SingleTickerProviderStateMixin {
   late final AnimationController _controller;
   late final Animation<double> _widthAnimation;
   bool _visuallyCollapsed = false;

   static const double _expandedWidth = 280.0;
   static const double _collapsedWidth = 76.0;

   @override
   void initState() {
     super.initState();
     _visuallyCollapsed = widget.isCollapsed;
     _controller = AnimationController(
       vsync: this,
       duration: widget.duration,
       // Start at correct position: 0=expanded, 1=collapsed
       value: widget.isCollapsed ? 1.0 : 0.0,
     );
     _widthAnimation = Tween<double>(
       begin: _expandedWidth,
       end: _collapsedWidth,
     ).animate(CurvedAnimation(
       parent: _controller,
       curve: Curves.easeInOut,
     ));
   }

   @override
   void didUpdateWidget(SidebarAnimationWrapper oldWidget) {
     super.didUpdateWidget(oldWidget);
     if (oldWidget.isCollapsed != widget.isCollapsed) {
       if (widget.isCollapsed) {
         // COLLAPSING: flip visual first → then animate width shrinking
         setState(() => _visuallyCollapsed = true);
         _controller.forward();
       } else {
         // EXPANDING: animate width first → flip visual after done
         _controller.reverse().then((_) {
           if (mounted) setState(() => _visuallyCollapsed = false);
         });
       }
     }
   }

   @override
   void dispose() {
     _controller.dispose();
     super.dispose();
   }

   @override
   Widget build(BuildContext context) {
     return AnimatedBuilder(
       animation: _widthAnimation,
       builder: (context, _) {
         return widget.builder(
           context,
           _visuallyCollapsed,
           _widthAnimation.value,
           _controller, // pass controller down exactly like SidebarX does
         );
       },
     );
   }
 }