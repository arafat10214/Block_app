import 'package:block_app/Provider/Auth_provider.dart';
import 'package:block_app/Provider/BookMark_provider.dart';
import 'package:block_app/Screens/BlogDetails_screen.dart';
import 'package:block_app/Screens/BookMark_Screen.dart';
import 'package:block_app/Widgets/Blog_card.dart';
import 'package:block_app/Widgets/Bottom_Nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookMarkProvider = Provider.of<BookmarkProvider>(context);
    final auth = Provider.of<AuthProvider>(context);
    //////------------- List of Blog Data ----------------------------//////////////////////////////////
    final blogs = [
      {
        "category":"Technology",
        "title":"The Future of AI in Software \n Development",
        "description":"Explore how AI is transforming \n software development, from code \n generation to automated testing.",
        "image":"assets/images/Technology.png",
      },
      {
        "category":"Design",
        "title":"Mastering User Interface \n Design Principles",
        "description":"Learn essential UI design \n  principles to create intuitive and \n engaging user interfaces.",
        "image": "assets/images/Design.png"
      },
      {
        "category":"Productivity",
        "title":"Time Management \n Techniques for Professionals",
        "description":"Discover effective time \n management strategies to boost \n your productivity and achieve \n your goals.",
        "image": "assets/images/Productivity.png"
      },
      {
        "category":"Career",
        "title":"Building a Strong \n Professional Network",
        "description":"Tips for expanding your \n professional network and \n leveraging connections for career \n growth.",
        "image": "assets/images/carrer.png"
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.black,
        title: Text(
          "Blog",
          style: TextStyle(
            color: Colors.white,
            fontFamily: "Inter",
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.search, size: 26, color: Colors.white),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 0,
        ontap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) =>  BookmarksScreen()),
            );
          }
        },
      ),
      body: ListView.builder(
        padding:  EdgeInsets.all(20),
        itemCount: blogs.length,
        itemBuilder: (context, index) {
          final blog = blogs[index];
          final isSaved = bookMarkProvider.isBookMarked(blog["title"]!);
          return Stack(
          children: [
          BlogCard(
            category: blog["category"]!,
            tittle: blog["title"]!,
            description: blog["description"]!,
            image: blog["image"]!,
            onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlogDetailsScreen(blog: blog),
            ),
          );
        }, 
      ),
    ],
   );
  }
  )
  );
  }
  
  }
