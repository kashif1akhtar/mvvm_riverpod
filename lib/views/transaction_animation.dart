import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TransactionLoadingAnimation extends StatefulWidget {
  @override
  _TransactionLoadingAnimationState createState() => _TransactionLoadingAnimationState();
}

class _TransactionLoadingAnimationState extends State<TransactionLoadingAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_controller);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            // Outer circle
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.blue.withOpacity(0.3),
                  width: 2,
                ),
              ),
            ),
            // Animated circle
            Transform.rotate(
              angle: _animation.value * 2 * 3.14159,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.transparent,
                    width: 2,
                  ),
                  gradient: SweepGradient(
                    colors: [
                      Colors.blue,
                      Colors.blue.withOpacity(0.1),
                    ],
                    stops: const [0.0, 1.0],
                  ),
                ),
              ),
            ),
            // Inner icon
            const Icon(
              Icons.account_balance_wallet,
              size: 30,
              color: Colors.blue,
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}