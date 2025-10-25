import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:vpn_server/router/router.dart';
import 'package:vpn_server/theme/theme.dart';


class VpnApp extends StatelessWidget {
  const VpnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Servers UI',
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1C2A3A),
        fontFamily: 'Roboto',
        textTheme: vpnTheme,
      ),
      routes: routes,
    );
  }
}
