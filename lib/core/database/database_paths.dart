import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class DatabasePaths {
  const DatabasePaths._();

  static const String masterDbFileName = 'workledger_master.db';

  static String profileDbFileName(int profileId) {
    return 'workledger_$profileId.db';
  }

  static Future<String> masterDbPath() {
    return _pathForFile(masterDbFileName);
  }

  static Future<String> profileDbPath(int profileId) {
    return _pathForFile(profileDbFileName(profileId));
  }

  static Future<String> _pathForFile(String fileName) async {
    final directory = await getApplicationDocumentsDirectory();
    return p.join(directory.path, fileName);
  }
}
