import 'package:dio/dio.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';

class SearchRepository {
  final ApiClient apiClient;
  SearchRepository(this.apiClient);

  Future<Map<String, dynamic>?> getUserData() async {
    final response = await apiClient.get(AppUrls.getUser);
    return response.data['data'];
  }

  /// organizationId is now a real parameter, not hardcoded null.
  /// Pass the CURRENT active organization's id (from
  /// OrganizationBloc.state.activeOrganization?.id) — null means
  /// Personal mode, so results/flags reflect personal connections only;
  /// a real id means results/flags are scoped to that organization,
  /// matching the same null = personal / non-null = org-scoped
  /// convention used for sending membership requests.
  Future<Response> getSearchData(String query, {int? organizationId}) async {
    return await apiClient.get(
      AppUrls.searchAllUserSAndOrg,
      query: {'text': query, 'organizationId': organizationId},
    );
  }
}