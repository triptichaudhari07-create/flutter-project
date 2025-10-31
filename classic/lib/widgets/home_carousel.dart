import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class HomeCarousel extends StatelessWidget {
  const HomeCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> images = [
      "https://fastly.picsum.photos/id/866/200/300.jpg?hmac=rcadCENKh4rD6MAp6V_ma-AyWv641M4iiOpe1RyFHeI",
      "https://fastly.picsum.photos/id/440/200/200.jpg?hmac=KgupVeawJx9jCsstx3Ei3_HPctuUXH5wRAj9paxZ41U",
      "https://fastly.picsum.photos/id/443/200/200.jpg?hmac=ceI_qNYuyS_i8MicdRztsYDJLek0_-IDsEwLhAfaIEo",
    ];

    return CarouselSlider(
      items: images.map((imgPath) {
        return Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: 600,
              child: Image.network(
                imgPath,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Center(child: Text("Image Failed", style: TextStyle(color: Colors.white)));
                },
              ),
            ),

            // Black gradient bottom
            Container(
              height: 600,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black87,
                  ],
                ),
              ),
            ),

            // Text + Button
            Positioned(
              bottom: 70,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  const Text(
                    "Experience An\nUnmatched Lifestyle",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "One stop shop for all your\nhousehold needs",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 20),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white),
                      shape: StadiumBorder(),
                      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                    ),
                    onPressed: () {},
                    child: const Text("EXPLORE NOW", style: TextStyle(color: Colors.white)),
                  )
                ],
              ),
            ),
          ],
        );
      }).toList(),
      options: CarouselOptions(
        height: 600,
        autoPlay: true,
        viewportFraction: 1.0,
        autoPlayInterval: Duration(seconds: 4),
      ),
    );
  }
}
