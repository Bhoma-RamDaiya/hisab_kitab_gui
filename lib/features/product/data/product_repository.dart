import 'package:dio/dio.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';
import 'package:hisab_kitab/features/product/data/product_model.dart';



class ProductRepository  {
  final ApiClient apiClient;

  ProductRepository(this.apiClient);

  Future<List<dynamic>> getMeasurements(int organizationId) async {
    final response = await apiClient.get(
      AppUrls.getMeasurement(organizationId),
    );
    final data = response.data;
    if (data is Map<String, dynamic> && data['data'] is List) {
      return data['data'] as List<dynamic>;
    }
    if (data is List) {
      return data;
    }
    return [];
  }
  Future<Response> getProducts(int organizationId) async {
    return apiClient.get(
      AppUrls.getProduct(organizationId),
    );
  }

  Future<Response> updateProduct(
    int organizationId,
    int productId, {
    required ProductModel productModel,
  }) async {
    return apiClient.put(
      AppUrls.updateProduct(organizationId, productId),
      data: productModel.toJson(includeIds: true),
    );
  }

  Future<Response> saveMeasurement(int organizationId, {required String measurementName , required String measurementUnit}) async {
    final response = await apiClient.post(
      AppUrls.postNewMeasurement(organizationId),
      data: {
        'name':measurementName,
        'unit':measurementUnit,
      }
    );
  return response;
  }
  Future<Response> saveProduct(int organizationId, {required ProductModel productModel ,}) async {
    final Map<String, dynamic> map = productModel.toJson();
    final response = await apiClient.post(
      AppUrls.postNewProduct(organizationId),
      data: map
    );
  return response;
  }

}
