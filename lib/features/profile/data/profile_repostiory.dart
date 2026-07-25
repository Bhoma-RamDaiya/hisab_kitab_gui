import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';
class ProfileRepository {
  final ApiClient apiClient;
  ProfileRepository(this.apiClient);


 Future<Map<String , dynamic>?> getUserData() async{
  final response =await apiClient.get(AppUrls.getUser);
  return response.data['data'];
 }
}