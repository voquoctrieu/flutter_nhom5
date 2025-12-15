class Article {
  final String title;       // Tiêu đề
  final String description; // Mô tả ngắn
  final String urlToImage;  // Link ảnh
  final String content;     // Nội dung chi tiết
  final String publishedAt; // Ngày đăng
  final String url;       

  Article({
    required this.title,
    required this.description,
    required this.urlToImage,
    required this.content,
    required this.publishedAt,
    required this.url,     
  });

  // Hàm chuyển dữ liệu JSON thành Article
  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'Không có tiêu đề',
      description: json['description'] ?? 'Không có mô tả',
      urlToImage: json['urlToImage'] ?? 'https://via.placeholder.com/150',
      content: json['content'] ?? '',
      publishedAt: json['publishedAt'] ?? '',
      url: json['url'] ?? '', // 
    );
  }
}