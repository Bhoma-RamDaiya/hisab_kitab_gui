import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// ── STATE ──────────────────────────────────────────────────
class LayoutState extends Equatable {
  final bool isSidebarCollapsed;
  final Widget? endDrawerContent;
  final String? activeRoute;
  final int endDrawerTriggerCount;

  const LayoutState({
    this.isSidebarCollapsed = false,
    this.endDrawerContent,
    this.activeRoute,
    this.endDrawerTriggerCount = 0,
  });

  LayoutState copyWith({
    bool? isSidebarCollapsed,
    Widget? Function()? endDrawerContent,
    String? activeRoute,
    int? endDrawerTriggerCount,
  }) {
    return LayoutState(
      isSidebarCollapsed: isSidebarCollapsed ?? this.isSidebarCollapsed,
      endDrawerContent: endDrawerContent != null ? endDrawerContent() : this.endDrawerContent,
      activeRoute: activeRoute ?? this.activeRoute,
      endDrawerTriggerCount: endDrawerTriggerCount ?? this.endDrawerTriggerCount,
    );
  }

  @override
  List<Object?> get props => [
        isSidebarCollapsed,
        endDrawerContent,
        activeRoute,
        endDrawerTriggerCount,
      ];
}

// ── EVENTS ─────────────────────────────────────────────────
abstract class LayoutEvent extends Equatable {
  const LayoutEvent();

  @override
  List<Object?> get props => [];
}

class ToggleSidebar extends LayoutEvent {}

class SetSidebarCollapsed extends LayoutEvent {
  final bool collapsed;
  const SetSidebarCollapsed(this.collapsed);

  @override
  List<Object?> get props => [collapsed];
}

class ShowEndDrawer extends LayoutEvent {
  final Widget content;
  const ShowEndDrawer(this.content);

  @override
  List<Object?> get props => [content];
}

class ClearEndDrawer extends LayoutEvent {}

class SetActiveRoute extends LayoutEvent {
  final String routePath;
  const SetActiveRoute(this.routePath);

  @override
  List<Object?> get props => [routePath];
}

// ── BLOC ───────────────────────────────────────────────────
class LayoutBloc extends Bloc<LayoutEvent, LayoutState> {
  LayoutBloc() : super(const LayoutState()) {
    on<ToggleSidebar>(_onToggleSidebar);
    on<SetSidebarCollapsed>(_onSetSidebarCollapsed);
    on<ShowEndDrawer>(_onShowEndDrawer);
    on<ClearEndDrawer>(_onClearEndDrawer);
    on<SetActiveRoute>(_onSetActiveRoute);
  }

  void _onToggleSidebar(ToggleSidebar event, Emitter<LayoutState> emit) {
    emit(state.copyWith(isSidebarCollapsed: !state.isSidebarCollapsed));
  }

  void _onSetSidebarCollapsed(SetSidebarCollapsed event, Emitter<LayoutState> emit) {
    emit(state.copyWith(isSidebarCollapsed: event.collapsed));
  }

  void _onShowEndDrawer(ShowEndDrawer event, Emitter<LayoutState> emit) {
    emit(state.copyWith(
      endDrawerContent: () => event.content,
      endDrawerTriggerCount: state.endDrawerTriggerCount + 1,
    ));
  }

  void _onClearEndDrawer(ClearEndDrawer event, Emitter<LayoutState> emit) {
    emit(state.copyWith(endDrawerContent: () => null));
  }

  void _onSetActiveRoute(SetActiveRoute event, Emitter<LayoutState> emit) {
    emit(state.copyWith(activeRoute: event.routePath));
  }
}
