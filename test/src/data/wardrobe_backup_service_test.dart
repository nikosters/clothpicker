import 'dart:typed_data';

import 'package:clothpicker/src/data/wardrobe_backup_service.dart';
import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'backup cipher round trips bytes and rejects a wrong passphrase',
    () async {
      const cipher = BackupCipher();
      final clear = Uint8List.fromList(
        List<int>.generate(256, (index) => index),
      );
      final encrypted = await cipher.encrypt(clear, 'correct horse');

      expect(encrypted['cipherText'], isNotEmpty);
      expect(await cipher.decrypt(encrypted, 'correct horse'), clear);
      expect(
        () => cipher.decrypt(encrypted, 'wrong passphrase'),
        throwsA(isA<SecretBoxAuthenticationError>()),
      );
    },
  );
}
