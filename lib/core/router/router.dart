import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';
import 'package:powerbank_webapp/core/router/payment_guard.dart';

import 'router.gr.dart';

@singleton
@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends $AppRouter {
  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: PaymentRoute.page,
          path: '/pay/:stationId',
          initial: true,
          guards: [PaymentGuard()],
        ),
        AutoRoute(page: SuccessRoute.page, path: '/success'),
        AutoRoute(page: ErrorRoute.page, path: '/error'),
        RedirectRoute(path: '/pay', redirectTo: '/error'),
        RedirectRoute(path: '*', redirectTo: '/error'),
      ];
}
