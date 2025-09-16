import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: "Welcome to Sales Bets",
          body: "The revolutionary no-loss betting platform where you can win big but never lose your credits!",
          image: _buildImage(context, 'assets/animations/welcome.json'),
          decoration: _getPageDecoration(),
        ),
        PageViewModel(
          title: "No-Loss Betting",
          body: "Place bets on business challenges and sports events. Win rewards, but your credits are always safe - you never lose what you stake!",
          image: _buildImage(context, 'assets/animations/betting.json'),
          decoration: _getPageDecoration(),
        ),
        PageViewModel(
          title: "Follow Teams & Athletes",
          body: "Track your favorite teams and athletes, watch their live streams, and bet on their performance in real-time.",
          image: _buildImage(context, 'assets/animations/teams.json'),
          decoration: _getPageDecoration(),
        ),
        PageViewModel(
          title: "Live Streaming & Chat",
          body: "Watch live streams of challenges and events, interact with other users, and place bets while the action unfolds.",
          image: _buildImage(context, 'assets/animations/live_stream.json'),
          decoration: _getPageDecoration(),
        ),
        PageViewModel(
          title: "Earn Rewards",
          body: "Win credits, unlock achievements, climb leaderboards, and enjoy the thrill of winning without the fear of losing!",
          image: _buildImage(context, 'assets/animations/rewards.json'),
          decoration: _getPageDecoration(),
        ),
      ],
      onDone: () => _onIntroEnd(context),
      onSkip: () => _onIntroEnd(context),
      showSkipButton: true,
      skip: const Text(
        'Skip',
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      next: const Icon(Icons.arrow_forward),
      done: const Text(
        'Get Started',
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      curve: Curves.fastLinearToSlowEaseIn,
      controlsMargin: const EdgeInsets.all(16),
      controlsPadding: const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 4.0),
      dotsDecorator: DotsDecorator(
        size: const Size(10.0, 10.0),
        color: Colors.grey.shade300,
        activeSize: const Size(22.0, 10.0),
        activeColor: Theme.of(context).primaryColor,
        activeShape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),
      globalBackgroundColor: Theme.of(context).scaffoldBackgroundColor,
    );
  }

  Widget _buildImage(BuildContext context, String assetName) {
    return Container(
      height: 300,
      width: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).primaryColor.withOpacity(0.1),
      ),
      child: Center(
        child: Icon(
          Icons.sports_esports,
          size: 120,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }

  PageDecoration _getPageDecoration() {
    return const PageDecoration(
      titleTextStyle: TextStyle(
        fontSize: 28.0,
        fontWeight: FontWeight.w700,
      ),
      bodyTextStyle: TextStyle(
        fontSize: 16.0,
        height: 1.5,
      ),
      bodyPadding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
      pageColor: Colors.transparent,
      imagePadding: EdgeInsets.zero,
    );
  }

  void _onIntroEnd(BuildContext context) {
    context.go('/auth/login');
  }
}
