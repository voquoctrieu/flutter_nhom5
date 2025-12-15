import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // 1. Import thư viện mở link
import 'article.dart'; // Import file model

class NewsDetailScreen extends StatelessWidget {
  final Article article;

  const NewsDetailScreen({super.key, required this.article});

  // 2. Hàm xử lý mở trình duyệt
  Future<void> _launchURL() async {
    // Kiểm tra xem link có hợp lệ không
    if (article.url.isEmpty) {
      debugPrint("Link bài viết bị rỗng");
      return;
    }

    final Uri url = Uri.parse(article.url);
    
    try {
      // Mở link bằng trình duyệt ngoài (Chrome/Safari)
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        throw Exception('Không thể mở link: $url');
      }
    } catch (e) {
      debugPrint("Lỗi mở link: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chi tiết tin tức"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh bài viết
            Image.network(
              article.urlToImage,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                   Image.network(
                    'https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg',
                    fit: BoxFit.cover,
                    height: 250,
                    width: double.infinity,
                  ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tiêu đề
                  Text(
                    article.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  // Ngày đăng
                  Text(
                    "Ngày đăng: ${article.publishedAt}",
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  
                  // Mô tả
                  Text(
                    article.description,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  
                  // Nội dung chi tiết
                  Text(
                    article.content,
                    style: const TextStyle(fontSize: 16),
                  ),
                  
                  const SizedBox(height: 30),

                  // 3. NÚT MỞ TRÌNH DUYỆT (Phần quan trọng nhất)
                  SizedBox(
                    width: double.infinity, // Nút dài full màn hình
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: _launchURL, // Gọi hàm mở link khi bấm
                      icon: const Icon(Icons.public), // Icon quả cầu
                      label: const Text(
                        "Đọc bài viết gốc trên Web",
                        style: TextStyle(fontSize: 18),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
} 