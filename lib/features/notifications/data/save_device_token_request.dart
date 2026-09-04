import 'package:equatable/equatable.dart';

class SaveDeviceTokenRequest extends Equatable{
  final String deviceId;
  final String deviceName;
  final String deviceType;
  final String fcmToken;

  const SaveDeviceTokenRequest({
    required this.deviceId,
    required this.deviceName,
    required this.deviceType,
    required this.fcmToken,
  });

  Map<String, dynamic> toJson() {
    return {
      'deviceId': deviceId,
      'deviceName': deviceName,
      'deviceType': deviceType,
      'fcmToken': fcmToken,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [deviceId, deviceName,deviceType,fcmToken];
}