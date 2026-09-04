sealed class NotificationState {
  const NotificationState();
}
class NotificationInitial extends NotificationState {}

class DeviceTokenRegistering extends NotificationState {}

class DeviceTokenRegistered extends NotificationState {}

class DeviceTokenRegistrationFailure extends NotificationState {
  final String message;

  const DeviceTokenRegistrationFailure(this.message);
}