import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nbi_web/core/constants/app_assets.dart';

import '../models/splash_model.dart';
import '../repositories/splash_repository.dart';

class SplashProvider extends ChangeNotifier {
  final SplashRepository _repository;
  SplashModel _model = const SplashModel();
  Timer? _timer;
  bool _isNavigated = false;

  SplashProvider({SplashRepository? repository})
    : _repository = repository ?? SplashRepositoryImpl();

  SplashModel get model => _model;
  bool get isNavigated => _isNavigated;

  void startSplashTimer(VoidCallback onComplete) {
    if (_timer != null) return;

    _repository.initializeApp().then((updated) {
      _model = updated;
      notifyListeners();
    });

    _timer = Timer(_model.displayDuration, () {
      if (!_isNavigated) {
        _isNavigated = true;
        onComplete();
      }
    });
  }

  bool _assetsReady = false;
  bool _preloading = false;
  bool get assetsReady => _assetsReady;

  Future<void> preloadAssets(BuildContext context) async {
    if (_preloading) return;
    _preloading = true;
    try {
      await Future.wait([
        GoogleFonts.pendingFonts([
          GoogleFonts.montserrat(fontWeight: FontWeight.w900),
        ]),
        precacheImage(const AssetImage(AppAssets.logo), context),
      ]).timeout(const Duration(seconds: 4)); // never hang on a slow network
    } catch (_) {
      // fall through and show the splash anyway
    }
    _assetsReady = true;
    notifyListeners();
  }

  void cancelSplashTimer() {
    _timer?.cancel();
    _timer = null;
    _isNavigated = true;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
