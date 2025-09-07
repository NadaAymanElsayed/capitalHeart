import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../widgets/custom_button.dart';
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
          return Padding(
            padding: const EdgeInsets.only(left: 125, right: 121),
            child: Center(
              child: Container(
                width: 1100,
                padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // ---- Title ----
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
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
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Playfair',
                              fontSize: 60,
                            ),
                            children: const [
                              TextSpan(
                                text: "updates",
                                style: TextStyle(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.w800,
                                  fontFamily: 'Playfair',
                                  fontSize: 60,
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
                        CustomButton(
                          text: "VIEW ALL NEWS",
                          backgroundColor: Color(0xFF282828),
                          textColor: Colors.white,
                          fontSize: 14,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w700,
                          onPressed: () {},
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // ---- Subtitle ----
                    Row(
                      children: [
                        Text(
                          "Read our latest news from the company or general medical news. Feel free\n"
                              "to ask questions in comments for any news you find interesting.",
                          style: TextStyle(
                            color: Theme.of(context).brightness == Brightness.dark
                                ? Colors.white
                                : Colors.black,
                            fontSize: 16,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ],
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
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

