import 'package:flutter/material.dart';

class   additionalInfoItem extends StatelessWidget {
  
final IconData icon;
  final  String label;
    final String value;
    const additionalInfoItem({super.key,
   required this.icon,
   required this.label,
   required this.value,

    });

  @override
  Widget build(BuildContext context) {
    

    return Column(
      
      children: [
        Icon(icon, size: 32,color:Colors.pink[50]),
       const  SizedBox(height: 16),
        Text(
          label,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20,
          color:Colors.white),
        ),
       const SizedBox(height: 16),
        Text(value, style: TextStyle(fontSize: 20,
        color: Colors.white)),
      ],
    );
  }
}
