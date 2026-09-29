import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/di/injectable_module.dart';
import 'package:hisab_kitab/core/network/local_storage/organization_storage.dart';
import 'package:hisab_kitab/features/profile/data/profile_repostiory.dart';

import 'bloc/organization_bloc.dart';

class OrganizationModule implements InjectableModule {
  @override
  void register(GetIt getIt) {
    getIt.registerLazySingleton<OrganizationStorage>(() => OrganizationStorage());

    // LAZY SINGLETON — this is what makes the active organization
    // survive navigating away and back, unlike ProfileBloc's factory
    // registration.
    getIt.registerLazySingleton<OrganizationBloc>(
          () => OrganizationBloc(getIt<ProfileRepository>(), getIt<OrganizationStorage>()),
    );
  }
}