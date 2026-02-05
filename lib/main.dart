import 'package:flutter/material.dart';
import 'package:security_screen_app/screen_security_service.dart';

final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScreenSecurityService.listenerScreenShotsEvents();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      scaffoldMessengerKey: rootScaffoldMessengerKey,
      navigatorKey: rootNavigatorKey, // 👈 IMPORTANTE

      title: 'Flutter Screen Security',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter Screen Security'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool isScreenSecure = false;
  String contextText = 'SecureMode is disabled.';
  IconData iconData = Icons.lock;
  void _toggleScreenSecurity() {
    setState(() {
      isScreenSecure = !isScreenSecure;
      if (isScreenSecure) {
        ScreenSecurityService.secureModeOn();
        contextText = 'SecureMode is enabled.';
        iconData = Icons.lock_open;
      } else {
        ScreenSecurityService.secureModeOff();
        contextText = 'SecureMode is disabled.';
        iconData = Icons.lock;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onSecondaryFixed,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.onSecondaryFixedVariant,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(
              contextText,
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _toggleScreenSecurity,
        child: Icon(iconData),
      ),
    );
  }
}
