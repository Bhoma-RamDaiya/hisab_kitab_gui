import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';

class SearchState extends Equatable {
  final String activeTab;
  final bool isLoading;
  final List<OrganizationResponse> results; // replace `dynamic` with your actual result model later
  final String? error;

  const SearchState({
    this.activeTab = 'All Results',
    this.isLoading = false,
    this.results = const [],
    this.error,
  });

  SearchState copyWith({
    String? activeTab,
    bool? isLoading,
    List<OrganizationResponse>? results,
    String? error,
  }) {
    return SearchState(
      activeTab: activeTab ?? this.activeTab,
      isLoading: isLoading ?? this.isLoading,
      results: results ?? this.results,
      error: error,
    );
  }

  @override
  List<Object?> get props => [activeTab, isLoading, results, error];
}