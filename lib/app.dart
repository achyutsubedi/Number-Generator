import 'package:material_ui/material_ui.dart';
import 'package:number_generator_app/pages/number_generator_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number Generator',
      debugShowCheckedModeBanner: false,
      home: NumberGeneratorPage(),
    );
  }
}
