import 'package:flutter/material.dart';

import '../../domian/entities/blog.dart';

class BlogCard extends StatelessWidget {
  final Blog blog;
  const BlogCard({super.key, required this.blog});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(blog.image, fit: BoxFit.cover, height: 180),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(blog.date, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 10),
                Text(blog.title,
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 10),
                Text(blog.description,
                    style: const TextStyle(color: Colors.grey, fontSize: 14)),
                const SizedBox(height: 20),
                Text("Comments: ${blog.commentCount}"),
              ],
            ),
          )
        ],
      ),
    );
  }
}
