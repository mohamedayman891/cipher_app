class CipherException implements Exception {
  final String message;
  CipherException(this.message);

  @override
  String toString() => message;
}

abstract class Cipher {
  String get name;
  String get keyHint;
  String encrypt(String text, String key);
  String decrypt(String text, String key);
}

void _checkText(String text) {
  if (text.trim().isEmpty) {
    throw CipherException('Text is empty. Enter some text first.');
  }
}

/// Caesar cipher: key is a whole number from 1 to 25.
class CaesarCipher implements Cipher {
  @override
  String get name => 'Caesar cipher';

  @override
  String get keyHint => 'A number from 1 to 25';

  int _parseKey(String key) {
    final k = key.trim();
    if (k.isEmpty) {
      throw CipherException('Key is empty. Enter a number from 1 to 25.');
    }
    final n = int.tryParse(k);
    if (n == null) {
      throw CipherException('Key must be a whole number from 1 to 25.');
    }
    if (n < 1 || n > 25) {
      throw CipherException('Key must be between 1 and 25.');
    }
    return n;
  }

  String _shift(String text, int shift) {
    final sb = StringBuffer();
    for (final c in text.codeUnits) {
      if (c >= 65 && c <= 90) {
        sb.writeCharCode((c - 65 + shift) % 26 + 65);
      } else if (c >= 97 && c <= 122) {
        sb.writeCharCode((c - 97 + shift) % 26 + 97);
      } else {
        sb.writeCharCode(c);
      }
    }
    return sb.toString();
  }

  @override
  String encrypt(String text, String key) {
    _checkText(text);
    return _shift(text, _parseKey(key));
  }

  @override
  String decrypt(String text, String key) {
    _checkText(text);
    return _shift(text, -_parseKey(key));
  }
}

/// Multiplicative cipher: C = (P * key) mod 26, P = (C * key^-1) mod 26.
class MultiplicativeCipher implements Cipher {
  @override
  String get name => 'Multiplicative cipher';

  @override
  String get keyHint =>
      'Coprime with 26: 1, 3, 5, 7, 9, 11, 15, 17, 19, 21, 23, 25';

  static const List<int> validKeys = [
    1,
    3,
    5,
    7,
    9,
    11,
    15,
    17,
    19,
    21,
    23,
    25
  ];

  int _parseKey(String key) {
    final k = key.trim();
    if (k.isEmpty) {
      throw CipherException('Key is empty. Enter a number coprime with 26.');
    }
    final n = int.tryParse(k);
    if (n == null) {
      throw CipherException('Key must be a whole number.');
    }
    if (!validKeys.contains(n)) {
      throw CipherException(
          'Key must be coprime with 26 (1, 3, 5, 7, 9, 11, 15, 17, 19, 21, 23, 25).');
    }
    return n;
  }

  int _inverse(int k) {
    for (var i = 1; i < 26; i++) {
      if ((k * i) % 26 == 1) return i;
    }
    throw CipherException('Key has no inverse modulo 26.');
  }

  String _multiply(String text, int k) {
    final sb = StringBuffer();
    for (final c in text.codeUnits) {
      if (c >= 65 && c <= 90) {
        sb.writeCharCode((c - 65) * k % 26 + 65);
      } else if (c >= 97 && c <= 122) {
        sb.writeCharCode((c - 97) * k % 26 + 97);
      } else {
        sb.writeCharCode(c);
      }
    }
    return sb.toString();
  }

  @override
  String encrypt(String text, String key) {
    _checkText(text);
    return _multiply(text, _parseKey(key));
  }

  @override
  String decrypt(String text, String key) {
    _checkText(text);
    return _multiply(text, _inverse(_parseKey(key)));
  }
}

/// Vigenère cipher: key is a word made of English letters only.
class VigenereCipher implements Cipher {
  @override
  String get name => 'Vigenère cipher';

  @override
  String get keyHint => 'English letters only';

  static final RegExp _letters = RegExp(r'^[A-Za-z]+$');

  String _validKey(String key) {
    final k = key.trim();
    if (k.isEmpty) {
      throw CipherException('Key is empty. Enter a word made of letters.');
    }
    if (!_letters.hasMatch(k)) {
      throw CipherException('Key must contain English letters only (A-Z).');
    }
    return k.toUpperCase();
  }

  String _process(String text, String key, int direction) {
    final sb = StringBuffer();
    var i = 0;
    for (final c in text.codeUnits) {
      final shift = (key.codeUnitAt(i % key.length) - 65) * direction;
      if (c >= 65 && c <= 90) {
        sb.writeCharCode((c - 65 + shift) % 26 + 65);
        i++;
      } else if (c >= 97 && c <= 122) {
        sb.writeCharCode((c - 97 + shift) % 26 + 97);
        i++;
      } else {
        sb.writeCharCode(c);
      }
    }
    return sb.toString();
  }

  @override
  String encrypt(String text, String key) {
    _checkText(text);
    return _process(text, _validKey(key), 1);
  }

  @override
  String decrypt(String text, String key) {
    _checkText(text);
    return _process(text, _validKey(key), -1);
  }
}
