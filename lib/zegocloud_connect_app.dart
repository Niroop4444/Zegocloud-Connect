import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zegocloud_connect/core/routes/router_provider.dart';
import 'package:zegocloud_connect/utils/constatns/app_strings.dart';
import 'package:zegocloud_connect/utils/theme/theme.dart';

class ZegocloudConnectApp extends ConsumerWidget {
  const ZegocloudConnectApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: AppStrings.appName,
      theme: AppTheme.lightTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
