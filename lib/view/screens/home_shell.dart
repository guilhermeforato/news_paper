import 'package:flutter/material.dart';
import '../../util/cores.dart';
import '../shadows/bottom_box_shadow.dart';
import 'explore_screen.dart';
import 'favorite_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  // Permite acessar funções dentro do State do FavoritesScreen para atualizar
  // a lista de favoritos quando o usuário navegar para a aba de favoritos
  final GlobalKey<FavoritesScreenState> _favoritesKey =
    GlobalKey<FavoritesScreenState>();

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    // Inicializa a lista de telas, passando a chave para o FavoritesScreen
    _screens = [const ExploreScreen(), FavoritesScreen(key: _favoritesKey)];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) {
          final slide = Tween<Offset>(
            begin: const Offset(0.05, 0),
            end: Offset.zero,
          ).animate(animation);
          return SlideTransition(
            position: slide,
            child: FadeTransition(
              opacity: animation,
              child: child,
            ),
          );
        },
        child: KeyedSubtree(
          key: ValueKey(_currentIndex),
          child: _screens[_currentIndex],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BottomBoxShadow(
              blurRadius: 20,
              offset: const Offset(0, -4)
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) async {
            setState(() {
              _currentIndex = index;
            });
            if (index == 1) {
              // Atualiza a lista de favoritos ao
              // navegar para a aba de favoritos
              await _favoritesKey.currentState?.refreshFavorites();
            }
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: Cores.primary,
          unselectedItemColor: Cores.textMuted,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.explore_outlined),
              activeIcon: Icon(Icons.explore),
              label: 'Explorar',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark_border_rounded),
              activeIcon: Icon(Icons.bookmark_rounded),
              label: 'Favoritos',
            ),
          ],
        ),
      ),
    );
  }
}
