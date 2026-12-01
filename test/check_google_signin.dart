import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';

void main() {
  test('check GoogleSignIn API', () async {
    final googleSignIn = GoogleSignIn();
    final account = await googleSignIn.signIn();
    expect(account, isNull);
  });
}
