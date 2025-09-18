// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i3;
import 'package:flutter/material.dart' as _i4;
import 'package:powerbank_webapp/feature/payment/presentation/view/payment_page.dart'
    as _i1;
import 'package:powerbank_webapp/feature/payment/presentation/view/success_page.dart'
    as _i2;

abstract class $AppRouter extends _i3.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i3.PageFactory> pagesMap = {
    PaymentRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<PaymentRouteArgs>(
          orElse: () =>
              PaymentRouteArgs(stationId: pathParams.getString('stationId')));
      return _i3.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i1.PaymentPage(
          key: args.key,
          stationId: args.stationId,
        ),
      );
    },
    SuccessRoute.name: (routeData) {
      return _i3.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i2.SuccessPage(),
      );
    },
  };
}

/// generated route for
/// [_i1.PaymentPage]
class PaymentRoute extends _i3.PageRouteInfo<PaymentRouteArgs> {
  PaymentRoute({
    _i4.Key? key,
    required String stationId,
    List<_i3.PageRouteInfo>? children,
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

  static const _i3.PageInfo<PaymentRouteArgs> page =
      _i3.PageInfo<PaymentRouteArgs>(name);
}

class PaymentRouteArgs {
  const PaymentRouteArgs({
    this.key,
    required this.stationId,
  });

  final _i4.Key? key;

  final String stationId;

  @override
  String toString() {
    return 'PaymentRouteArgs{key: $key, stationId: $stationId}';
  }
}

/// generated route for
/// [_i2.SuccessPage]
class SuccessRoute extends _i3.PageRouteInfo<void> {
  const SuccessRoute({List<_i3.PageRouteInfo>? children})
      : super(
          SuccessRoute.name,
          initialChildren: children,
        );

  static const String name = 'SuccessRoute';

  static const _i3.PageInfo<void> page = _i3.PageInfo<void>(name);
}
