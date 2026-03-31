import 'package:auto_route/auto_route.dart';
import 'package:powerbank_webapp/core/router/router.gr.dart';

class PaymentGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final fromPath = resolver.route.pathParams.optString('stationId');

    final fromQuery = resolver.route.queryParams.optString('stationID');

    final stationId = (fromPath ?? fromQuery)?.trim();

    if (stationId != null && stationId.isNotEmpty) {
      resolver.next(true);
    } else {
      router.replace(ErrorRoute(message: 'Не указан stationId в URL.'));
    }
  }
}
