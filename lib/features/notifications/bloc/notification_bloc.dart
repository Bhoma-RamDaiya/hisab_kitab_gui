import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/features/notifications/bloc/notification_state.dart';
import 'package:hisab_kitab/features/notifications/data/save_device_token_request.dart';
import 'package:hisab_kitab/features/notifications/repository/notification_repository.dart';

import 'notification_event.dart';

class NotificationBloc
    extends Bloc<NotificationEvent, NotificationState> {

  final NotificationRepository repository;

  NotificationBloc({required this.repository})
      : super(NotificationInitial()) {
    on<RegisterDeviceToken>(_registerDeviceToken);
  }

  Future<void> _registerDeviceToken(
    RegisterDeviceToken event,
    Emitter<NotificationState> emit,
  ) async {

    emit(DeviceTokenRegistering());

    try {

      final request = SaveDeviceTokenRequest(
        deviceId: event.saveDeviceTokenRequest.deviceId,
        deviceName: event.saveDeviceTokenRequest.deviceName,
        deviceType: event.saveDeviceTokenRequest.deviceType,
        fcmToken: event.saveDeviceTokenRequest.fcmToken,
      );

      await repository.saveDeviceToken(request);

      emit(DeviceTokenRegistered());

    } catch (e) {

      emit(
        DeviceTokenRegistrationFailure(
          e.toString(),
        ),
      );
    }
  }
}