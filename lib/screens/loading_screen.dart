import 'package:clima/screens/location_screen.dart';
import 'package:flutter/material.dart';
import 'package:clima/services/location.dart';
import 'package:clima/services/networking.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

const apiKey = '7b26c92417fd3678d52eac12dc870222';

class LoadingScreen extends StatefulWidget {
  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  late double latitude;
  late double longitude;
  @override
  void initState() {
    super.initState();
    getData();
  }

  Future<void> getLocation() async {
    Location location = Location();
    await location.getCurrentLocation();
    latitude = location.latitude;
    longitude = location.longitude;
  }

  void getData() async {
    // Ensure we have the current device location before requesting weather
    await getLocation();

    // Build the URL using lat/lon parameters instead of a hardcoded city
    final uri = Uri.https(
      'api.openweathermap.org',
      '/data/2.5/weather',
      {
        'lat': latitude.toString(),
        'lon': longitude.toString(),
        'appid': apiKey,
        'units': 'metric',
      },
    );

    // Use the shared NetworkHelper to perform the request and decode JSON
    final networkHelper = NetworkHelper(uri.toString());
    final decodedData = await networkHelper.getData();

    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return LocationScreen(locationWeather: decodedData);
    }));
    var apiLongitude = decodedData['coord']['lon'];
    print('asdasd$apiLongitude');
    var weatherDesc = decodedData['weather'][0]['description'];
    print('asdasd$weatherDesc');
    var temperature = decodedData['main']['temp'];
    print('asdasd$temperature');
    var condition = decodedData['weather'][0]['id'];
    print('asdasd$condition');
    var cityName = decodedData['name'];
    print('$cityName');
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SpinKitCubeGrid(
        color: Colors.red,
        size: 100.0,
      ),
    );
  }
}
