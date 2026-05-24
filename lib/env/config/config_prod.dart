


import 'package:lab_flutter/env/config/config_base.dart';

class ProvEnv extends ConfigBase {
  @override
  String get apiBaseUrl => 'https://pokeapi.co/api/v2/pokemon';

  @override
  String get environmentName => 'Production';
}