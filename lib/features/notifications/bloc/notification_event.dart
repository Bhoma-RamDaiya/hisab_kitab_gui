import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/notifications/data/save_device_token_request.dart';

sealed class NotificationEvent extends Equatable{
  @override
  List<Object?> get props => [];
}
class RegisterDeviceToken extends NotificationEvent {
  SaveDeviceTokenRequest saveDeviceTokenRequest;
  RegisterDeviceToken({required this.saveDeviceTokenRequest});
  @override
  List<Object?> get props => [
   saveDeviceTokenRequest
  ];
}