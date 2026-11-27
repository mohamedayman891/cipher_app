# Cipher Tool (Flutter)

Encryption and decryption app built for the **Security of Information Systems** course project. Runs on Android, iOS and web from one Dart codebase.

## Features

- Three classical ciphers, selectable from a dropdown:
  - Caesar cipher
  - Multiplicative cipher
  - Vigenère cipher
- Encrypt and Decrypt for each algorithm
- The user types the key
- Key validation per algorithm, with a clear error message
- Handles empty or invalid input without crashing
- Clear button resets all fields
- Changing the algorithm also clears all fields and any error
- Responsive layout: content is centered with a max width of 520 px (good on phones and wide browser windows)

## Screenshots

<div align="center">
<table> <tr> <td align="center"><img src="screen_app.png" width="300"><br><sub>Calculator Screen</sub></td> </tr> </table>
</div>

| Caesar: encrypt then decrypt | Multiplicative: invalid key error |
|------------------------------|-----------------------------------|
| ![Caesar example](screenshots/caesar_ok.png) | ![Multiplicative error](screenshots/multiplicative_error.png) |

## UI fields

| Field | Purpose |
|-------|---------|
| Algorithm (dropdown) | Choose Caesar, Multiplicative or Vigenère |
| Plaintext | Text to encrypt |
| Key | Key for the selected algorithm (hint shown under the field) |
| Encrypt button | Encrypts Plaintext and writes the result to Ciphertext |
| Decrypt button | Decrypts the Ciphertext field and writes the result to Decrypted text |
| Ciphertext | Result of Encrypt. Editable, so ready-made ciphertext can be pasted and decrypted |
| Decrypted text | Read-only result of Decrypt. Compare it with Plaintext to confirm the round trip |
| Error box | Shows validation errors (red) |
| Clear button | Empties all fields and the error |

## Algorithms and key rules

All ciphers change English letters only (A-Z, a-z). Case is kept. Digits, spaces and symbols are copied unchanged.

| Algorithm | Encrypt | Decrypt | Valid key |
|-----------|---------|---------|-----------|
| Caesar | `C = (P + k) mod 26` | `P = (C - k) mod 26` | Whole number from 1 to 25 |
| Multiplicative | `C = (P * k) mod 26` | `P = (C * k^-1) mod 26` | One of 1, 3, 5, 7, 9, 11, 15, 17, 19, 21, 23, 25 |
| Vigenère | `C = (P + K[i]) mod 26` | `P = (C - K[i]) mod 26` | English letters only, not empty. Case-insensitive |

Notes:
- The multiplicative key must be coprime with 26. Otherwise the key has no modular inverse and decryption is impossible. Key 1 is accepted but changes nothing.
- In Vigenère, characters that are not letters do not use up a key letter.

Validation errors (all inputs):
- Empty or whitespace-only text
- Empty key
- Caesar: not a whole number, or outside 1 to 25
- Multiplicative: not a number, or not coprime with 26
- Vigenère: contains anything other than English letters

## Project structure

```
cipher_app/
├── lib/
│   ├── main.dart        UI only (widgets, state, controllers)
│   └── ciphers.dart     Logic only (CipherException, Cipher interface, 3 ciphers)
├── test/
│   └── ciphers_test.dart   18 unit tests (6 per algorithm)
├── screenshots/         images used in this README
├── pubspec.yaml
└── README.md
```

Logic and UI are separated on purpose: the tests run against `ciphers.dart` alone, with no UI needed.

### Code overview

- `CipherException`: thrown on bad text or key. The UI catches it and shows `message`.
- `abstract class Cipher`: `name`, `keyHint`, `encrypt(text, key)`, `decrypt(text, key)`.
- `CaesarCipher`, `MultiplicativeCipher`, `VigenereCipher` implement `Cipher`.
- To add a new algorithm: implement `Cipher` in `ciphers.dart`, add an instance to the `_ciphers` list in `main.dart`, and add tests.

## Test cases

Each algorithm has 6 tests covering: normal encryption, decryption back to the original, different keys, case and symbol handling, empty input, and invalid keys.

Examples:

| Algorithm | Plaintext | Key | Ciphertext |
|-----------|-----------|-----|------------|
| Caesar | HELLO | 3 | KHOOR |
| Caesar | HELLO | 7 | OLSSV |
| Multiplicative | HELLO | 3 | VMHHQ |
| Multiplicative | HELLO | 7 | XCZZU |
| Vigenère | ATTACKATDAWN | LEMON | LXFOPVEFRNHR |
| Vigenère | HELLO | KEY | RIJVS |

---

# 👨‍💻 Developer

<div align="center">

## Mohamed Ayman

**Flutter Developer**

Passionate about building modern, responsive, and scalable Flutter applications.

<p align="center">
<a href="https://github.com/mohamedayman891">
<img src="https://img.shields.io/badge/GitHub-mohamedayman891-181717?style=for-the-badge&logo=github"/>
</a>

<a href="https://www.linkedin.com/in/mohamed-ayman09">
<img src="https://img.shields.io/badge/LinkedIn-Mohamed%20Ayman-0A66C2?style=for-the-badge&logo=linkedin"/>
</a>
</p>

</div>

---