
import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'firebase_options.dart';
import 'home_page.dart';
import 'explore_page.dart';
import 'shop_page.dart';
import 'bookings_page.dart';

// Starts Firebase before opening the app.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Tests the Firestore connection.
  await FirebaseFirestore.instance.collection('test').doc('connection').set({
    'message': 'Akari Hotel is connected to Firebase!',
    'createdAt': FieldValue.serverTimestamp(),
  });

  runApp(const HotelAssistantApp());
}

class HotelAssistantApp extends StatelessWidget {
  const HotelAssistantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Akari Hotel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Colours used throughout the application.
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 126, 169, 56),
          brightness: Brightness.light,
          primary: const Color(0xFFA94738),
          secondary: const Color(0xFF596B4D),
          surface: const Color.fromARGB(255, 255, 255, 255),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5EFE4),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF5EFE4),
          foregroundColor: Color.fromARGB(255, 0, 0, 0),
          elevation: 0,
        ),

        // Theme for the bottom navigation bar.
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: Color.fromARGB(255, 31, 31, 31),
          indicatorColor: Color.fromARGB(255, 93, 114, 67),
          iconTheme: WidgetStatePropertyAll(
            IconThemeData(color: Color(0xFFF5EFE4)),
          ),
          labelTextStyle: WidgetStatePropertyAll(
            TextStyle(color: Color(0xFFF5EFE4), fontWeight: FontWeight.w500),
          ),
        ),

        // Theme for the cards used in the chat interface.
        cardTheme: CardThemeData(
          color: const Color(0xFFE8DCC7),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        useMaterial3: true,
      ),
      home: const HotelNavigation(),
    );
  }
}

class HotelNavigation extends StatefulWidget {
  const HotelNavigation({super.key});

  @override
  State<HotelNavigation> createState() => _HotelNavigationState();
}

// Navigation bar for switching between the different pages.
class _HotelNavigationState extends State<HotelNavigation> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    const HomePage(),
    const ExplorePage(),
    const HotelHomePage(),
    const BookingsPage(),
    const ShopPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          // Navigation options shown at the bottom of the screen.
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble),
            label: 'Concierge',
          ),
          NavigationDestination(
            icon: Icon(Icons.book_outlined),
            selectedIcon: Icon(Icons.book),
            label: 'Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Shop',
          ),
        ],
      ),
    );
  }
}

class HotelHomePage extends StatefulWidget {
  const HotelHomePage({super.key});

  @override
  State<HotelHomePage> createState() => _HotelHomePageState();
}

// Chat interface for the hotel concierge.
class _HotelHomePageState extends State<HotelHomePage> {
  final TextEditingController _controller = TextEditingController();

  final List<ChatMessage> _messages = [
    const ChatMessage(
      'Welcome to Akari Hotel! I am your hotel assistant. Ask about check-in, Wi-Fi, breakfast, or hotel services.',
      false,
    ),
  ];

  // Gives automated replies based on keywords in the question.
  String _reply(String question) {
    final q = question.toLowerCase();

    if (q.contains('check-in') || q.contains('check in')) {
      return 'Example check-in time: 3:00 PM. Please confirm with reception.';
    }

    if (q.contains('check-out') || q.contains('check out')) {
      return 'Example check-out time: 11:00 AM. Please confirm with reception.';
    }

    if (q.contains('wifi') || q.contains('wi-fi')) {
      return 'Ask reception for the current Wi-Fi network and password.';
    }

    if (q.contains('breakfast')) {
      return 'Breakfast hours vary by hotel. Please check with reception.';
    }

    if (q.contains('towel') ||
        q.contains('housekeeping') ||
        q.contains('room service')) {
      return 'I can help you prepare a service request. This demo does not send requests to hotel staff yet.';
    }

    // Default reply when the question is not recognised.
    return 'I can help with check-in, check-out, Wi-Fi, breakfast, and housekeeping. For other questions, please contact reception.';
  }

  // Sends the guest's message and adds the reply to the chat.
  void _send([String? suggested]) {
    final text = (suggested ?? _controller.text).trim();

    if (text.isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(text, true));
      _messages.add(ChatMessage(_reply(text), false));
    });

    // Clears the message box after sending.
    _controller.clear();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header with a background image and welcome text.
            Container(
              height: 170,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    'assets/images/most-unique-hotels-in-Japan-Houshi-Onsen-Chojukan-MAIN-IMAGE.jpg',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 30,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.15),
                      Colors.black.withValues(alpha: 0.7),
                    ],
                  ),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'How can we help\nyou today?',
                      style: TextStyle(
                        color: Color(0xFFF5EFE4),
                        fontSize: 36,
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Quick question buttons for common guest questions.
            Padding(
              padding: const EdgeInsets.all(12),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ActionChip(
                    label: const Text('Check-in'),
                    onPressed: () => _send('What time is check-in?'),
                  ),
                  ActionChip(
                    label: const Text('Wi-Fi'),
                    onPressed: () => _send('What is the Wi-Fi information?'),
                  ),
                  ActionChip(
                    label: const Text('Breakfast'),
                    onPressed: () => _send('When is breakfast?'),
                  ),
                  ActionChip(
                    label: const Text('Housekeeping'),
                    onPressed: () => _send('I need housekeeping'),
                  ),
                ],
              ),
            ),

            // Displays the messages sent by the guest and the assistant.
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];

                  return Align(
                    alignment: message.fromGuest
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Card(
                      color: message.fromGuest
                          ? Theme.of(context).colorScheme.primaryContainer
                          : null,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(message.text),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Text box and button for sending messages.
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Ask us anything...',
                      ),
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  IconButton(
                    onPressed: () => _send(),
                    icon: const Icon(Icons.send),
                    tooltip: 'Send',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Stores the message text and whether it came from the guest.
class ChatMessage {
  final String text;
  final bool fromGuest;
  const ChatMessage(this.text, this.fromGuest);
}
