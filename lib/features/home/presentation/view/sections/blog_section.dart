import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/blog/blog_cubit.dart';
import '../../cubit/blog/blog_state.dart';
import '../../widgets/blog_card.dart';


class BlogSection extends StatelessWidget {
  const BlogSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BlogCubit, BlogState>(
      builder: (context, state) {
        if (state is BlogLoaded) {
          final blogs = state.blogs;
          return Center(
            child: Container(
              width: 1100,
              padding:
              const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // ---- Title ----
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RichText(
                        text: TextSpan(
                          text: "Capital Heart care ",
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                            color: Theme.of(context).brightness ==
                                Brightness.dark
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.w100,
                          ),
                          children: const [
                            TextSpan(
                              text: "updates",
                              style: TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.w800,
                                fontFamily: 'Roboto',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  // ---- Button ----
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[900],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 26, vertical: 14),
                        ),
                        child: const Text("VIEW ALL NEWS"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // ---- Subtitle ----
                  Text(
                    "Read our latest news from the company or general medical news. Feel free to ask questions in comments for any news you find interesting.",
                    style: TextStyle(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black,
                      fontSize: 16,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 50),
                  // ---- Blogs ----
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: blogs
                        .map((b) => Expanded(child: BlogCard(blog: b)))
                        .toList(),
                  ),
                ],
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
