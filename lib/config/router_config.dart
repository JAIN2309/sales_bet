import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/signup_screen.dart';
import '../features/auth/screens/forgot_password_screen.dart';
import '../features/onboarding/screens/onboarding_screen.dart';
import '../features/home/screens/home_screen.dart';
import '../features/streaming/screens/live_stream_screen.dart';
import '../features/teams/screens/teams_screen.dart';
import '../features/teams/screens/team_detail_screen.dart';
import '../features/athletes/screens/athletes_screen.dart';
import '../features/athletes/screens/athlete_detail_screen.dart';
import '../features/challenges/screens/challenges_screen.dart';
import '../features/challenges/screens/challenge_detail_screen.dart';
import '../features/betting/screens/betting_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import '../features/profile/screens/settings_screen.dart';
import '../features/wallet/screens/wallet_screen.dart';
import '../shared/widgets/main_navigation.dart';

// Riverpod provider for the router
final routerProvider = Provider<GoRouter>((ref) {
  return RouterConfig.router;
});

class RouterConfig {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final user = FirebaseAuth.instance.currentUser;
      final isLoggedIn = user != null;
      final isOnAuthPage = state.uri.toString().startsWith('/auth');
      final isOnSplash = state.uri.toString() == '/splash';
      final isOnOnboarding = state.uri.toString() == '/onboarding';

      // If user is not logged in and not on auth pages, redirect to login
      if (!isLoggedIn && !isOnAuthPage && !isOnSplash && !isOnOnboarding) {
        return '/auth/login';
      }

      // If user is logged in and on auth pages, redirect to home
      if (isLoggedIn && (isOnAuthPage || isOnSplash)) {
        return '/home';
      }

      return null;
    },
    routes: [
      // Splash/Loading
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),

      // Onboarding
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // Authentication Routes
      GoRoute(
        path: '/auth/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/auth/signup',
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: '/auth/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // Main App Shell with Bottom Navigation
      ShellRoute(
        builder: (context, state, child) => MainNavigation(child: child),
        routes: [
          // Home
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),

          // Teams
          GoRoute(
            path: '/teams',
            builder: (context, state) => const TeamsScreen(),
            routes: [
              GoRoute(
                path: ':teamId',
                builder: (context, state) => TeamDetailScreen(
                  teamId: state.pathParameters['teamId']!,
                ),
              ),
            ],
          ),

          // Athletes
          GoRoute(
            path: '/athletes',
            builder: (context, state) => const AthletesScreen(),
            routes: [
              GoRoute(
                path: ':athleteId',
                builder: (context, state) => AthleteDetailScreen(
                  athleteId: state.pathParameters['athleteId']!,
                ),
              ),
            ],
          ),

          // Challenges
          GoRoute(
            path: '/challenges',
            builder: (context, state) => const ChallengesScreen(),
            routes: [
              GoRoute(
                path: ':challengeId',
                builder: (context, state) => ChallengeDetailScreen(
                  challengeId: state.pathParameters['challengeId']!,
                ),
              ),
            ],
          ),

          // Profile
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
            routes: [
              GoRoute(
                path: 'settings',
                builder: (context, state) =>  SettingsScreen(),
              ),
            ],
          ),
        ],
      ),

      // Full Screen Routes (outside main navigation)
      GoRoute(
        path: '/betting/:challengeId',
        builder: (context, state) => BettingScreen(
          challengeId: state.pathParameters['challengeId']!,
        ),
      ),
      GoRoute(
        path: '/live-stream/:streamId',
        builder: (context, state) => LiveStreamScreen(
          streamId: state.pathParameters['streamId']!, challengeId: '',
        ),
      ),
      GoRoute(
        path: '/wallet',
        builder: (context, state) => const WalletScreen(),
      ),
    ],
    errorBuilder: (context, state) => const ErrorScreen(),
  );
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuthState();
  }

  void _checkAuthState() async {
    await Future.delayed(const Duration(seconds: 2));
    
    final user = FirebaseAuth.instance.currentUser;
    if (mounted) {
      if (user != null) {
        context.go('/home');
      } else {
        context.go('/onboarding');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6C5CE7), Color(0xFF74B9FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.sports_esports,
                size: 80,
                color: Colors.white,
              ),
              SizedBox(height: 24),
              Text(
                'Sales Bets',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Win but never lose',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 48),
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Error'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            SizedBox(height: 16),
            Text(
              'Page not found',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'The page you are looking for does not exist.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
