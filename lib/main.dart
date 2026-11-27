import 'package:cipher_app/screen/cipher_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    CipherApp(),
  );
}

class CipherApp extends StatelessWidget {
  const CipherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cipher tool',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const CipherScreen(),
    );
  }
}
