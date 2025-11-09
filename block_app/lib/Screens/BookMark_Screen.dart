import 'package:block_app/Provider/BookMark_provider.dart';
import 'package:block_app/Screens/BlogDetails_screen.dart';
import 'package:block_app/Widgets/Bottom_Nav_bar.dart';
import 'package:block_app/Widgets/Custom_Textfield.dart';
import 'package:block_app/Widgets/Custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/blog_card.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookmarkProvider = Provider.of<BookmarkProvider>(context);
    return Scaffold(
      backgroundColor: Colors.black,
      bottomNavigationBar: BottomNavBar(currentIndex: 1, ontap: (i) {
        if (i == 0) Navigator.pop(context);
      },),
      body: Padding(
        padding:  EdgeInsets.all(16),
        child: Column(
          children: [
             CustomAppbar(
                  tittle: "BooksMark", 
                  isShowBackButton: true
                  ),
                  SizedBox(
                    height: 20,
                  ),
                TextFormField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[800],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none
                    ),
                    hintText: "Search BooksMarks...!",
                    hintStyle: TextStyle(
                      color: Colors.white38,
                      fontSize: 18
                    ),
                    prefixIcon: Icon(Icons.search,size: 20,color: Colors.white38,)
                  ),
                ),
            SizedBox(height: 12),
            Expanded(
              child: bookmarkProvider.bookmarks.isEmpty
                  ?  Center(
                      child: Text("No bookmarks yet.",
                          style: TextStyle(color: Colors.grey)),
                    )
                  : ListView.builder(
                      itemCount: bookmarkProvider.bookmarks.length,
                      itemBuilder: (context, index) {
                        final blog = bookmarkProvider.bookmarks[index];
                        return BlogCard(
                          category: blog["category"]!,
                          tittle: blog["title"]!,
                          description: blog["description"]!,
                          image: blog["image"]!,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => BlogDetailsScreen(blog: blog)),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
