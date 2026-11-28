
import 'package:material_ui/material_ui.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  // Keeps track of the selected category and search text
  String selectedCategory = 'All';
  String searchText = '';

  // Colours used throughout the page
  static const Color mossGreen = Color(0xFF5D7243);
  static const Color warmBrown = Color(0xFF704936);
  static const Color beige = Color(0xFFE8DCC7);
  static const Color cream = Color(0xFFF5EFE4);

  // List of places that guests can explore
  final List<Map<String, String>> places = [
    {
      'name': 'Kakunodate Samurai District',
      'category': 'Attractions',
      'description': 'Take a stroll through our vibrant shopping district.',
      'image': 'assets/images/images (2).jpg',
    },
    {
      'name': 'Kuro',
      'category': 'Restaurants',
      'location': '12 minutes away',
      'description':
          'Enjoy delicious Japanese cuisine in a traditional setting.',
      'image': 'assets/images/images (1).jpg',
    },
    {
      'name': 'Arashiyama Bamboo Forest',
      'category': 'Nature',
      'location': '37 minutes away',
      'description': 'Experience the serene beauty of the bamboo groves.',
      'image':
          'assets/images/japan-things-to-do-and-see-arashiyama-bamboo-forest.jpg',
    },
    {
      'name': 'Mount Fuji',
      'category': 'Attractions',
      'location': '1 hour away',
      'description': 'See the iconic mountain from various viewpoints.',
      'image': 'assets/images/caption.jpg',
    },
    {
      'name': 'Sushi Dai',
      'category': 'Restaurants',
      'location': '32 minutes away',
      'description': 'Enjoy some of the best sushi in the city.',
      'image': 'assets/images/photo0jpg.jpg',
    },
    {
      'name': 'Boat Ride on the Sumida River',
      'category': 'Attractions',
      'location': '45 minutes away',
      'description':
          'Take a relaxing boat ride along the river and enjoy the scenery.',
      'image': 'assets/images/kawabune4.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Filters the places based on the selected category and search
    final filteredPlaces = places.where((place) {
      final matchesCategory = selectedCategory == 'All' || place['category'] == selectedCategory;
      final matchesSearch =
          place['name']!.toLowerCase().contains(searchText.toLowerCase()) ||
          place['description']!.toLowerCase().contains(
            searchText.toLowerCase(),
          );
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        //allows the page to scroll on smaller screens
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Intro
                const Text(
                  'Discover your surroundings.',
                  style: TextStyle(
                    color: warmBrown,
                    fontSize: 27,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Find interesting places and experiences during your stay.',
                  style: TextStyle(
                    fontSize: 14,
                    color: warmBrown,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),

                //Search bar for finding specific places
                TextField(
                  onChanged: (value) {
                    setState(() {
                      searchText = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search places...',
                    hintStyle: const TextStyle(color: warmBrown),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: mossGreen,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                //different place categories
                const Text(
                  'CATEGORIES',
                  style: TextStyle(
                    color: warmBrown,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 12),

                // Filter places by category
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    'All',
                    'Attractions',
                    'Restaurants',
                    'Shopping',
                    'Nature',
                  ].map((category) {
                    return ChoiceChip(
                      label: Text(category),
                      selected: selectedCategory == category,
                      selectedColor: mossGreen,
                      backgroundColor: beige,
                      checkmarkColor: cream,
                      labelStyle: TextStyle(
                        color: selectedCategory == category
                            ? cream
                            : warmBrown,
                      ),
                      onSelected: (selected) {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),

                //Displays the places that match the search or category
                const Text(
                  'PLACES TO DISCOVER',
                  style: TextStyle(
                    color: warmBrown,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 14),

                // Message shown when no matching places are found
                if (filteredPlaces.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(20),
                    child: Center(
                      child: Text(
                        'No places found. Try another search.',
                        style: TextStyle(color: warmBrown),
                      ),
                    ),
                  ),
                //creates a card for each matching place
                ...filteredPlaces.map((place) {
                  return _placeCard(place);
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Builds the card used to display each place
  Widget _placeCard(Map<String, String> place) {
    return Card(
      color: beige,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Displays the place image, with a fallback if it cannot load
          Image(
            image: place['image']!.startsWith('http')
                ? NetworkImage(place['image']!)
                : AssetImage(place['image']!) as ImageProvider,
            height: 160,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 160,
                color: cream,
                child: const Center(
                  child: Icon(
                    Icons.image,
                    size: 40,
                    color: mossGreen,
                  ),
                ),
              );
            },
          ),

          // Shows the place name, category and description
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place['category']!.toUpperCase(),
                  style: const TextStyle(
                    color: mossGreen,
                    fontSize: 10,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  place['name']!,
                  style: const TextStyle(
                    color: warmBrown,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  place['description']!,
                  style: const TextStyle(
                    color: warmBrown,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 20),

                // Displays how far away the place is
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: mossGreen,
                      size: 17,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      place['location'] ?? 'Location unavailable',
                      style: const TextStyle(
                        color: warmBrown,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
