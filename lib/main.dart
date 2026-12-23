import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'data/hymns_data.dart';
import 'screens/home_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/about_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      systemNavigationBarColor: Color(0xFF151718),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  await HymnLibrary.load();
  runApp(const RcfpauApp());
}

class RcfpauApp extends StatelessWidget {
  const RcfpauApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RCFPAAU',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      home: const RootTabs(),
    );
  }

  ThemeData _theme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF8B5E3C),
      brightness: brightness,
      surface: isDark ? const Color(0xFF151718) : const Color(0xFFFBF8F2),
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: isDark
          ? const Color(0xFF151718)
          : const Color(0xFFFBF8F2),
      appBarTheme: AppBarTheme(
        backgroundColor: isDark
            ? const Color(0xFF151718)
            : const Color(0xFFFBF8F2),
        foregroundColor: isDark ? Colors.white70 : const Color(0xFF3A2E20),
        elevation: 0,
        centerTitle: true,
      ),
    );
  }
}

class RootTabs extends StatefulWidget {
  const RootTabs({super.key});

  @override
  State<RootTabs> createState() => _RootTabsState();
}

class _RootTabsState extends State<RootTabs> {
  int _index = 0;

  static const _screens = [HomeScreen(), ExploreScreen(), AboutScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,

        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'About',
          ),
        ],
      ),
    );
  }
}
