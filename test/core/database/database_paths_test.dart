import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:workledger/core/database/database_paths.dart';

class _FakePathProviderPlatform extends PathProviderPlatform {
  _FakePathProviderPlatform(this.path);

  final String path;

  @override
  Future<String?> getApplicationDocumentsPath() async => path;
}

void main() {
  test('masterDbPath uses documents directory', () async {
    final original = PathProviderPlatform.instance;
    addTearDown(() => PathProviderPlatform.instance = original);

    PathProviderPlatform.instance = _FakePathProviderPlatform('C:/tmp/workledger');

    final path = await DatabasePaths.masterDbPath();
    final expected = p.join('C:/tmp/workledger', DatabasePaths.masterDbFileName);

    expect(path, expected);
  });

  test('profileDbPath uses profile file name', () async {
    final original = PathProviderPlatform.instance;
    addTearDown(() => PathProviderPlatform.instance = original);

    PathProviderPlatform.instance = _FakePathProviderPlatform('C:/tmp/workledger');

    final path = await DatabasePaths.profileDbPath(7);
    final expected = p.join(
      'C:/tmp/workledger',
      DatabasePaths.profileDbFileName(7),
    );

    expect(path, expected);
  });
}
