import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/di/injectable_module.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/features/membership_request/bloc/membership_request_bloc.dart';
import 'package:hisab_kitab/features/membership_request/data/membership_request_repository.dart';

class MembershipRequestModule implements InjectableModule {
  @override
  void register(GetIt getIt) {
    getIt.registerFactory<MembershipRequestRepository>(
          () => MembershipRequestRepository(getIt<ApiClient>()),
    );
    getIt.registerFactory<MembershipRequestBloc>(
          () => MembershipRequestBloc(getIt<MembershipRequestRepository>()),
    );
  }
}