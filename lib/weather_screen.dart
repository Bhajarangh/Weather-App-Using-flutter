import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/Hourly_Forecast_Iteam.dart';
import 'package:weather_app/Secrets.dart';
import 'package:weather_app/additional_Info_Iteam.dart';
import 'package:http/http.dart' as http;


class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  late Future<Map<String, dynamic>>Weather;
  
Future<Map<String, dynamic>> getCurrentWeather() async{
  try {
  String cityName= "London";
  final res = await http.get(
    Uri.parse(
      'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&APPID=$openweatherAPIKey'
      ),
  );

   final data = jsonDecode(res.body);

   if (data['cod'] != '200') {
     throw 'Failed to load weather data';
   }
   return data;
   
  } catch (e) {
    throw e.toString();
  }
}

@override
  void initState() {
    super.initState();
    Weather = getCurrentWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Weather App', 
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            ),
      ),
      centerTitle: true,
      actions: [
        IconButton(onPressed: () {
          setState(() {
            Weather = getCurrentWeather();
            
          });
        },
        icon: const Icon(Icons.refresh),)
      ],
      ),
      body: FutureBuilder(
        future: Weather,
        builder: (context, snapshot) {
          print(snapshot);
          if(snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: const CircularProgressIndicator.adaptive(),
              );
          }

          final data = snapshot.data!;

          final currentWeatherData = data['list'][0];

          final currentTemperature = currentWeatherData['main']['temp'] ;
          final currentSky = currentWeatherData['weather'][0]['main'];
          final currentPressure = currentWeatherData['main']['pressure'];
          final currentwindSpeed = currentWeatherData['wind']['speed'];
          final currentHumidity = currentWeatherData['main']['humidity'];

          if(snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString(),
              style: TextStyle(
                fontSize: 16,
                color: Colors.red,
              ),
              ),
            );
          }

        return Padding(
          padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Main card
            SizedBox(
              width: double.infinity,
              child: Card( 
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.0),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: 10,
                      sigmaY: 10
                      ),
      
                child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text("$currentTemperature K",
                    style: const TextStyle(fontSize: 32,
                    fontWeight: FontWeight.bold
                  ),
                  ),
                  const SizedBox(height: 16),
                  Icon(
                    currentSky =="Clouds" || currentSky == "Rain"
                    ? Icons.cloud
                    : Icons.sunny,
                  size: 64,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    currentSky, 
                  style: const TextStyle(
                    fontSize: 20,
                    // fontWeight: FontWeight.bold,
                  ),
                  ), 
                  ],
                ),
                ),
              ),
                  ),
              ),
            ),
            SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: const Text("Hourly Forecast",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              ),
            ),
            const SizedBox(height: 8),
            // wheather forecast cards
            // SingleChildScrollView( 
            //   scrollDirection: Axis.horizontal,
            //   child: Row(
            //     children: [
            //       for(int i = 0; i < 38; i++)
            //       HourlyForecastIteam(
            //         time: data['list'][i + 1]['dt'].substring(),
            //         icon: data['list'][i + 1]['weather'][0]['main'] == 
            //                    'Clouds' ||
            //               data['list'][i + 1]['weather'][0]['main'] == 'Rain'
            //              ? Icons.cloud
            //              : Icons.sunny,
            //         temperature:
            //                data['list'][i + 1]['main']['temp'].toString(),
            //       ),
            //     ],
            //   ),
            // ),

            SizedBox(
              height: 120,
              child: ListView.builder(
                itemCount: 8,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index){
                  // ignore: non_constant_identifier_names
                  final HourlyForecast = data['list'][index + 1];
                  final hourlysky = data['list'][index + 1]['weather'][0]['main'];
                  final hourlyTemperature = HourlyForecast['main']['temp'].toString();
                  final time = DateTime.parse(HourlyForecast['dt_txt']);
              
              
                  return HourlyForecastIteam(
                   time: DateFormat('j').format(time),
                   temperature: hourlyTemperature,
                   icon: hourlysky == 'Clouds' || hourlysky == 'Rain'
                          ? Icons.cloud
                          : Icons.sunny,
                  );
              
                }
              ),
            ),
 
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: const Text("Additional Information",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                additionalInfoIteam(
                  icon: Icons.water_drop,
                  label: "Humidity",
                  value: "$currentHumidity %",
                ),
                additionalInfoIteam(
                  icon: Icons.air,
                  label:"Wind Speed",
                  value: "$currentwindSpeed m/s",
                 
                ),
                additionalInfoIteam(
                  icon: Icons.beach_access,
                  label:"Pressure",
                  value: "$currentPressure hPa",
                ),
        
              ],
            )
          ],
        ),
              );
        },
      ),
      );
  }
}

