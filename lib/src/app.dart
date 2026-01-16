import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/src/common/widget/global_internet_listener.dart';
import 'package:flutter_template/src/resources/themes.dart';
import 'package:flutter_template/src/utils/router.dart';

class Application extends StatelessWidget {
  const Application({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final routerConfig = ref.watch(goRouterProvider);
        return MaterialApp.router(
          routerConfig: routerConfig,
          darkTheme: AppTheme.darkTheme,
          theme: AppTheme.lightTheme,
          builder: (context, child) => GlobalInternetListener(child: child!),
        );
      },
    );
  }
}
