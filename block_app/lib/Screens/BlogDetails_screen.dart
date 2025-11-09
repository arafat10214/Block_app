import 'package:block_app/Provider/BookMark_provider.dart';
import 'package:block_app/Widgets/Comment_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BlogDetailsScreen extends StatelessWidget {
  final Map<String, String> blog;

  const BlogDetailsScreen({super.key, required this.blog});

  @override
  Widget build(BuildContext context) {
    final bookmarkProvider = Provider.of<BookmarkProvider>(context);
    final isSaved = bookmarkProvider.isBookMarked(blog["title"]!);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
       leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
        child: Icon(Icons.arrow_back,color: Colors.white,size: 20,),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isSaved ? Icons.bookmark : Icons.bookmark_border,
              color: isSaved ? Colors.white : Colors.grey,
            ),
            onPressed: () => bookmarkProvider.toggleBookMarks(blog),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding:  EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Blog image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(blog["image"]!, fit: BoxFit.cover,width: double.maxFinite,height: 350,),
            ),
             SizedBox(height: 16),

            /// Blog title
            Text(blog["title"]!,
                style:  TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold)),
             SizedBox(height: 8),

             Row(
              children: [
                CircleAvatar(radius: 14, backgroundColor: Colors.grey),
                SizedBox(width: 8),
                Text("Olivia Harper",
                    style: TextStyle(color: Colors.white, fontSize: 14)),
                SizedBox(width: 4),
                Text("• Author", style: TextStyle(color: Colors.grey)),
              ],
            ),

            const SizedBox(height: 12),

            /// Description
            Text(
              "In a world increasingly aware of its environmental footprint, "
              "the concept of sustainable living has moved from a niche lifestyle "
              "to a mainstream necessity...",
              style:  TextStyle(color: Colors.grey, height: 1.5),
            ),

             SizedBox(height: 24),
             Text("Comments",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),

            /// Comment List
             Commentbar(
              userName: "Liam Walker",
              timeAgo: "2d",
              comment: "Great article! I'm particularly interested in the \n section on renewable energy. Do you have any \n recommendations for further reading on the \n topic?",
            ),
             Commentbar(
              userName: "Olivia Harper",
              timeAgo: "1d",
              comment: "Thanks for your feedback, Liam! I'd recommend \n checking out the latest reports from the \n International Renewable Energy Agency (IRENA) \n for comprehensive data and insights.",
            ),
          ],
        ),
      ),
    );
  }
}
