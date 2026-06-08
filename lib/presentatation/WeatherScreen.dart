import 'package:flutter/material.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(28.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children:  [
           
            SizedBox(height: 20),
            Text('Weather Screen', style: TextStyle(fontSize: 24)),
            ListView.builder(shrinkWrap: true, physics: NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) => ListTile(
                leading: Icon(Icons.wb_sunny),
                title: Text('City ${index + 1}'),
                subtitle: Text('Temperature: ${20 + index}°C'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
