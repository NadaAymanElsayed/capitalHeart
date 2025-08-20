import 'package:flutter/material.dart';

class BlogSection extends StatelessWidget {
  const BlogSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Latest Blog",
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
            )),
        const SizedBox(height: 20),
        Wrap(
          spacing: 20,
          children: List.generate(
            3,
                (index) => Container(
              width: 300,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                  child: Text(
                    "Blog ${index + 1}",
                    style: const TextStyle(color: Colors.white),
                  )),
            ),
          ),
        )
      ],
    );
  }
}