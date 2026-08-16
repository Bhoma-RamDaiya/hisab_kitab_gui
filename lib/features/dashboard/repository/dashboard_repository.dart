import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';

class DashboardRepository {
  final ApiClient apiClient;

  DashboardRepository(this.apiClient);

  /// Fetches all pending organization registration requests.
  /// Only called when userRole == 'super_admin'.
  Future<List<OrganizationRegistrationResponse>> getAllRegisteredOrganizations() async {
    final response = await apiClient.get(AppUrls.getAllRegisterOrganization);
    final List<dynamic> data = response.data['data'] ?? [];
    return data
        .map((e) => OrganizationRegistrationResponse.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> approveOrganization(int registrationId) async {
    await apiClient.put(
      AppUrls.approveRegisteredOrg,
      queryParameters: {'orgId': registrationId},
    );
  }

  Future<void> rejectOrganization(int registrationId) async {
    await apiClient.put(
      AppUrls.rejectRegisteredOrg,
      queryParameters: {'orgId': registrationId},
    );
  }
}