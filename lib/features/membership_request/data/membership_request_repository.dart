import 'package:dio/dio.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';

/// TODO: these four endpoints don't exist yet in AppUrls — add them there
/// (see the note below) once confirmed with your backend team. The paths
/// here are placeholders following your existing '/organization/...'
/// convention, not confirmed real endpoints.
///
/// Add to AppUrls:
///   static const String sendMembershipRequest = '/organization/membership/request';
///   static const String cancelMembershipRequest = '/organization/membership/request/cancel';
///   static const String approveMembershipRequest = '/organization/membership/request/approve';
///   static const String rejectMembershipRequest = '/organization/membership/request/reject';
class MembershipRequestRepository {
  final ApiClient apiClient;
  MembershipRequestRepository(this.apiClient);

  /// entityId = the SearchEntity's id (the user being invited/requested).
  /// organizationId = active organization — pass the currently active
  /// org's id from OrganizationBloc at the call site.
  Future<Response> sendRequest({required int entityId, int? organizationId}) {
    return apiClient.post(
      '/organization/membership/request', // TODO: AppUrls.sendMembershipRequest
      data: {'entityId': entityId, 'organizationId': organizationId},
    );
  }

  Future<Response> cancelRequest({required int entityId, int? organizationId}) {
    return apiClient.post(
      '/organization/membership/request/cancel', // TODO: AppUrls.cancelMembershipRequest
      data: {'entityId': entityId, 'organizationId': organizationId},
    );
  }

  /// requestId = the id of the pending request itself (from a "Pending
  /// Requests" list endpoint you'll build later) — NOT the entity id.
  Future<Response> approveRequest(int requestId) {
    return apiClient.post(
      '/organization/membership/request/approve', // TODO: AppUrls.approveMembershipRequest
      data: {'requestId': requestId},
    );
  }

  Future<Response> rejectRequest(int requestId) {
    return apiClient.post(
      '/organization/membership/request/reject', // TODO: AppUrls.rejectMembershipRequest
      data: {'requestId': requestId},
    );
  }
}