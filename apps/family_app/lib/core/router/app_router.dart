import 'package:family_app/features/auth/ui/view_models/login_view_model.dart';
import 'package:family_app/features/auth/ui/views/login_screen.dart';
import 'package:family_app/features/auth/ui/views/sign_up_screen.dart';
import 'package:family_app/features/auth/ui/views/welcome_screen.dart';
import 'package:family_app/features/home/ui/views/home_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The one place that knows every screen's address and who may see it.
final routerProvider = Provider<GoRouter>((ref) {
  // THE BELL (written for you).
  // go_router cannot watch a Riverpod provider. It can only hear a "bell".
  // So: every time the sign-in state changes, ring the bell.
  // When the bell rings, go_router runs `redirect` again.
  final authChanged = ValueNotifier<int>(0);
  ref.listen(loginViewModelProvider, (previous, next) => authChanged.value++);

  final router = GoRouter(
    initialLocation: '/',
    refreshListenable: authChanged,

    // THE GUARD.
    // Runs before every screen change, and again when the bell rings.
    // Return an address to send the user there. Return null to let them pass.
    redirect: (context, state) {
      final signedIn = ref.read(loginViewModelProvider).value != null;
      final here = state.matchedLocation;
      final onAuthPage = here == '/welcome' || here == '/login' || here == '/sign-up';

      if(!signedIn && !onAuthPage) return '/welcome';
      if(signedIn && onAuthPage) return '/';

      return null;
    },

    // THE ADDRESS BOOK.
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(path: '/welcome', builder: (context, state) => const WelcomeScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/sign-up', builder: (context, state) => const SignUpScreen()),
    ],
  );

  // Clean up when the app closes (or a test ends).
  ref.onDispose(() {
    router.dispose();
    authChanged.dispose();
  });
  return router;
});
