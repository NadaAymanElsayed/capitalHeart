import 'package:flutter/material.dart';

import '../../../../core/constant/colors/app_colors.dart';
import '../../domian/entities/blog.dart';

class BlogCard extends StatelessWidget {
  final Blog blog;

  const BlogCard({super.key, required this.blog});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).brightness == Brightness.dark
          ? Colors.white
          : Colors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                blog.image,
                fit: BoxFit.cover,
                height: 180,
                width: double.infinity,
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date + Author
                    Row(
                      children: [
                        const Icon(Icons.watch_later_outlined,
                            size: 14, color: Colors.orange),
                        const SizedBox(width: 5),
                        Text(
                          blog.date,
                          style: const TextStyle(
                              color: Colors.grey, fontSize: 12),
                        ),
                        const SizedBox(width: 10),
                        const Icon(Icons.person_4_outlined,
                            size: 14, color: Colors.orange),
                        const SizedBox(width: 5),
                        Text(
                          blog.author,
                          style: const TextStyle(
                              color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Title
                    Text(
                      blog.title,
                      style: TextStyle(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.darkGray
                            : AppColors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Description
                    Text(
                      blog.description,
                      style: const TextStyle(
                          color: Colors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 20),
                    // Tags + Comments
                    Row(
                      children: [
                        const Icon(Icons.local_offer,
                            color: Colors.orange, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          "ANNOUNCEMENTS, DISCOUNTS",
                          style: TextStyle(
                            color: Theme.of(context).brightness ==
                                Brightness.dark
                                ? AppColors.darkGray2
                                : AppColors.white,
                            fontSize: 12,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 1,
                          height: 12,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.chat_bubble_outline,
                            color: Colors.orange, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          blog.commentCount.toString(),
                          style: TextStyle(
                            color: Colors.grey[300],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Floating + Icon
          Positioned(
            top: 155,
            left: 16,
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: Colors.orange,
                shape: BoxShape.circle,
              ),
              child:
              const Icon(Icons.add, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
