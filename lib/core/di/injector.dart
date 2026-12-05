import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/features/auth/auth_module.dart';
import 'package:hisab_kitab/features/billing/billing_module.dart';
import 'package:hisab_kitab/features/dashboard/dashboard_module.dart';
import 'package:hisab_kitab/features/location/location_module.dart';
import 'package:hisab_kitab/features/membership_request/membership_request_module.dart';
import 'package:hisab_kitab/features/organization/organization_module.dart';
import 'package:hisab_kitab/features/product/product_module.dart';
import 'package:hisab_kitab/features/profile/profile_module.dart';
import 'package:hisab_kitab/features/search/search_module.dart';
import 'package:hisab_kitab/features/workers/worker_module.dart';

import 'app_module.dart';
import 'injectable_module.dart';

final getIt = GetIt.instance;

/// Every feature module gets listed here, in dependency order.
/// AppModule must come first since other modules depend on what
/// it registers (ApiClient, etc.).
final List<InjectableModule> _modules = [
  AppModule(),
  AuthModule(),
  DashboardModule(),
  BillingModule(),
  ProfileModule(),
  OrganizationModule(),
  WorkerModule(),
  SearchModule(),
  LocationModule(),
  MembershipRequestModule(),
  ProductModule(),
];

Future<void> setupInjector() async {
  for (final module in _modules) {
    module.register(getIt);
  }
}