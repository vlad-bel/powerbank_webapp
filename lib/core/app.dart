import 'package:flutter/material.dart';
import 'package:powerbank_webapp/core/di/injection.dart';
import 'package:powerbank_webapp/core/router/router.dart';
import 'package:powerbank_webapp/core/theme/app_theme.dart';

class LoanAndMortgageApp extends StatefulWidget {
  const LoanAndMortgageApp({super.key});

  @override
  State<LoanAndMortgageApp> createState() => _LoanAndMortgageAppState();
}

class _LoanAndMortgageAppState extends State<LoanAndMortgageApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: "Get Powerbank",
      theme: light,
      routerConfig: getIt<AppRouter>().config(),
    );
  }
}
