import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Rutas de las pestañas, en el mismo orden que los destinos de la barra.
const _tabPaths = ['/home', '/students', '/profile'];

class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.currentPath,
    required this.child,
  });

  final String currentPath; // ruta actual: la entrega el router
  final Widget child; // pantalla de la pestaña activa

  int get _selectedIndex {
    final index = _tabPaths.indexOf(currentPath);
    return index == -1 ? 0 : index;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => context.go(_tabPaths[index]),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school),
            label: 'Estudiantes',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
