import 'package:flutter/material.dart';

import 'home_page.dart';
import 'publish_page.dart';
import 'favorites_page.dart';
import 'profile_page.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {

  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    HomePage(),
    PublishPage(),
    FavoritesPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],

      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,

        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),

          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Buscar',
          ),

          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            label: 'Publicar',
          ),

          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            label: 'Favoritos',
          ),

          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}