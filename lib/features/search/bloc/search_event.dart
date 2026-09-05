import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

sealed class SearchEvent extends Equatable {
  const SearchEvent();
  @override
  List<Object?> get props => [];
}

class SearchTabChanged extends SearchEvent{
 final String tab;
  const SearchTabChanged(this.tab);
  @override
  List<Object?> get props => [tab];
}

class SearchQueryChanged extends SearchEvent {
  final String query;
  const SearchQueryChanged(this.query);
  @override
  List<Object?> get props => [query];
}