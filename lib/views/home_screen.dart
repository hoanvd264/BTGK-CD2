import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/article_provider.dart';
import 'detail_screen.dart';
import 'favorite_screen.dart';
import 'package:vudinhhoan20223745/widgets/shimmer_loading.dart';
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  String query = "";

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<ArticleProvider>(context, listen: false)
            .fetchArticles());
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ArticleProvider>(context);

    // 🔥 FIX: nếu query rỗng → hiển thị full list
    final articles = query.isEmpty
        ? provider.articles
        : provider.articles
        .where((a) =>
        a.title.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: Color(0xFFF5F6FA),
      appBar: AppBar(
        title: Text("Tin tức"),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: currentIndex == 0
          ? RefreshIndicator(
        onRefresh: () => provider.fetchArticles(),
        child: Column(
          children: [
            // 🔍 SEARCH BOX
            Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 5)
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Tìm kiếm tin tức...",
                  border: InputBorder.none,
                  icon: Icon(Icons.search),
                ),
                onChanged: (value) {
                  setState(() {
                    query = value;
                  });
                },
              ),
            ),

            // 📄 LIST
            Expanded(
              child: provider.isLoading
                  ? ShimmerLoading()
                  : provider.error.isNotEmpty
                  ? Center(child: Text(provider.error))
                  : ListView.builder(
                itemCount: articles.length,
                itemBuilder: (context, index) {
                  final article = articles[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DetailScreen(article: article),
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                        BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 5,
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          // 🖼 IMAGE (FIX lỗi null ảnh)
                          ClipRRect(
                            borderRadius:
                            BorderRadius.horizontal(
                                left:
                                Radius.circular(12)),
                            child: Image.network(
                              article.imageUrl.isNotEmpty
                                  ? article.imageUrl
                                  : "https://picsum.photos/200",
                              width: 120,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          ),

                          // 📝 TEXT
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    article.title,
                                    maxLines: 2,
                                    overflow:
                                    TextOverflow.ellipsis,
                                    style: TextStyle(
                                        fontWeight:
                                        FontWeight.bold),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    article.date,
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      )
          : FavoriteScreen(),

      // 🔻 BOTTOM NAV
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.blue,
        onTap: (index) {
          setState(() => currentIndex = index);
        },
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Trang chủ"),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite), label: "Yêu thích"),
        ],
      ),
    );
  }
}