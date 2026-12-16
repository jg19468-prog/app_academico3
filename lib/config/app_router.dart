import 'package:go_router/go_router.dart';

import '../data/student_repository.dart';
import '../ui/chat/chat_screen.dart';
import '../ui/core/app_shell_widget.dart';
import '../ui/home/home_screen.dart';
import '../ui/profile/profile_screen.dart';
import '../ui/students/student_detail_screen.dart';
import '../ui/students/students_screen.dart';

GoRouter createAppRouter(StudentRepository studentRepository) {
  return GoRouter(
    initialLocation: '/home',
    routes: [
      // ===================================
      // DENTRO DEL SHELL: con barra inferior
      // ===================================
      ShellRoute(
        builder: (context, state, child) => AppShell(
          currentPath: state.uri.path,
          child: child,
        ),
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/students',
            builder: (context, state) =>
                StudentsScreen(repository: studentRepository),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),

      // ===================================
      // FUERA DEL SHELL: pantalla completa
      // ===================================
      GoRoute(
        path: '/students/:id',
        builder: (context, state) => StudentDetailScreen(
          repository: studentRepository,
          studentId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: '/chat',
        builder: (context, state) => const ChatScreen(),
      ),
    ],
  );
}
