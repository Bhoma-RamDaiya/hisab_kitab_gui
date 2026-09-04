import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';
import 'package:hisab_kitab/features/notifications/data/save_device_token_request.dart';

class NotificationRepository {
  final ApiClient apiClient;

  NotificationRepository(this.apiClient);

  Future<void> saveDeviceToken(SaveDeviceTokenRequest request) async{
    await apiClient.post(AppUrls.saveNotifications, data: request.toJson());
  }
}