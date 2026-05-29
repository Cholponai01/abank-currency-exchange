import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

import '../core/constants/hive_constants.dart';

@module
abstract class HiveModule {
  @preResolve
  @Named('conversionHistoryBox')
  Future<Box<String>> conversionHistoryBox() async {
    return Hive.openBox<String>(HiveConstants.conversionHistoryBox);
  }
}
