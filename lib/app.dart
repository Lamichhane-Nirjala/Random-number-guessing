import 'package:material_ui/material_ui.dart';
import 'package:random_number_game/pages/home_pages.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Number Generator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(title: 'Number Generator'),
    );
  }
}
