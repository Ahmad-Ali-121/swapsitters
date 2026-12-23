import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const SwapsittersApp());
}

class SwapsittersApp extends StatelessWidget {
  const SwapsittersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Swapsitters',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const Scaffold(
        body: Center(child: Text('Swapsitters')),
      ),
    );
  }
}
