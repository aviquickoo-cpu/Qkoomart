import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/account_screen.dart';
import 'screens/browse_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'state/store_state.dart';
import 'theme/quickoo_theme.dart';
import 'widgets/floating_nav_bar.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ChangeNotifierProvider(
      create: (_) => StoreState(prefs: prefs),
      child: const QuickooMartApp(),
    ),
  );
}

class QuickooMartApp extends StatelessWidget {
  const QuickooMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.select<StoreState, ThemeMode>((s) => s.themeMode);
    return MaterialApp(
      title: 'Quickoo Mart',
      debugShowCheckedModeBanner: false,
      theme: QuickooTheme.buildLight(),
      darkTheme: QuickooTheme.buildDark(),
      themeMode: themeMode,
      home: const _MainShell(),
    );
  }
}

class _MainShell extends StatelessWidget {
  const _MainShell();

  static const _pages = <Widget>[
    HomeScreen(),
    BrowseScreen(),
    CartScreen(),
    AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final store = context.watch<StoreState>();
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: store.currentTabIndex,
        children: _pages,
      ),
      bottomNavigationBar: FloatingNavBar(
        currentIndex: store.currentTabIndex,
        cartCount: store.cartCount,
        onSelect: store.setTab,
      ),
    );
  }
}
