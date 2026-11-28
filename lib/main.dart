import 'package:flutter/material.dart';
import 'package:nbi_web/core/utils/initialize.dart';

import 'app/app.dart';

Future<void> main() async {
  await initializeApp();

  runApp(const NbiApp());
}
