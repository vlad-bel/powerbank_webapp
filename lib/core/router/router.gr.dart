// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i4;
import 'package:flutter/material.dart' as _i5;
import 'package:powerbank_webapp/feature/payment/presentation/view/error_page.dart'
    as _i1;
import 'package:powerbank_webapp/feature/payment/presentation/view/payment_page.dart'
    as _i2;
import 'package:powerbank_webapp/feature/payment/presentation/view/success_page.dart'
    as _i3;

abstract class $AppRouter extends _i4.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i4.PageFactory> pagesMap = {
    ErrorRoute.name: (routeData) {
      final args = routeData.argsAs<ErrorRouteArgs>(
          orElse: () => const ErrorRouteArgs());
      return _i4.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i1.ErrorPage(
          key: args.key,
          message: args.message,
        ),
      );
    },
    PaymentRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<PaymentRouteArgs>(
          orElse: () =>
              PaymentRouteArgs(stationId: pathParams.getString('stationId')));
      return _i4.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i2.PaymentPage(
          key: args.key,
          stationId: args.stationId,
        ),
      );
    },
    SuccessRoute.name: (routeData) {
      return _i4.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i3.SuccessPage(),
      );
    },
  };
}

/// generated route for
/// [_i1.ErrorPage]
class ErrorRoute extends _i4.PageRouteInfo<ErrorRouteArgs> {
  ErrorRoute({
    _i5.Key? key,
    String? message,
    List<_i4.PageRouteInfo>? children,
  }) : super(
          ErrorRoute.name,
          args: ErrorRouteArgs(
            key: key,
            message: message,
          ),
          initialChildren: children,
        );

  static const String name = 'ErrorRoute';

  static const _i4.PageInfo<ErrorRouteArgs> page =
      _i4.PageInfo<ErrorRouteArgs>(name);
}

class ErrorRouteArgs {
  const ErrorRouteArgs({
    this.key,
    this.message,
  });

  final _i5.Key? key;

  final String? message;

  @override
  String toString() {
    return 'ErrorRouteArgs{key: $key, message: $message}';
  }
}

/// generated route for
/// [_i2.PaymentPage]
class PaymentRoute extends _i4.PageRouteInfo<PaymentRouteArgs> {
  PaymentRoute({
    _i5.Key? key,
    required String stationId,
    List<_i4.PageRouteInfo>? children,
  }) : super(
          PaymentRoute.name,
          args: PaymentRouteArgs(
            key: key,
            stationId: stationId,
          ),
          rawPathParams: {'stationId': stationId},
          initialChildren: children,
        );

  static const String name = 'PaymentRoute';

  static const _i4.PageInfo<PaymentRouteArgs> page =
      _i4.PageInfo<PaymentRouteArgs>(name);
}

class PaymentRouteArgs {
  const PaymentRouteArgs({
    this.key,
    required this.stationId,
  });

  final _i5.Key? key;

  final String stationId;

  @override
  String toString() {
    return 'PaymentRouteArgs{key: $key, stationId: $stationId}';
  }
}

/// generated route for
/// [_i3.SuccessPage]
class SuccessRoute extends _i4.PageRouteInfo<void> {
  const SuccessRoute({List<_i4.PageRouteInfo>? children})
      : super(
          SuccessRoute.name,
          initialChildren: children,
        );

  static const String name = 'SuccessRoute';

  static const _i4.PageInfo<void> page = _i4.PageInfo<void>(name);
}
