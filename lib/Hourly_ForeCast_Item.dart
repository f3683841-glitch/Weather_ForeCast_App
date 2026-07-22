import 'package:flutter/material.dart';

class hourlyForeCastItem extends StatelessWidget {
  final String time;
  final String temperature;
  final IconData icon;
  const hourlyForeCastItem({
    super.key,
    required this.time,
    required this.temperature,
    required this.icon,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
       color: Colors.pink[50],
      elevation: 20,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        width: 120,

        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                time,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20
                
                ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 12),
              Icon(icon, size: 32),
              SizedBox(height: 12),
              Text(
                '$temperature °C',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
