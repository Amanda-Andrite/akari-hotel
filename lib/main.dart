import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'firebase_options.dart';
import 'home_page.dart';
import 'explore_page.dart';
import 'shop_page.dart';
import 'bookings_page.dart';

//starts the app and connects it to Firebase
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //connects the app to the Firebase project
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //saves a test message to Firestore to check the connection
  //testing only, remove later
  await FirebaseFirestore.instance.collection('test').doc('connection').set({
    'message': 'Akari Hotel is connected to firebase',
    'createdAt': FieldValue.serverTimestamp(),
  });
  runApp(const HotelApp());
}

//main app settings and appearance
class HotelApp extends StatelessWidget {
  const HotelApp({super.key});
  // build is used to create what appears on the screen //
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Akari Hotel',
      debugShowCheckedModeBanner: false,
      //sets the colours and overall appearance of the app
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7EA938),
          brightness: Brightness.light,
          primary: const Color(0xFFA94738),
          secondary: const Color(0xFF596B4D),
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(
          0xFFF5EFE4,
        ), //sets the background colour of the app
        //appearance of the top bar
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF5EFE4),
          foregroundColor: Colors.black,
          elevation: 0,
        ),

        //colours used for bottom nav bar
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: Color(0xFF1F1F1F),
          indicatorColor: Color(0xFF5D7243), //if selected, change colour
          iconTheme: WidgetStatePropertyAll(
            IconThemeData(color: Color(0xFFF5EFE4)),
          ),
          labelTextStyle: WidgetStatePropertyAll(
            TextStyle(
              color: Color(0xFFF5EFE4),
              fontWeight: FontWeight.w500, //makes slightly bolder text
            ),
          ),
        ),

        //appearance of the cards used throughout the app
        cardTheme: CardThemeData(
          color: const Color(0xFFE8DCC7),
          elevation: 0, //no shadow
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), //rounded corners
          ),
        ),
        useMaterial3: true, //using material 3 design
      ),
      //open nav bar when the app starts
      home: const Navbar(),
    );
  }
}

//controls the bottom navigation bar and page switching
class Navbar extends StatefulWidget {
  const Navbar({super.key});
  @override
  State<Navbar> createState() => _NavbarState(); //state for nav bar to keep track of which page is selected
}

class _NavbarState extends State<Navbar> {
  //keeps track of which page is currently selected
  int currentPage = 0;
  //all the pages
  final List<Widget> pages = [
    const HomePage(),
    const ExplorePage(),
    const ConciergePage(),
    const BookingsPage(),
    const ShopPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //shows the selected page without resetting the other pages
      body: IndexedStack(
        index: currentPage, //currenly selected page
        children: pages, //all the pages
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentPage,
        //changes the selected page when a navigation option is pressed
        onDestinationSelected: (index) {
          setState(() {
            currentPage = index; //update
          });
        },

        //navigation options and their icons
        destinations: const [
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

//concierge chat page
class ConciergePage extends StatefulWidget {
  const ConciergePage({super.key});

  @override
  State<ConciergePage> createState() => _ConciergePageState();
}

class _ConciergePageState extends State<ConciergePage> {
  //controls the text entered into the message box
  final TextEditingController messageController = TextEditingController();
  //stores the messages shown in the chat
  final List<ChatMessage> messages = [
    const ChatMessage(
      'Welcome to Akari Hotel! I am your hotel assistant. Ask about check-in, Wi-Fi, breakfast, or hotel services.',
      false,
    ),
  ];

  //checks the guest's question and chooses a suitable reply

  String getReply(String question) {
    final text = question.toLowerCase().trim();
    // greetings
    if (text == 'hi' ||
        text == 'hello' ||
        text == 'hey' ||
        text == 'good morning' ||
        text == 'good afternoon' ||
        text == 'good evening') {
      return 'Hello! Welcome to Akari Hotel. How can I help you today? I can suggest places to visit, help with hotel bookings, or answer questions about our services.';
    }

    // exploring and recommendations
    if (text.contains('places to visit') ||
        text.contains('places to go') ||
        text.contains('things to do') ||
        text.contains('explore') ||
        text.contains('attractions')) {
      return 'Of course! I would love to help you discover the area. You can visit our Explore page for local attractions, interesting places, activities and recommendations. There is plenty to discover!';
    }

    // restaurant recommendations
    if (text.contains('restaurant') ||
        text.contains('restaurants') ||
        text.contains('dinner') ||
        text.contains('lunch') ||
        text.contains('place to eat')) {
      return 'Looking for somewhere nice to eat? Our Explore page can help you discover restaurants and places to eat nearby. For a restaurant reservation, please contact the restaurant directly to check availability and book a table.';
    }

    // hotel shop and products
    if (text.contains('towel') ||
        text.contains('bathrobe') ||
        text.contains('buy') ||
        text.contains('purchase') ||
        text.contains('toiletries') ||
        text.contains('hotel shop')) {
      return 'You can find hotel essentials and other items in our Hotel Shop. Just open the Shop page to browse what is available. If you need an extra towel or another item delivered to your room, please contact reception.';
    }

    // room bookings
    if (text.contains('book a room') ||
        text.contains('booking a room') ||
        text.contains('reserve a room') ||
        text.contains('room reservation')) {
      return 'We would be happy to help you arrange a stay at Akari! Visit our Bookings page to find out more about room bookings. For specific availability, rates or booking assistance, please contact our reception team.';
    }

    // extending a stay
    if (text.contains('extra night') ||
        text.contains('another night') ||
        text.contains('extend my stay') ||
        text.contains('stay longer')) {
      return 'We would love to have you stay a little longer! Please contact reception to check if an extra night is available and to arrange an extension to your booking. You can also visit the Bookings page for your booking information.';
    }

    // existing bookings
    if (text.contains('my booking') ||
        text.contains('my reservation') ||
        text.contains('booking details') ||
        text.contains('cancel my booking') ||
        text.contains('change my booking')) {
      return 'You can visit the Bookings page to view your booking information. If you need to change, cancel or discuss an existing reservation, please contact reception for assistance.';
    }

    // check-in and check-out
    if (text.contains('check-in') || text.contains('check in')) {
      return 'Our check-in time is 1:00 PM. If you need an early check-in, please contact reception to check availability.';
    }

    // check-out time
    if (text.contains('check-out') || text.contains('check out')) {
      return 'Our check-out time is 10:00 AM. If you would like a later check-out, please contact reception to see if this can be arranged.';
    }

    // hotel services
    if (text.contains('wifi') || text.contains('internet')) {
      return 'We are happy to help you get connected! Please ask reception for the current Wi-Fi network name and password.';
    }

    // general conversation
    if (text.contains('thank')) {
      return 'You are very welcome! We hope you have a wonderful stay at Akari Hotel. Is there anything else I can help you with?';
    }

    if (text.contains('bye') || text.contains('goodbye')) {
      return 'Goodbye! Thank you for choosing Akari Hotel. We hope you enjoy the rest of your stay. Have a lovely day!';
    }

    // default response for questions the assistant cannot answer
    return 'I would be happy to help! I can assist with hotel bookings, exploring local attractions, finding restaurants, browsing our Hotel Shop and general hotel services. For other questions or more specific requests, please email us at akari@example.ie and our team will be happy to assist.';
  }

  //sends the guest's message and adds the assistant's reply
  void sendMessage([String? suggestion]) {
    //uses a suggested question or the text entered by the guest
    final text = (suggestion ?? messageController.text).trim();

    //does nothing if the message box is empty
    if (text.isEmpty) return;
    setState(() {
      messages.add(ChatMessage(text, true));
      messages.add(ChatMessage(getReply(text), false));
    });
    //clears the message box after sending
    messageController.clear();
  }

  //removes the text controller when the page is closed
  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            //header image with a dark overlay and welcome text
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

              //adds a dark gradient so the text is easier to read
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

                //welcome heading at the bottom of the image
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

            //quick question buttons for common guest requests
            Padding(
              padding: const EdgeInsets.all(12),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ActionChip(
                    label: const Text('Check-in'),
                    onPressed: () => sendMessage('What time is check-in?'),
                  ),
                  ActionChip(
                    label: const Text('Wi-Fi'),
                    onPressed: () =>
                        sendMessage('What is the Wi-Fi information?'),
                  ),
                  ActionChip(
                    label: const Text('Breakfast'),
                    onPressed: () => sendMessage('When is breakfast?'),
                  ),
                  ActionChip(
                    label: const Text('Housekeeping'),
                    onPressed: () => sendMessage('I need housekeeping'),
                  ),
                ],
              ),
            ),

            //displays all messages in the chat
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: messages.length,

                //builds each message separately
                itemBuilder: (context, index) {
                  final message = messages[index];
                  return Align(
                    //guest messages appear on the right, assistant messages on the left
                    alignment: message.fromGuest
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Card(
                      //uses a different colour for guest messages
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

            //message box and send button at the bottom of the page
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Ask us anything...',
                      ),

                      //sends the message when the guest presses enter
                      onSubmitted: (_) => sendMessage(),
                    ),
                  ),

                  //send button
                  IconButton(
                    onPressed: sendMessage,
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

//stores each message and records whether it came from the guest
class ChatMessage {
  final String text;
  final bool fromGuest;
  const ChatMessage(this.text, this.fromGuest);
}
