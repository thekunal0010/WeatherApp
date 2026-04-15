import 'package:flutter/material.dart';

void main() {
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: WeatherHome());
  }
}

class WeatherHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Bangalore",
                style: TextStyle(fontSize: 30, color: Colors.white),
              ),
              Text(
                "25°C",
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                "Sunny",
                style: TextStyle(fontSize: 20, color: Colors.white70),
              ),
              SizedBox(height: 30),

              // Weather Card
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    weatherRow("Humidity", "60%"),
                    weatherRow("Wind", "10 km/h"),
                    weatherRow("Pressure", "1012 hPa"),
                  ],
                ),
              ),

              SizedBox(height: 30),

              Text(
                "Next 5 Days",
                style: TextStyle(fontSize: 22, color: Colors.white),
              ),

              SizedBox(height: 10),

              Expanded(
                child: ListView(
                  children: [
                    forecastItem("Mon", "24°C"),
                    forecastItem("Tue", "26°C"),
                    forecastItem("Wed", "25°C"),
                    forecastItem("Thu", "27°C"),
                    forecastItem("Fri", "23°C"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget weatherRow(String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontSize: 16)),
          Text(value, style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  Widget forecastItem(String day, String temp) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(Icons.wb_sunny, color: Colors.orange),
        title: Text(day),
        trailing: Text(temp),
      ),
    );
  }
}
