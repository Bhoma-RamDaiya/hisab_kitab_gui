import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';
class ProfileRepository {
  final ApiClient apiClient;
  ProfileRepository(this.apiClient);


 Future<Map<String , dynamic>?> getUserData() async{
  final response =await apiClient.get(AppUrls.getUser);
  return response.data['data'];
 }

  Future<Map<String , dynamic>?> addOrganization(OrganizationRegistration org) async{
   final response =await apiClient.post(AppUrls.addOrganization , data: org.toJson());
   return response.data['data'];
  }

  Future<List<dynamic>?> getAllOrganizations() async {
    final response = await apiClient.get(AppUrls.getAllOrganisationOfuser);
    return response.data['data'];
  }

  Future<Map<String, dynamic>?> updateOrganization(OrganizationRegistrationResponse org) async {
    if (org.registrationId == null) throw Exception("Registration ID is required");
    final response = await apiClient.put(AppUrls.updateOrganisation(org.registrationId!), data: org.toJson());
    return response.data['data'];
  }
}