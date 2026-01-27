import 'package:flutter/material.dart';
class Searchbar extends StatelessWidget {
  final TextEditingController searchController;
  final Color color;

   Searchbar({super.key , required this.searchController , required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: searchController,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.all(15),
          filled: true,
          fillColor: color,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10) ,
            borderSide: BorderSide(
              color: Colors.blue.shade800
            )
          ),
          hintText: "Search Skills" ,
          hintStyle: TextStyle(color: Colors.black38 , fontWeight: FontWeight.bold),
          prefixIcon: Icon(Icons.search , color: Colors.black38 , size: 20,) ,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12) ,
          )
        ),
      ),
    );
  }
}
