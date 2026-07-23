import 'package:flutter/material.dart';

class SwipeCard extends StatefulWidget {
  final Widget child;

  final VoidCallback? onSwipeLeft;
  final VoidCallback? onSwipeRight;

  const SwipeCard({
    super.key,
    required this.child,
    this.onSwipeLeft,
    this.onSwipeRight,
  });

  @override
  State<SwipeCard> createState() => _SwipeCardState();
}

class _SwipeCardState extends State<SwipeCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<Offset> _animation;

  double angle = 0;
Offset position = Offset.zero;

bool isDragging = false;

/// NEW
double dragPercent = 0;

bool isLike = false;
bool isNope = false;


  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );

    _animation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset.zero,
    ).animate(_controller);

    _controller.addListener(() {
      setState(() {
        position = _animation.value;

        angle = position.dx / 350;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void animateBack() {
  _animation = Tween<Offset>(
    begin: position,
    end: Offset.zero,
  ).animate(
    CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    ),
  );

 _controller.forward(from: 0).then((_) {

  setState(() {

    position = Offset.zero;

    angle = 0;

    dragPercent = 0;

    isLike = false;

    isNope = false;

  });

});
}

void animateTo(Offset endPosition) {
  
  _animation = Tween<Offset>(
    begin: position,
    end: endPosition,
  ).animate(
    CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ),
  );

  _controller.forward(from: 0).then((_) {

  if (endPosition.dx > 500) {
    widget.onSwipeRight?.call();
  }

  if (endPosition.dx < -500) {
    widget.onSwipeLeft?.call();
  }

  _controller.reset();

  setState(() {

    position = Offset.zero;

    angle = 0;

    dragPercent = 0;

    isLike = false;

    isNope = false;

  });

});
}


@override
Widget build(BuildContext context) {
  return GestureDetector(
    onPanStart: (_) {
      isDragging = true;
    },

    onPanUpdate: (details) {

  setState(() {

    position += details.delta;

    angle = position.dx / 350;

    dragPercent = (position.dx.abs() / 180).clamp(0, 1);

    isLike = position.dx > 0;

    isNope = position.dx < 0;

  });

},

    onPanEnd: (_) {
  isDragging = false;

  final screenWidth = MediaQuery.of(context).size.width;

  if (position.dx > 120) {
    animateTo(
      Offset(screenWidth * 1.5, position.dy),
    );
  } else if (position.dx < -120) {
    animateTo(
      Offset(-screenWidth * 1.5, position.dy),
    );
  } else {
    animateBack();
  }
},

    child:  Transform.translate(
       offset: position,
      child: Transform.rotate(
        angle: angle,
        child: Stack(
          fit: StackFit.expand,
          children: [
        
        Transform.translate(
          offset: position,
          child: Transform.rotate(
            angle: angle,
            child: widget.child,
          ),
        ),
        
        if(isLike)
        
          Positioned(
            left: 30,
            top: 60,
            child: Opacity(
              opacity: dragPercent,
              child: Transform.rotate(
                angle: -.4,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.green,
                      width: 3,
                    ),
                  ),
                  child: const Text(
                    "LIKE",
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                      fontSize: 32,
                    ),
                  ),
                ),
              ),
            ),
          ),
        
        if(isNope)
        
          Positioned(
            right: 30,
            top: 60,
            child: Opacity(
              opacity: dragPercent,
              child: Transform.rotate(
                angle: .4,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.red,
                      width: 3,
                    ),
                  ),
                  child: const Text(
                    "NOPE",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 32,
                    ),
                  ),
                ),
              ),
            ),
          ),
          ],
        ),
      ),
    ),
  );
}}