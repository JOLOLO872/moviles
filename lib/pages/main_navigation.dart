import 'package:flutter/material.dart';
import 'package:alethia/pages/Inicio_page.dart';
import '../pages/search_page.dart';
import '../pages/pelicula_x_page.dart';
import '../pages/preferencias.dart';
import '../pages/login_page.dart';

class MainNavigation extends StatefulWidget {
  final ValueNotifier<bool> darkNotifier;
  final ValueNotifier<double> widthFactorNotifier;

  MainNavigation({
    super.key,
    required this.darkNotifier,
    required this.widthFactorNotifier,
  });

  @override
  _MainNavigationState createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  // Lista de páginas que se mostrarán
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      InicioPage(),
      SearchPage(),
      PeliculaXPage(),
      Preferencias(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: widget.darkNotifier,
      builder: (context, isDark, child) {
        return ValueListenableBuilder<double>(
          valueListenable: widget.widthFactorNotifier,
          builder: (context, widthFactor, child) {
            return Scaffold(
              backgroundColor: isDark ? Colors.black : Colors.white,
              body: Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * widthFactor,
                  child: IndexedStack(
                    index: _currentIndex,
                    children: _pages,
                  ),
                ),
              ),
              bottomNavigationBar: BottomNavigationBar(
                backgroundColor: Colors.black,
                selectedItemColor: Colors.redAccent,
                unselectedItemColor: Colors.white,
                currentIndex: _currentIndex,
                type: BottomNavigationBarType.fixed,
                onTap: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.search),
                    label: 'Search',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.movie),
                    label: 'Movies',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.settings),
                    label: 'Prefs',
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
