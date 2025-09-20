import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: DefaultTabController(
        length: 5,
        child: Scaffold(
          appBar: AppBar(
            flexibleSpace: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _isDarkMode
                      ? [Colors.grey[900]!, Colors.black]
                      : [Colors.green, Colors.lightGreen],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            title: const Text(
              "Enhanced TabBar App",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
            actions: [
              Switch(
                value: _isDarkMode,
                onChanged: (value) {
                  setState(() {
                    _isDarkMode = value;
                  });
                },
              ),
            ],
            bottom: TabBar(
              indicator: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(25),
              ),
              unselectedLabelColor: Colors.white70,
              labelColor: Colors.white,
              tabs: const [
                Tab(icon: Icon(Icons.music_note), text: "Music"),
                Tab(icon: Icon(Icons.music_video), text: "Video"),
                Tab(icon: Icon(Icons.camera_alt), text: "Camera"),
                Tab(icon: Icon(Icons.grade), text: "Grades"),
                Tab(icon: Icon(Icons.email), text: "Inbox"),
              ],
            ),
          ),
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                UserAccountsDrawerHeader(
                  accountName: const Text("Leonard Consistente"),
                  accountEmail: const Text("leonard@example.com"),
                  currentAccountPicture: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: ClipOval(
                      child: Image.asset(
                        "assets/images/leonard.jpg",
                        fit: BoxFit.cover,
                        width: 90,
                        height: 90,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.person,
                            size: 50,
                            color: Colors.grey,
                          );
                        },
                      ),
                    ),
                  ),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.green, Colors.lightGreen],
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text("Profile"),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.settings),
                  title: const Text("Settings"),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text("Logout"),
                  onTap: () {},
                ),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              MusicTab(),
              VideoTab(),
              CameraTab(),
              GradeTab(),
              InboxTab(),
            ],
          ),
        ),
      ),
    );
  }
}

/// MUSIC TAB
class MusicTab extends StatelessWidget {
  const MusicTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: ListTile(
            leading: const Icon(Icons.album, color: Colors.green, size: 40),
            title: const Text("Favorite Album"),
            subtitle: const Text("Top Hits 2025"),
            trailing: IconButton(
              icon: const Icon(Icons.play_arrow, color: Colors.green),
              onPressed: () {},
            ),
          ),
        ),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: ListTile(
            leading: const Icon(Icons.headphones, color: Colors.blue, size: 40),
            title: const Text("Relax Playlist"),
            subtitle: const Text("Lo-fi Beats"),
            trailing: IconButton(
              icon: const Icon(Icons.play_arrow, color: Colors.blue),
              onPressed: () {},
            ),
          ),
        ),
      ],
    );
  }
}

/// VIDEO TAB
class VideoTab extends StatelessWidget {
  const VideoTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      padding: const EdgeInsets.all(16),
      childAspectRatio: 16 / 9,
      children: List.generate(4, (index) {
        final thumb = 'assets/thumbnail${index + 1}.jpg';
        return Card(
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Playing preview ${index + 1} (fake)')),
              );
            },
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  thumb,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(color: Colors.grey[300]),
                ),
                Container(color: Colors.black.withOpacity(0.25)),
                const Center(
                  child: Icon(
                    Icons.play_circle_fill,
                    size: 60,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

/// CAMERA TAB
class CameraTab extends StatefulWidget {
  const CameraTab({super.key});

  @override
  State<CameraTab> createState() => _CameraTabState();
}

class _CameraTabState extends State<CameraTab> {
  bool _flash = false;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.camera_alt,
            size: 120,
            color: _flash ? Colors.yellow : Colors.blue,
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _flash = !_flash;
              });
            },
            icon: Icon(_flash ? Icons.flash_on : Icons.flash_off),
            label: Text(_flash ? "Flash ON" : "Flash OFF"),
          ),
        ],
      ),
    );
  }
}

/// GRADE TAB
class GradeTab extends StatelessWidget {
  const GradeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text(
          "Subject Grades",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        Text("Math"),
        LinearProgressIndicator(value: 0.95, color: Colors.green),
        SizedBox(height: 10),
        Text("Science"),
        LinearProgressIndicator(value: 0.92, color: Colors.blue),
        SizedBox(height: 10),
        Text("English"),
        LinearProgressIndicator(value: 0.90, color: Colors.orange),
      ],
    );
  }
}

/// INBOX TAB
class InboxTab extends StatelessWidget {
  const InboxTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        ListTile(
          leading: CircleAvatar(child: Icon(Icons.person)),
          title: Text("John Doe"),
          subtitle: Text("Meeting tomorrow at 10AM"),
          trailing: Text("9:30 AM"),
        ),
        Divider(),
        ListTile(
          leading: CircleAvatar(child: Icon(Icons.person)),
          title: Text("Jane Smith"),
          subtitle: Text("Great job on the report!"),
          trailing: Text("Yesterday"),
        ),
        Divider(),
        ListTile(
          leading: CircleAvatar(child: Icon(Icons.person)),
          title: Text("Boss"),
          subtitle: Text("Don't forget the project update"),
          trailing: Text("8:45 AM"),
        ),
      ],
    );
  }
}
