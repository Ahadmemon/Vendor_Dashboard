import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme.dart';
import 'providers/auth_provider.dart';
import 'providers/vendor_provider.dart';
import 'screens/auth/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Support maximum refresh rate supported by device display (e.g. 90Hz, 120Hz, 144Hz)
  try {
    final view = PlatformDispatcher.instance.views.first;
    debugPrint('Device display refresh rate: ${view.display.refreshRate} Hz');
  } catch (_) {}

  runApp(const VendorTaskApp());
}

class VendorTaskApp extends StatelessWidget {
  const VendorTaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => VendorProvider()),
      ],
      child: MaterialApp(
        title: 'Top Interiors India - Vendor Portal',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const LoginScreen(),
      ),
    );
  }
}
