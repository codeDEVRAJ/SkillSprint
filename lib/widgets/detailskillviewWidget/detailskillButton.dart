import 'package:flutter/material.dart';
class Detailskillbutton extends StatelessWidget {
  final String title ;
  final Color color;
  final Color textColor;
  Color borderColor;
  final VoidCallback onPressed;

   Detailskillbutton({super.key ,required this.textColor , required this.onPressed , required this.color , required this.title , this.borderColor = Colors.white});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 7.5 , left: 7.5 , top: 5),
      child: SizedBox(
          height: MediaQuery.of(context).size.height/17,
          width: MediaQuery.of(context).size.width,
          child: ElevatedButton(onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: color ,
                side: BorderSide(
                  color: borderColor
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                )
              ),
              child: Text(title , style: TextStyle(color: textColor , fontWeight: FontWeight.w500 , fontSize: 22), )),
        ),
    );
  }
}
