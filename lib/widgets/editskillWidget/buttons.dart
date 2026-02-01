import 'package:flutter/material.dart';
class Buttons extends StatelessWidget {
  final String title;
  final Color color;
  final Color textColor;
  final VoidCallback onPressed;
  const Buttons({super.key ,required this.onPressed ,  required this.title , required this.color , required this.textColor});

  @override
  Widget build(BuildContext context) {
    return Flexible(
      flex: 1,
      child: SizedBox(
        height:  MediaQuery.of(context).size.height/17,
        width: MediaQuery.of(context).size.width/2,
        child: ElevatedButton(onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: color ,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)
              ),
              elevation: 2
            ),
            child: Text(
              title , style: TextStyle(
              color: textColor ,
              fontSize: 20
            ),
            )
        ),
      ),
    );
  }
}
