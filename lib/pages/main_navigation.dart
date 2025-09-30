import 'package:flutter/material.dart';
import 'package:alethia/pages/Inicio_page.dart';
import 'package:alethia/pages/search_page.dart';
import 'package:alethia/pages/pelicula_x_page.dart';
import 'package:alethia/pages/preferencias.dart';

class MainNavigation extends StatefulWidget {
  final ValueNotifier<bool> darkNotifier;
  final ValueNotifier<double> widthFactorNotifier;

  const MainNavigation({
    super.key,
    required this.darkNotifier,
    required this.widthFactorNotifier,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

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
              body: IndexedStack(
                index: _currentIndex,
                children: _pages
                    .map((page) => Container(
                          width: MediaQuery.of(context).size.width * widthFactor,
                          child: page,
                        ))
                    .toList(),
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
                  BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                  BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
                  BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'Movies'),
                  BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Prefs'),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
