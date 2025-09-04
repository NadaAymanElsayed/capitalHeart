abstract class AboutUsState {}

class AboutUsInitial extends AboutUsState {}
class AboutUsLoading extends AboutUsState {}
class AboutUsLoaded extends AboutUsState {}
class AboutUsError extends AboutUsState {
  final String message;
  AboutUsError(this.message);
}

