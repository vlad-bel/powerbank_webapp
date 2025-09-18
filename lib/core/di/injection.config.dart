// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:powerbank_webapp/core/router/router.dart' as _i405;
import 'package:powerbank_webapp/feature/payment/data/repository/payment_repository.dart'
    as _i190;
import 'package:powerbank_webapp/feature/payment/presentation/bloc/payment_bloc.dart'
    as _i680;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i190.PaymentRepository>(() => _i190.PaymentRepository());
    gh.factory<_i680.PaymentBloc>(() => _i680.PaymentBloc());
    gh.singleton<_i405.AppRouter>(() => _i405.AppRouter());
    return this;
  }
}
