class Service {
  final String image;
  final String subtitle;
  final String title;
  final String description;

  Service({
    required this.image,
    required this.subtitle,
    required this.title,
    required this.description,
  });
}

class InfoRowData {
  final String? leadingImagePath;
  final String subtitle;
  final String title;

  InfoRowData({
    this.leadingImagePath,
    required this.subtitle,
    required this.title,
  });
}
