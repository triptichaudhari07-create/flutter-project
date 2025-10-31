import 'package:flutter/material.dart';
import '../widgets/calendar_widget.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/home_carousel.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HomeCarousel(),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: CalendarWidget(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(),
    );
  }
}
