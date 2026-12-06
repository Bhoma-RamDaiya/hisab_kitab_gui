
class AppUrls {
  static const String baseUrl = 'http://10.99.41.91:8080';

  // ── Auth ───────────────────────────────────────────────
  static const String login = '/auth/login';
  static const String signup = '/auth/signup';
  static const String refreshToken = '/auth/refresh';
  static const String logout = '/auth/logout';
  static const String getUser = '/auth/get/user';
  static const String addOrganization = '/organization/organization_registration';
  static const String getAllRegisterOrganization = '/organization/get_organization_registration';
  static const String approveRegisteredOrg = '/organization/approve_registered_org';
  static const String rejectRegisteredOrg = '/organization/reject_registered_org';

// Add new feature endpoint groups below as you build them, e.g.:
// static const String billingList = '/billing';
// static const String billingCreate = '/billing/create';


// Organizations view
  static const String getAllOrganisationOfuser  = '/organization/allOrganizations';
  static String updateOrganisation(int id) => '/organization/$id';


  //notification
  static String saveNotifications = '/notifications/device-token';

  // Search users & organization
  static String searchAllUserSAndOrg = '/users/search/users';
  //country and state API
  static String country = '/master/api/countries';
  static String states = '/master/api/country/states';

// request s
  static String sendRequest = '/membership-requests/send_request';
  static String getRequest = '/membership-requests/my_invitations';
  static String approveRequest(int requestId) => '/membership-requests/${requestId}/approve';

  //Workers
  static String getMembers(int orgId) => '/organizations/${orgId}/members';

  //Organization product measurement
  static String getMeasurement(int orgId) => '/organizations/${orgId}/measurements';
  static String postNewMeasurement(int orgId) => '/organizations/${orgId}/measurements';
  static String postNewProduct(int orgId) => '/organizations/${orgId}/products';
  static String getProduct(int orgId) => '/organizations/${orgId}/products';
  static String updateProduct(int orgId , int productId) => '/organizations/${orgId}/products/${productId}';



}