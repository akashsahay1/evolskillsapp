import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Intro extends StatefulWidget {
  const Intro({super.key});

  @override
  State<Intro> createState() => _IntroState();
}

class _IntroState extends State<Intro> {
  late PageController _pageController;
  int _currentPage = 0;

  // Title texts for each slide
  final List<String> _icons = [
    'assets/images/intro1.png',
    'assets/images/intro2.png',
    'assets/images/intro3.png',
  ];

  // Title texts for each slide
  final List<String> _titles = [
    'Unlock Your True Potential',
    'Build Career-Ready Skills',
    'Find Your Dream Career',
  ];

  // Description texts for each slide
  final List<String> _descriptions = [
    'Discover your strengths, build skills, and find career opportunities designed for you',
    'Access expert-led programs, workshops, and training to transform yourself for the workplace.',
    'Get matched with job opportunities and connect with employers looking for talent like you.',
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Skip Button
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _skipOnboarding,
                  child: Text('Skip', style: TextStyle(color: Colors.white)),
                ),
              ),
            ),

            // Page View with Slides
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _titles.length,
                itemBuilder: (context, index) {
                  return _buildOnboardingSlide(index);
                },
              ),
            ),

            // Bottom Section with Indicators and Navigation
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                children: [
                  // Page Indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _titles.length,
                      (index) => _buildPageIndicator(index),
                    ),
                  ),

                  const SizedBox(height: 45),

                  // Navigation Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Previous Button
                      if (_currentPage > 0)
                        TextButton(
                          onPressed: _previousPage,
                          child: Text('Previous', style: TextStyle()),
                        )
                      else
                        const SizedBox(width: 80), // Placeholder for spacing
                      // Next/Get Started Button
                      ElevatedButton(
                        onPressed: _isLastPage ? _finishOnboarding : _nextPage,
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(120, 45),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15.0),
                          ),
                        ),
                        child: Text(
                          _isLastPage ? 'Get Started' : 'Next',
                          style: TextStyle(),
                        ),
                      ),
                    ],
                  ),

                  // ⭐ ADD THIS BLOCK
                  if (_isLastPage) ...[
                    const SizedBox(height: 20),

                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(context, '/signup');
                      },
                      child: RichText(
                        text: const TextSpan(
                          text: "Don't have an account? ",
                          style: TextStyle(color: Colors.grey),
                          children: [
                            TextSpan(
                              text: "Sign up",
                              style: TextStyle(
                                color: Colors.amberAccent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOnboardingSlide(int index) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 40.0),

          // Title
          Flexible(
            flex: 1,
            child: Image.asset(_icons[index], width: 256, fit: BoxFit.contain),
          ),

          const SizedBox(height: 30.0),

          // Title
          Flexible(
            flex: 1,
            child: Text(
              _titles[index],
              style: TextStyle(color: Colors.white),

              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 30.0),

          // Description
          Flexible(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Text(
                _descriptions[index],
                style: TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageIndicator(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 15.0),
      width: _currentPage == index ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: _currentPage == index ? Colors.amberAccent : Colors.grey,
        borderRadius: BorderRadius.circular(30.0),
      ),
    );
  }

  bool get _isLastPage => _currentPage == _titles.length - 1;

  void _nextPage() {
    if (_currentPage < _titles.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skipOnboarding() {
    _finishOnboarding();
  }

  void _finishOnboarding() async {
    // Mark onboarding as completed in shared preferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_completed', true);

    // Navigate to welcome screen
    // Note: Dependencies are already initialized in splash screen
    if (mounted) {
      // Navigator.of(context).pushReplacementNamed('/welcome');
      Navigator.pushReplacementNamed(context, '/welcome');
    }
  }
}
