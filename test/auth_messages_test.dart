// Checks that sign-in errors become clear sentences.
import 'package:farm_weather/logic/auth_messages.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('unknown account or wrong password asks to create an account', () {
    expect(friendlyAuthMessage('invalid-credential'),
        contains('Create an account'));
    expect(friendlyAuthMessage('user-not-found'), contains('Belum punya akun'));
  });

  test('sign-in switched off in the console is explained', () {
    expect(friendlyAuthMessage('operation-not-allowed'),
        contains('Sign-in method'));
  });

  test('every message has English and Indonesian', () {
    for (final code in [
      'invalid-credential', 'email-already-in-use', 'weak-password',
      'invalid-email', 'network-request-failed', 'something-new',
    ]) {
      expect(friendlyAuthMessage(code).split('\n').length, 2, reason: code);
    }
  });
}
