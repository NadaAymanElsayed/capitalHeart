import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domian/entities/blog.dart';
import 'blog_state.dart';


class BlogCubit extends Cubit<BlogState> {
  BlogCubit() : super(BlogInitial());

  void loadBlogs() async {
    emit(BlogLoading());

    await Future.delayed(const Duration(seconds: 1));
    final blogs = [
      Blog(
        image: "assets/blog1.png",
        title: "Examination for kids",
        date: "February 5, 2018",
        author: "by Chase Franklin",
        description:
        "Interactively procrastinate high-payoff content without backward-compatible data.",
        commentCount: 1,
      ),
      Blog(
        image: "assets/blog2.png",
        title: "Special offers for clients",
        date: "February 2, 2018",
        author: "by Chase Franklin",
        description:
        "Globally incubate standards compliant channels before scalable benefits.",
        commentCount: 0,
      ),
    ];

    emit(BlogLoaded(blogs));
  }
}

