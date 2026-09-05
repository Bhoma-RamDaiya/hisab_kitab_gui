import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';
class SearchRepository {
  final ApiClient apiClient;
  SearchRepository(this.apiClient);


  Future<Map<String , dynamic>?> getUserData() async{
    final response =await apiClient.get(AppUrls.getUser);
    return response.data['data'];
  }

 Future<Map<String, dynamic>?> getSearchData(String query) async {
    final response = await apiClient.get(AppUrls.searchAllUserSAndOrg, query: {'text':query, 'organizationId':null});
    if(response.statusCode==200){
      return response.data;
    } else {
      return null;
    }

 }


}