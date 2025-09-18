// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i2;
import 'package:flutter/material.dart' as _i3;
import 'package:powerbank_webapp/feature/payment/presentation/payment_page.dart'
    as _i1;

abstract class $AppRouter extends _i2.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i2.PageFactory> pagesMap = {
    PaymentRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<PaymentRouteArgs>(
          orElse: () =>
              PaymentRouteArgs(stationId: pathParams.getString('stationId')));
      return _i2.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i1.PaymentPage(
          key: args.key,
          stationId: args.stationId,
        ),
      );
    }
  };
}

/// generated route for
/// [_i1.PaymentPage]
class PaymentRoute extends _i2.PageRouteInfo<PaymentRouteArgs> {
  PaymentRoute({
    _i3.Key? key,
    required String stationId,
    List<_i2.PageRouteInfo>? children,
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

  static const _i2.PageInfo<PaymentRouteArgs> page =
      _i2.PageInfo<PaymentRouteArgs>(name);
}

class PaymentRouteArgs {
  const PaymentRouteArgs({
    this.key,
    required this.stationId,
  });

  final _i3.Key? key;

  final String stationId;

  @override
  String toString() {
    return 'PaymentRouteArgs{key: $key, stationId: $stationId}';
  }
}
