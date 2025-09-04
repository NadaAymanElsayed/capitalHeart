import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../domian/entities/blog.dart';
import 'blog_state.dart';



class BlogCubit extends Cubit<BlogState> {
  BlogCubit()
      : super(BlogLoaded([
    Blog(
      image: AppAssets.blog1,
      title: "Examination for kids",
      date: "February 5, 2018",
      author: "by Chase Franklin",
      description:
      "Interactively procrastinate high-payoff content without backward-compatible data. Quickly cultivate optimal processes and tactical architectures.",
      commentCount: 1,
    ),
    Blog(
      image: AppAssets.blog2,
      title: "Special offers for clients",
      date: "February 2, 2018",
      author: "by Chase Franklin",
      description:
      "Globally incubate standards compliant channels before scalable benefits. Quickly disseminate superior deliverables whereas web-enabled applications.",
      commentCount: 0,
    ),
    Blog(
      image: AppAssets.blog3,
      title: "New services available",
      date: "January 30, 2018",
      author: "by Chase Franklin",
      description:
      "Credibly reintermediate backend ideas for cross-platform models. Continually reintermediate integrated processes through technically sound intellectual capital.",
      commentCount: 2,
    ),
  ]));
}

