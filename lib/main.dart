import 'package:eventpass_poc/app/app.dart';
import 'package:eventpass_poc/app/di/injection.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const EventPassApp());
}
