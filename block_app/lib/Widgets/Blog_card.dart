import 'package:flutter/material.dart';

class BlogCard extends StatelessWidget {
  final String category;
  final String tittle;
  final String description;
  final String image;
  final VoidCallback onTap;

  const BlogCard({
  super.key,
  required this.category,
  required this.tittle,
  required this.description,
  required this.image,
  required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    /////------------- Inkwell use for tap animation(similar to Gesturdetector) -------------------------/////////////////////
    
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.zero,
        child: Row(
          children: [

////////////---------------------- Left side blog---(Text part) -----------------------////////////
          Expanded(
            child: Padding(
              padding: EdgeInsetsGeometry.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(category.toUpperCase(),
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 14,
                    fontFamily: "Inter",
                  ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(tittle,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                  ),
                ],
              ),
              ),
              ),

//////////// --------------------------- Right Side Image section ----------------------//////////////////////////
          ClipRRect(
            borderRadius: BorderRadiusGeometry.only(
              bottomRight: Radius.circular(12),
              topRight: Radius.circular(12),
              bottomLeft: Radius.circular(12),
              topLeft: Radius.circular(12)
            ),
            child: Image.asset(image,
            height: 120,
            width: 100,
            fit: BoxFit.cover,
            ),
          ),
          ],
        ),
      ),
    );
  }
}