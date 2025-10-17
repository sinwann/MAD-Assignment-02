import 'package:flutter/material.dart';

void main() {
  runApp(TravelGuideApp());
}

class TravelGuideApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel Guide',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: TravelHomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Destination Model
class Destination {
  final String name;
  final String imagePath;
  final String slogan;

  Destination(this.name, this.imagePath, this.slogan);
}

class TravelHomeScreen extends StatefulWidget {
  @override
  _TravelHomeScreenState createState() => _TravelHomeScreenState();
}

class _TravelHomeScreenState extends State<TravelHomeScreen> {
  int _selectedIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  final List<Destination> destinations = [
    Destination('Paris', 'assets/images/paris.jpg', 'City of Lights and Love'),
    Destination('Tokyo', 'assets/images/tokyo.jpg', 'Tradition meets Future'),
    Destination('New York', 'assets/images/newyork.jpg', 'The City That Never Sleeps'),
    Destination('London', 'assets/images/london.jpg', 'The Heart of the UK'),
    Destination('Sydney', 'assets/images/Sydney.jpg', 'Home of the Opera House'),
    Destination('Rome', 'assets/images/Rome.jpg', 'The Eternal City'),
    Destination('Istanbul', 'assets/images/Istanbul.jpg', 'Bridge of Continents'),
    Destination('Dubai', 'assets/images/Dubai.jpg', 'Luxury in the Desert'),
    Destination('Bangkok', 'assets/images/Bangkok.jpg', 'Land of Smiles'),
    Destination('Cape Town', 'assets/images/CapeTown.jpg', 'Where Oceans Meet'),
  ];

  final List<Destination> aboutLandmarks = [
    Destination('Paris', 'assets/images/paris.jpg', 'City of Lights and Love'),
    Destination('Colosseum', 'assets/images/colosseum.jpg', 'Symbol of Ancient Rome'),
    Destination('Burj Khalifa', 'assets/images/Burj_khalifa.jpg', 'Tallest Building on Earth'),
  ];

  void _showDestinationPopup(String input) {
    Destination? result;
    for (var dest in destinations) {
      if (dest.name.toLowerCase() == input.toLowerCase()) {
        result = dest;
        break;
      }
    }

    showDialog(
      context: context,
      builder: (context) {
        if (result != null) {
          return AlertDialog(
            title: Text(result.name),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(result.imagePath, height: 150),
                SizedBox(height: 10),
                Text(result.slogan, style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Close'),
              ),
            ],
          );
        } else {
          return AlertDialog(
            title: Text('Not Found'),
            content: Text('Destination not found.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('OK'),
              ),
            ],
          );
        }
      },
    );
  }

  void _onDrawerTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pop(context);
  }

  // 🔥 Sexy Home Screen UI
  Widget _homeScreen() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade100, Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset('assets/images/Travelimage.jpg', height: 200, fit: BoxFit.cover),
            ),
            SizedBox(height: 16),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'Welcome to Travel Guide App',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 10),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: 'Explore the ',
                      style: TextStyle(fontSize: 22, color: Colors.black87),
                      children: [
                        TextSpan(
                          text: 'World ',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blueAccent,
                          ),
                        ),
                        TextSpan(text: 'with Us'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Search Destination',
                hintText: 'e.g. Paris, Tokyo',
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton.icon(
              icon: Icon(Icons.travel_explore),
              label: Text('Search'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: Colors.blueAccent,
              ),
              onPressed: () {
                _showDestinationPopup(_searchController.text.trim());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _listScreen() {
    return ListView.builder(
      itemCount: destinations.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(Icons.location_on),
          title: Text(destinations[index].name),
          subtitle: Text(destinations[index].slogan),
        );
      },
    );
  }

  Widget _aboutScreen() {
    return GridView.builder(
      padding: EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10,
      ),
      itemCount: aboutLandmarks.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            Expanded(
              child: Image.asset(
                aboutLandmarks[index].imagePath,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 4),
            Text(aboutLandmarks[index].name),
          ],
        );
      },
    );
  }

  List<Widget> get _screens => [
    _homeScreen(),
    _listScreen(),
    _aboutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Travel Guide'),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () => _onDrawerTap(0),
            ),
            ListTile(
              leading: Icon(Icons.list),
              title: Text('Destinations'),
              onTap: () => _onDrawerTap(1),
            ),
            ListTile(
              leading: Icon(Icons.info),
              title: Text('About'),
              onTap: () => _onDrawerTap(2),
            ),
          ],
        ),
      ),
      body: SafeArea(child: _screens[_selectedIndex]),
    );
  }
}