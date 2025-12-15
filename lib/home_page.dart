    import 'package:flutter/material.dart';

    class HomePage extends StatelessWidget {
      const HomePage({super.key});

      @override
      Widget build(BuildContext context) {
        return Scaffold(
          backgroundColor: Colors.grey[100],
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20), 
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, 
                children: [
                
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Welcome,\nCharlie",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),  
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(Icons.notifications, size: 28),
                          SizedBox(width: 10),
                          Icon(Icons.extension_rounded, size: 28),
                        ],
                      ),
                    ],
                  ),  

                  const SizedBox(height: 25),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Search', 
                      prefixIcon: const Icon(Icons.search), 
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.blue),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.blue, width: 2),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                  const Text(
                    "Saved Places",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2, 
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      children: const [
                        PlaceCard(imagePath: 'assets/img1.png'),
                        PlaceCard(imagePath: 'assets/img2.png'),
                        PlaceCard(imagePath: 'assets/img3.png'),
                        PlaceCard(imagePath: 'assets/img4.png'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
    }
    class PlaceCard extends StatelessWidget {
      final String imagePath;
      const PlaceCard({super.key, required this.imagePath});

      @override
      Widget build(BuildContext context) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
          ),
        );
      }
    }
