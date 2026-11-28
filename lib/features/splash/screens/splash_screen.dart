import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/background_shapes.dart';
import '../providers/splash_provider.dart';
import '../widgets/splash_logo_view.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  void _navigateToNext(BuildContext context) {
    context.read<SplashProvider>().cancelSplashTimer();
    Navigator.pushReplacementNamed(context, AppRoutes.selectRole);
  }

  @override
  Widget build(BuildContext context) {
    final ready = context.select<SplashProvider, bool>((p) => p.assetsReady);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!context.mounted) return;
      final splash = context.read<SplashProvider>();
      await splash.preloadAssets(context);
      if (!context.mounted) return;
      splash.startSplashTimer(() {
        if (context.mounted && ModalRoute.of(context)?.isCurrent == true) {
          _navigateToNext(context);
        }
      });
    });

    return Scaffold(
      backgroundColor: AppColors.bgWhite,
      body: InkWell(
        onTap: () => _navigateToNext(context),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 250),
          opacity: ready ? 1 : 0,
          child: const Stack(
            children: [
              BackgroundShapes(showTopLeft: true, showBottomRight: true),
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: SplashLogoView(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
