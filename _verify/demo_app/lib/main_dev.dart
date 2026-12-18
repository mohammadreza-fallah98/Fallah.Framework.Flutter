import 'package:demo_app/bootstrap.dart';
import 'package:demo_app/core/config/app_config.dart';

Future<void> main() => bootstrap(AppConfig.fromEnvironment());
