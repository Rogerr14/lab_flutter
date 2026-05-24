


import 'package:lab_flutter/env/config/config_base.dart';
import 'package:lab_flutter/env/config/config_prod.dart';

class Environment {
  static final Environment _environment = Environment._internal();

  factory Environment() => _environment;
  Environment._internal();

  static const String prod = 'prod';
  

  ConfigBase? config;

  void initconfig(String env){
    config = _getConfig(env);
  }
  

  ConfigBase _getConfig(String env) {
    switch (env) {
      case prod:
        return ProvEnv();
      default:
        return ProvEnv();
    }
  }

}