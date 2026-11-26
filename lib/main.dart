import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/product_provider.dart';
import 'providers/wishlist_provider.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => AuthProvider()..load()),
      ChangeNotifierProvider(create: (_) => ProductProvider()..loadHome()),
      ChangeNotifierProvider(create: (_) => CartProvider()..load()),
      ChangeNotifierProvider(create: (_) => WishlistProvider()..load()),
    ],
    child: const CraftyBayApp(),
  ));
}

class CraftyBayApp extends StatelessWidget {
  const CraftyBayApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'CraftyBay',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const SplashScreen(),
      );
}
