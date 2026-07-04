import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RouteBinding<B extends StateStreamableSource<Object?>> extends StatelessWidget {
  final B Function() bloc;
  final Widget child;

  const RouteBinding({super.key, required this.bloc, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<B>(
      create: (_) => bloc(),
      child: child,
    );
  }
}