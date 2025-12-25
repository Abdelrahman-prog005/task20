import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black87,
          centerTitle: true,
          title: const Text(
            'Column and Row',
            style: TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: SingleChildScrollView( // 👈 الإضافة الوحيدة
          child: Column(
            children: const [
              CategoryItem(
                title: 'Fashion',
                imagePath: 'assets/images/fashion.jpg',
              ),
              CategoryItem(
                title: 'Beauty',
                imagePath: 'assets/images/beauty.jpg',
              ),
              CategoryItem(
                title: 'Furniture',
                imagePath: 'assets/images/furniture.jpg',
              ),
              CategoryItem(
                title: 'Kitchen',
                imagePath: 'assets/images/kitchen.jpg',
              ),
              CategoryItem(
                title: 'Toys',
                imagePath: 'assets/images/toys.jpg',
              ),
            CategoryItem(
              title: 'games',
              imagePath: 'assets/images/games.jpg'
            )],
          ),
        ),
      ),
    );
  }
}
class CategoryItem extends StatelessWidget {
  final String title;
  final String imagePath;

  const CategoryItem({
    super.key,
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Image.asset(
                imagePath,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}


