import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


@RoutePage()
class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key, @pathParam required this.stationId});
  final String stationId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) {  },
      child: const _PaymentView(),
    );
  }
}

class _PaymentView extends StatelessWidget {
  const _PaymentView();

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
