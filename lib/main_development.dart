import 'bootstrap/bootstrap.dart';
import 'core/config/app_config.dart';
import 'core/config/flavor.dart';

Future<void> main() {
  return bootstrap(config: AppConfig.forFlavor(Flavor.development));
}
