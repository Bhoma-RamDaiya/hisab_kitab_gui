import 'package:dio/dio.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';
import 'package:hisab_kitab/features/membership_request/data/membership_request_model.dart';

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
  Future<Response> sendRequest(MembershipRequestModel request) {
    return apiClient.post(
      AppUrls.sendRequest, // TODO: AppUrls.sendMembershipRequest
      data: request.toJson(),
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
    return apiClient.put(
     AppUrls.approveRequest(requestId), // TODO: AppUrls.approveMembershipRequest
    );
  }

  Future<Response> rejectRequest(int requestId) {
    return apiClient.post(
      '/organization/membership/request/reject', // TODO: AppUrls.rejectMembershipRequest
      data: {'requestId': requestId},
    );
  }
  Future<Response> getRequest(int requestId) {
    return apiClient.get(
      AppUrls.getRequest, // TODO: AppUrls.rejectMembershipRequest,
    );
  }
}