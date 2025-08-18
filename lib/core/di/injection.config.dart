// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:travel_case/data/services/travel_service.dart' as _i348;
import 'package:travel_case/presentation/home/cubit/home_cubit.dart' as _i435;
import 'package:travel_case/presentation/language/cubit/language_cubit.dart'
    as _i715;
import 'package:travel_case/presentation/login/cubit/login_cubit.dart' as _i404;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i348.TravelService>(() => _i348.TravelService());
    gh.factory<_i715.LanguageCubit>(() => _i715.LanguageCubit());
    gh.factory<_i404.LoginCubit>(() => _i404.LoginCubit());
    gh.factory<_i435.HomeCubit>(
      () => _i435.HomeCubit(gh<_i348.TravelService>()),
    );
    return this;
  }
}
