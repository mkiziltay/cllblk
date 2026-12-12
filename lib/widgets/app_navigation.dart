import 'package:flutter/material.dart';

import '../screens/home_screen.dart';
import '../screens/rules_screen.dart';
import '../screens/history_screen.dart';
import '../screens/settings_screen.dart';

class AppNavigation extends StatefulWidget {
  const AppNavigation({super.key});

  @override
  State<AppNavigation> createState() => _AppNavigationState();
}

class _AppNavigationState extends State<AppNavigation> {
  int _selectedIndex = 0;
  bool _isTransitionLoading = false;

  bool _isLoading = false;

  final GlobalKey<HomeScreenState> _homeKey = GlobalKey<HomeScreenState>();

  final GlobalKey<RulesScreenState> _rulesKey = GlobalKey<RulesScreenState>();

  final Set<int> _initializedScreens = {0};

  final Map<int, Widget> _screens = {};

  @override
  void initState() {
    super.initState();

    _screens[0] = HomeScreen(key: _homeKey);
  }

  Widget _getScreen(int index) {
    if (_screens.containsKey(index)) {
      return _screens[index]!;
    }

    late final Widget screen;

    switch (index) {
      case 1:
        screen = RulesScreen(key: _rulesKey);
        break;
      case 2:
        screen = const HistoryScreen();
        break;
      case 3:
        screen = const SettingsScreen();
        break;
      default:
        screen = const SizedBox.shrink();
    }

    _screens[index] = screen;
    return screen;
  }

  Future<void> _onDestinationSelected(int index) async {
    if (index < 0 || index > 3) return;
    if (index == _selectedIndex) return;

    final needsLoading = index == 1 || index == 2;

    if (needsLoading) {
      setState(() {
        _isTransitionLoading = true;
      });

      // Loading göstergesinin ekrana çizilmesine fırsat ver.
      await Future.delayed(const Duration(milliseconds: 100));
    }

    if (!mounted) return;

    setState(() {
      _selectedIndex = index;
      _initializedScreens.add(index);
    });

    if (index == 0) {
      _homeKey.currentState?.refresh();
    } else if (index == 1) {
      _rulesKey.currentState?.refresh();
    }

    if (needsLoading) {
      await Future.delayed(const Duration(milliseconds: 350));

      if (!mounted) return;

      setState(() {
        _isTransitionLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(
            index: _selectedIndex,
            children: List.generate(
              4,
              (index) => _initializedScreens.contains(index)
                  ? _getScreen(index)
                  : const SizedBox.shrink(),
            ),
          ),

          if (_isTransitionLoading)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.12),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 12,
                        ),
                      ],
                    ),
                    child: const CircularProgressIndicator(),
                  ),
                ),
              ),
            ),
        ],
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _isLoading ? null : _onDestinationSelected,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Ana Sayfa',
          ),
          NavigationDestination(
            icon: Icon(Icons.shield_outlined),
            selectedIcon: Icon(Icons.shield),
            label: 'Kurallar',
          ),
          NavigationDestination(icon: Icon(Icons.history), label: 'Geçmiş'),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Ayarlar',
          ),
        ],
      ),
    );
  }
}
