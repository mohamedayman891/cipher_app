import 'package:cipher_app/utils/ciphers.dart';
import 'package:cipher_app/utils/custom_text_field.dart';
import 'package:material_ui/material_ui.dart';

class CipherScreen extends StatefulWidget {
  const CipherScreen({super.key});

  @override
  State<CipherScreen> createState() => _CipherScreenState();
}

class _CipherScreenState extends State<CipherScreen> {
  final List<Cipher> _ciphers = [
    CaesarCipher(),
    MultiplicativeCipher(),
    VigenereCipher(),
  ];
  late Cipher _selected = _ciphers.first;

  final _plainCtrl = TextEditingController();
  final _keyCtrl = TextEditingController();
  final _cipherCtrl = TextEditingController();
  final _decryptedCtrl = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _plainCtrl.dispose();
    _keyCtrl.dispose();
    _cipherCtrl.dispose();
    _decryptedCtrl.dispose();
    super.dispose();
  }

  void _encrypt() {
    try {
      final result = _selected.encrypt(_plainCtrl.text, _keyCtrl.text);
      setState(() {
        _cipherCtrl.text = result;
        _decryptedCtrl.clear();
        _error = null;
      });
    } on CipherException catch (e) {
      setState(() => _error = e.message);
    }
  }

  void _decrypt() {
    try {
      final result = _selected.decrypt(_cipherCtrl.text, _keyCtrl.text);
      setState(() {
        _decryptedCtrl.text = result;
        _plainCtrl.clear();
        _error = null;
      });
    } on CipherException catch (e) {
      setState(() => _error = e.message);
    }
  }

  void _clear() {
    setState(() {
      _plainCtrl.clear();
      _keyCtrl.clear();
      _cipherCtrl.clear();
      _decryptedCtrl.clear();
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: scheme.primaryContainer,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.lock_outline),
            SizedBox(width: 8),
            Text('Cipher tool'),
          ],
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 26),
              children: [
                DropdownButtonFormField<Cipher>(
                  initialValue: _selected,
                  decoration: const InputDecoration(
                    labelText: 'Algorithm',
                    labelStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                        borderSide: BorderSide(width: 3, color: Colors.black)),
                  ),
                  items: [
                    for (final c in _ciphers)
                      DropdownMenuItem(value: c, child: Text(c.name)),
                  ],
                  onChanged: (c) => setState(() {
                    _selected = c!;
                    _error = null;
                    _clear();
                  }),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  labelText: 'Plaintext',
                  controller: _plainCtrl,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  labelText: 'Key',
                  controller: _keyCtrl,
                  helperText: _selected.keyHint,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 56,
                        child: FilledButton.icon(
                          onPressed: _encrypt,
                          icon: const Icon(Icons.lock),
                          label: const Text('Encrypt'),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: SizedBox(
                        height: 56,
                        child: FilledButton.tonalIcon(
                          onPressed: _decrypt,
                          icon: const Icon(Icons.lock_open),
                          label: const Text('Decrypt'),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  labelText: 'Ciphertext',
                  helperText: 'Filled by Encrypt.',
                  controller: _cipherCtrl,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  labelText: 'Decrypted text',
                  controller: _decryptedCtrl,
                  readOnly: true,
                ),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: scheme.errorContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _error!,
                      style: TextStyle(color: scheme.onErrorContainer),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                SizedBox(
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: _clear,
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Clear'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
