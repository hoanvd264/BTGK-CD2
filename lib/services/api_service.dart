import 'package:http/http.dart' as http;
import 'package:xml/xml.dart';
import '../models/article.dart';

class ApiService {
  Future<List<Article>> fetchArticles() async {
    final response = await http.get(
      Uri.parse("https://vnexpress.net/rss/tin-moi-nhat.rss"),
    );

    if (response.statusCode == 200) {
      final document = XmlDocument.parse(response.body);

      final items = document.findAllElements('item');

      return items.map((item) {
        final title = item.findElements('title').first.text;
        final description =
            item.findElements('description').first.text;
        final pubDate = item.findElements('pubDate').first.text;

        // 🖼 lấy ảnh từ description (VnExpress nhúng trong HTML)
        String imageUrl =
            "https://via.placeholder.com/150";

        final regex = RegExp(r'<img.*?src="(.*?)"');
        final match = regex.firstMatch(description);

        if (match != null) {
          imageUrl = match.group(1)!;
        }

        return Article(
          id: items.toList().indexOf(item),
          title: title,
          body: description.replaceAll(RegExp(r'<[^>]*>'), ""),
          imageUrl: imageUrl,
          date: pubDate,
        );
      }).toList();
    } else {
      throw Exception("Không tải được dữ liệu");
    }
  }
}