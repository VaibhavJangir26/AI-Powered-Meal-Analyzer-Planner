import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvironmentVariable {
  static String get fileName {
    if (kReleaseMode) {
      return ".env.production";
    }
    return ".env.development";
  }

  static String get googleApiUrl {
    return dotenv.env['GOOGLE_API'] ?? "Api Url not found";
  }
}
