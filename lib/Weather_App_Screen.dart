import 'dart:convert';
import 'dart:ui';
import 'package:intl/intl.dart';
import 'package:weather_app/secrets.dart';

import 'hourly_forecast_item.dart';
import 'package:flutter/material.dart';
import 'Additional_info_item.dart';
import 'package:http/http.dart' as http;

class WeatherAppScreen extends StatefulWidget {
  const WeatherAppScreen({super.key});

  @override
  State<WeatherAppScreen> createState() => _WeatherAppScreenState();
}

class _WeatherAppScreenState extends State<WeatherAppScreen> {
  TextEditingController cityController = TextEditingController();
   Future<Map<String, dynamic>>? _weatherFuture;
  String cityName = "";
  @override
  void initState() {
    super.initState();
    
  }

  Future<Map<String, dynamic>> getCurrentWeather() async {
    try {
      final result = await http.get(
        Uri.parse(
          'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&APPID=$secretApi&units=metric',
        ),
      );
      final data = jsonDecode(result.body);
      if (data['cod'] != '200') {
        throw ('error ');
      }
      return data;
    } catch (e) {
      throw ('An error occured');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color.fromARGB(255, 51, 18, 59) ,
           appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Weather ForeCast App",
          style: TextStyle(fontWeight: FontWeight.bold,
          fontSize: 25,
          color:Colors.black),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _weatherFuture = getCurrentWeather();
              });
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),

      body:  
      Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                
                controller: cityController,
                decoration: InputDecoration(
                  hintText: 'Enter City Name',
                  filled: true,
                   fillColor:Colors.white , 
                  hintStyle: TextStyle(fontSize: 15, color: Colors.black,
                  fontWeight: FontWeight.bold),
                  suffixIcon: IconButton(
                    onPressed: () {
                      if (cityController.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please enter a city name"),
                          ),
                        );
                        return;
                      }
                      setState(() {
                        cityName = cityController.text.trim();
                        _weatherFuture = getCurrentWeather();
                      });
                    },
                    icon: Icon(Icons.search),
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                       borderSide: const BorderSide(
                      color: Colors.black,
                      width: 2,
            ),
          ),
                focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(
                color: Colors.black,
                width: 3,
              ),
            ),
          )
                ),
              
              const SizedBox(height:20),
            
                 _weatherFuture==null?
                  Center(
                    child: Text(
                      "Search a city to view weather",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ):
                 FutureBuilder<Map<String, dynamic>>(
                future: _weatherFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text(snapshot.error.toString()));
                  }
                  final data = snapshot.data!;
                  final keySyntax = data['list'][0];
                  final currentTemperature = keySyntax['main']['temp'];
                  final skyType = keySyntax['weather'][0]['main'];
                  final currentHumidity = keySyntax['main']['humidity'];
                  final currentPressure = keySyntax['main']['pressure'];
                  final windSpeed = keySyntax['wind']['speed'];
          
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // maincard
                        SizedBox(
                          width: double.infinity,
                          child: Card(
                            color: Colors.pink[50],
                            elevation: 20,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
          
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    children: [
                                      Text(
                                        '$currentTemperature °C',
                                        style: TextStyle(
                                          fontSize: 32,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 16),
                                      Icon(
                                        skyType == 'Clouds' || skyType == 'Rain'
                                            ? Icons.cloud
                                            : Icons.sunny,
                                        size: 65,
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        '$skyType',
                                        style: const TextStyle(fontSize: 24),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Align(
                            alignment: AlignmentGeometry.centerLeft,
                            child: const Text(
                              'Hourly Forecast',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 21,
                                color:Colors.white
                              ),
                            ),
                          ),
                        ),
          
                        SizedBox(
                          height: 150,
          
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 5,
                            itemBuilder: (context, index) {
                              final hourlyForecast = data['list'][index + 1];
                              final hourlySky =
                                  hourlyForecast['weather'][0]['main'];
                              final time = DateTime.parse(
                                hourlyForecast['dt_txt'].toString(),
                              );
                              return hourlyForeCastItem(
                                time: DateFormat.j().format(time),
                                temperature: (hourlyForecast['main']['temp']
                                    .toString()),
                                icon: hourlySky == 'Clouds' || hourlySky == 'Rain'
                                    ? Icons.cloud
                                    : Icons.sunny,
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 15),
                        Text(
                          'Additional Information',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 21,
                            color:Colors.white
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            additionalInfoItem(
                              icon: Icons.water_drop,
                              label: 'Humidity',
                              value: currentHumidity.toString(),
                            ),
                            additionalInfoItem(
                              icon: Icons.air,
                              label: 'Wind Speed',
                              value: windSpeed.toString(),
                            ),
                            additionalInfoItem(
                              icon: Icons.beach_access,
                              label: 'Pressure',
                              value: currentPressure.toString(),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}

        
          