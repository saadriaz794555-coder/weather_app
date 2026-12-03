
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weatherly',
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color navy = Color(0xFF101B3D);
  static const Color blue = Color(0xFF263F75);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF172B55),
              Color(0xFF101B3D),
              Color(0xFF080F25),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TOP BAR
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'WEATHERLY',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            letterSpacing: 3,
                            color: Colors.white70,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Good Morning',
                          style: GoogleFonts.poppins(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(20),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.notifications_none,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 35),

                // LOCATION
                const Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on,
                        color: Color(0xFF69C9FF),
                        size: 19,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Lahore, Pakistan',
                        style: TextStyle(
                          fontSize: 17,
                          color: Colors.white,
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white70,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // WEATHER ICON
                const Center(
                  child: Icon(
                    Icons.wb_sunny_rounded,
                    size: 115,
                    color: Color(0xFFFFC857),
                  ),
                ),

                const SizedBox(height: 12),

                // TEMPERATURE
                Center(
                  child: Text(
                    '28°',
                    style: GoogleFonts.poppins(
                      fontSize: 90,
                      fontWeight: FontWeight.w300,
                      height: 1.1,
                    ),
                  ),
                ),

                const Center(
                  child: Text(
                    'Sunny',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                const Center(
                  child: Text(
                    'Feels like 30°  •  H:32°  L:23°',
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 13,
                    ),
                  ),
                ),

                const SizedBox(height: 35),

                // HOURLY FORECAST
                const Text(
                  'Hourly Forecast',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 19,
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(15),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withAlpha(20),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      HourItem('Now', Icons.wb_sunny, '28°'),
                      HourItem('12 PM', Icons.wb_sunny, '30°'),
                      HourItem('1 PM', Icons.wb_sunny, '31°'),
                      HourItem('2 PM', Icons.cloud, '29°'),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // WEATHER DETAILS
                const Text(
                  'Today\'s Highlights',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 13,
                  mainAxisSpacing: 13,
                  childAspectRatio: 1.45,
                  children: const [
                    DetailCard(
                      icon: Icons.water_drop,
                      title: 'Humidity',
                      value: '65%',
                    ),
                    DetailCard(
                      icon: Icons.air,
                      title: 'Wind Speed',
                      value: '12 km/h',
                    ),
                    DetailCard(
                      icon: Icons.wb_twilight,
                      title: 'UV Index',
                      value: 'Moderate',
                    ),
                    DetailCard(
                      icon: Icons.visibility,
                      title: 'Visibility',
                      value: '10 km',
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                const Center(
                  child: Text(
                    'Weatherly • Your daily weather companion',
                    style: TextStyle(
                      color: Colors.white38,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HourItem extends StatelessWidget {
  final String time;
  final IconData icon;
  final String temperature;

  const HourItem(this.time, this.icon, this.temperature, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(time, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 13),
        Icon(icon, color: const Color(0xFFFFC857), size: 27),
        const SizedBox(height: 13),
        Text(
          temperature,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class DetailCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const DetailCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withAlpha(20),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: const Color(0xFF69C9FF),
            size: 25,
          ),
          const SizedBox(height: 9),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
