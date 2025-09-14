import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:food/providers/generative_provider.dart';
import 'package:food/providers/history_provider.dart';
import 'package:food/providers/img_selector_provider.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';
import 'model/enviroment_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: EnvironmentVariable.fileName);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GenerativeProvider()),
        ChangeNotifierProvider(create: (_)=>ImgSelectorProvider()),
        ChangeNotifierProvider(create: (_)=>HistoryProvider()),
      ],
      child: GetMaterialApp(
        title: 'AI Food Planner',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue.shade200),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
