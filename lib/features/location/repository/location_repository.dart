import 'package:dio/dio.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';

class LocationRepository {
  final ApiClient apiClient;

  LocationRepository(this.apiClient);

  Future<Response> getCountryList() async {
     return await apiClient.get(AppUrls.country,);

  }

  Future<Response> getStateList(int? countryId) async {
    return await apiClient.get(AppUrls.states,query: {'countryId':countryId});
  }
}