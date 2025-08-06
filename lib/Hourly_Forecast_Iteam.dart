import 'package:flutter/material.dart';

class HourlyForecastIteam extends StatelessWidget {
  HourlyForecastIteam({super.key, required this.time, required this.temperature, required this.icon});

  final String time;
  final String temperature;
  final IconData icon;



  @override
  Widget build(BuildContext context) {
    return SizedBox(
                    child: Card(
                      elevation: 6,
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.0),
                          
                        ),
                      
                      
                      child: Column(
                        children: [
                          Text(time,
                          style: const  TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ), 
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(
                            height: 8),
                            Icon(
                              icon,
                              size: 32,
                            ),
                            const SizedBox(height: 8),
                            Text(temperature,
                          style: TextStyle(
                            // fontSize: 16,
                            // fontWeight: FontWeight.bold,
                          ), 
                          ),
                        ],
                        
                      ),
                    ) ,
                    ),
                  );  
  }
}