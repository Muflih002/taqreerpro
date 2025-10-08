import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  final Color? backgroundColor;
  final Color? textColor;
  final String? logoAsset;
  final Duration? typingDuration;
  final VoidCallback? onAnimationComplete;
  final String appName;

  const SplashScreen({
    super.key,
    this.backgroundColor,
    this.textColor,
    this.logoAsset,
    this.typingDuration,
    this.onAnimationComplete,
    this.appName = 'Taqreer Pro',
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _typingController;
  late AnimationController _cursorController;
  late AnimationController _progressController;
  
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoOpacityAnimation;
  late Animation<int> _typingAnimation;
  late Animation<double> _cursorOpacityAnimation;
  late Animation<double> _progressOpacityAnimation;

  String _displayedText = '';
  bool _showCursor = true;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
  }

  void _initializeAnimations() {
    final typingDuration = widget.typingDuration ?? const Duration(milliseconds: 800);
    
    // Logo animations
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    
    _logoScaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    ));
    
    _logoOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeIn,
    ));

    // Typing animation
    _typingController = AnimationController(
      duration: typingDuration,
      vsync: this,
    );
    
    _typingAnimation = IntTween(
      begin: 0,
      end: widget.appName.length,
    ).animate(CurvedAnimation(
      parent: _typingController,
      curve: Curves.easeInOut,
    ));

    // Cursor blinking animation
    _cursorController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    
    _cursorOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _cursorController,
      curve: Curves.easeInOut,
    ));

    // Progress indicator animation
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _progressOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeIn,
    ));

    // Listen to typing animation changes
    _typingAnimation.addListener(() {
      setState(() {
        _displayedText = widget.appName.substring(0, _typingAnimation.value);
      });
    });

    // Start cursor blinking
    _cursorController.repeat(reverse: true);
  }

  void _startAnimations() async {
    // Start logo animation first
    await _logoController.forward();
    
    // Start typing animation after logo appears
    await Future.delayed(const Duration(milliseconds: 200));
    await _typingController.forward();
    
    // Hide cursor after typing is complete
    await Future.delayed(const Duration(milliseconds: 100));
    setState(() {
      _showCursor = false;
    });
    
    // Call completion callback immediately after typing is done
    if (widget.onAnimationComplete != null) {
      await Future.delayed(const Duration(milliseconds: 100));
      widget.onAnimationComplete!();
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _typingController.dispose();
    _cursorController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: widget.backgroundColor ?? theme.scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated Logo
            if (widget.logoAsset != null)
              AnimatedBuilder(
                animation: _logoController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _logoScaleAnimation.value,
                    child: Opacity(
                      opacity: _logoOpacityAnimation.value,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: _logoOpacityAnimation.value > 0.7
                              ? [
                                  BoxShadow(
                                    color: (widget.textColor ?? theme.primaryColor)
                                        .withOpacity(0.3),
                                    blurRadius: 20,
                                    spreadRadius: 5,
                                  ),
                                ]
                              : [],
                        ),
                        child: Image.asset(
                          widget.logoAsset!,
                          width: 120,
                          height: 120,
                        ),
                      ),
                    ),
                  );
                },
              ),
            
            const SizedBox(height: 32),
            
            // Typewriter Text with Cursor
            SizedBox(
              height: 50, // Fixed height to prevent jumping
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Typed text
                  Text(
                    _displayedText,
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: widget.textColor ?? theme.primaryColor,
                      letterSpacing: 2,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.3),
                          offset: const Offset(2, 2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                  // Blinking cursor
                  if (_showCursor)
                    AnimatedBuilder(
                      animation: _cursorOpacityAnimation,
                      builder: (context, child) {
                        return Opacity(
                          opacity: _cursorOpacityAnimation.value,
                          child: Container(
                            width: 3,
                            height: 40,
                            margin: const EdgeInsets.only(left: 2),
                            decoration: BoxDecoration(
                              color: widget.textColor ?? theme.primaryColor,
                              borderRadius: BorderRadius.circular(1),
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Progress Indicator (hidden by default)
            Opacity(
              opacity: 0.0, // Hidden since splash completes after typing
              child: Container(
                padding: const EdgeInsets.all(8),
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    widget.textColor ?? theme.primaryColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}