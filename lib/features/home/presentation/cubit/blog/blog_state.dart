
import '../../../domian/entities/blog.dart';

abstract class BlogState {}

class BlogLoaded extends BlogState {
  final List<Blog> blogs;
  BlogLoaded(this.blogs);
}

