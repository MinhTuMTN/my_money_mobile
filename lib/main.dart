import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_money/core/routing/app_router.dart';
import 'package:my_money/core/theme/app_theme.dart';
import 'package:my_money/presentation/features/auth/service/auth_service.dart';
import 'package:my_money/presentation/features/auth/viewmodel/login_view_model.dart';
import 'package:my_money/service_locator.dart';
import 'package:provider/provider.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await setupServiceLocator();
  await initializeDateFormatting('vi', null);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = getIt.get<AuthService>();
    final appRouter = AppRouter(authService).appRouter();
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => LoginViewModel()),
        ChangeNotifierProvider.value(value: authService),
      ],

      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          // Testing
          final mq = MediaQuery.of(context);
          return MediaQuery(
            data: mq.copyWith(textScaler: const TextScaler.linear(1.0)),
            child: child!,
          );
        },
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en'), Locale('vi')],
        routerConfig: appRouter,
      ),
    );
  }
}
