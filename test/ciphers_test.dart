import 'package:cipher_app/utils/ciphers.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Caesar cipher', () {
    final c = CaesarCipher();

    test('1. encrypts normal text', () {
      expect(c.encrypt('HELLO', '3'), 'KHOOR');
    });

    test('2. decrypts and recovers the original message', () {
      expect(c.decrypt('KHOOR', '3'), 'HELLO');
    });

    test('3. different keys give different results (and wrap around)', () {
      expect(c.encrypt('HELLO', '7'), 'OLSSV');
      expect(c.encrypt('xyz XYZ', '3'), 'abc ABC');
    });

    test('4. keeps case, spaces and symbols', () {
      expect(c.encrypt('Hello, World!', '5'), 'Mjqqt, Btwqi!');
      expect(c.decrypt('Mjqqt, Btwqi!', '5'), 'Hello, World!');
    });

    test('5. rejects empty text and empty key', () {
      expect(() => c.encrypt('', '3'), throwsA(isA<CipherException>()));
      expect(() => c.encrypt('   ', '3'), throwsA(isA<CipherException>()));
      expect(() => c.encrypt('HELLO', ''), throwsA(isA<CipherException>()));
    });

    test('6. rejects invalid keys', () {
      expect(() => c.encrypt('HELLO', 'abc'), throwsA(isA<CipherException>()));
      expect(() => c.encrypt('HELLO', '0'), throwsA(isA<CipherException>()));
      expect(() => c.encrypt('HELLO', '26'), throwsA(isA<CipherException>()));
      expect(() => c.decrypt('KHOOR', '-3'), throwsA(isA<CipherException>()));
      expect(() => c.encrypt('HELLO', '3.5'), throwsA(isA<CipherException>()));
    });
  });

  group('Multiplicative cipher', () {
    final m = MultiplicativeCipher();

    test('1. encrypts normal text', () {
      expect(m.encrypt('HELLO', '3'), 'VMHHQ');
    });

    test('2. decrypts and recovers the original message', () {
      expect(m.decrypt('VMHHQ', '3'), 'HELLO');
    });

    test('3. different keys give different results', () {
      expect(m.encrypt('HELLO', '5'), 'JUDDS');
      expect(m.encrypt('HELLO', '7'), 'XCZZU');
      expect(m.encrypt('HELLO', '25'), 'TWPPM');
    });

    test('4. keeps case and symbols', () {
      final enc = m.encrypt('Hello, World!', '7');
      expect(enc, 'Xczzu, Yupzv!');
      expect(m.decrypt(enc, '7'), 'Hello, World!');
    });

    test('5. rejects empty text and empty key', () {
      expect(() => m.encrypt('', '3'), throwsA(isA<CipherException>()));
      expect(() => m.encrypt('HELLO', ''), throwsA(isA<CipherException>()));
    });

    test('6. rejects keys not coprime with 26 and non-numbers', () {
      expect(() => m.encrypt('HELLO', '2'), throwsA(isA<CipherException>()));
      expect(() => m.encrypt('HELLO', '13'), throwsA(isA<CipherException>()));
      expect(() => m.encrypt('HELLO', '26'), throwsA(isA<CipherException>()));
      expect(() => m.decrypt('VMHHQ', 'abc'), throwsA(isA<CipherException>()));
    });
  });

  group('Vigenere cipher', () {
    final v = VigenereCipher();

    test('1. encrypts normal text', () {
      expect(v.encrypt('ATTACKATDAWN', 'LEMON'), 'LXFOPVEFRNHR');
    });

    test('2. decrypts and recovers the original message', () {
      expect(v.decrypt('LXFOPVEFRNHR', 'LEMON'), 'ATTACKATDAWN');
    });

    test('3. different keys give different results', () {
      expect(v.encrypt('HELLO', 'KEY'), 'RIJVS');
      expect(v.encrypt('HELLO', 'A'), 'HELLO');
      expect(v.encrypt('HELLO', 'Z'), 'GDKKN');
    });

    test('4. keeps case and symbols, key is case-insensitive', () {
      final enc = v.encrypt('Attack at Dawn!', 'lemon');
      expect(enc, 'Lxfopv ef Rnhr!');
      expect(v.decrypt(enc, 'LEMON'), 'Attack at Dawn!');
      expect(v.encrypt('HELLO WORLD', 'Key'), 'RIJVS UYVJN');
    });

    test('5. rejects empty text and empty key', () {
      expect(() => v.encrypt('', 'KEY'), throwsA(isA<CipherException>()));
      expect(() => v.encrypt('HELLO', ''), throwsA(isA<CipherException>()));
      expect(() => v.encrypt('HELLO', '   '), throwsA(isA<CipherException>()));
    });

    test('6. rejects invalid keys', () {
      expect(() => v.encrypt('HELLO', 'KEY1'), throwsA(isA<CipherException>()));
      expect(() => v.encrypt('HELLO', '123'), throwsA(isA<CipherException>()));
      expect(() => v.decrypt('RIJVS', 'K E'), throwsA(isA<CipherException>()));
    });
  });
}
