
import 'package:material_ui/material_ui.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BookingsPage extends StatefulWidget {
  const BookingsPage({super.key});

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  static const Color warmBrown = Color(0xFF704936);
  static const Color mossGreen = Color(0xFF596B4D);
  static const Color beige = Color(0xFFE8DCC7);
  static const Color cream = Color(0xFFF5EFE4);

  String bookingType = 'Restaurant Reservation';
  int guests = 2;
  DateTime selectedDate = DateTime.now().add(
    const Duration(days: 1),
  );

  final TextEditingController notesController = TextEditingController();

  // Prevents the form from being submitted more than once.
  bool isSubmitting = false;

  void chooseDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(
        const Duration(days: 365),
      ),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: mossGreen,
              onPrimary: cream,
              surface: cream,
              onSurface: warmBrown,
            ),
          ),
          child: child!,
        );
      },
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  // Saves the booking request to Firebase.
  Future<void> submitBooking() async {
    setState(() {
      isSubmitting = true;
    });

    try {
      await FirebaseFirestore.instance.collection('bookings').add({
        'bookingType': bookingType,
        'date': Timestamp.fromDate(selectedDate),
        'guests': guests,
        'additionalDetails': notesController.text.trim(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Your booking request has been submitted!',
          ),
        ),
      );

      notesController.clear();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Something went wrong. Please try again.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSubmitting = false;
        });
      }
    }
  }

  @override
  void dispose() {
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'BOOKINGS',
                style: TextStyle(
                  color: mossGreen,
                  fontSize: 12,
                  letterSpacing: 3,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),
              const Text(
                'Plan your stay.',
                style: TextStyle(
                  color: warmBrown,
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),

              const Text(
                'Make arrangements and enjoy a stress-free experience at Akari Hotel.',
                style: TextStyle(
                  color: warmBrown,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),

              const Text(
                'WHAT WOULD YOU LIKE TO BOOK?',
                style: TextStyle(
                  color: warmBrown,
                  fontSize: 12,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: bookingType,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: beige,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Restaurant Reservation',
                    child: Text('Restaurant Reservation'),
                  ),
                  DropdownMenuItem(
                    value: 'Your Stay',
                    child: Text('Your Stay'),
                  ),
                  DropdownMenuItem(
                    value: 'Extra Night',
                    child: Text('Extra Night'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      bookingType = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 24),

              const Text(
                'SELECT A DATE',
                style: TextStyle(
                  color: warmBrown,
                  fontSize: 12,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              InkWell(
                onTap: chooseDate,
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: beige,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_month_outlined,
                        color: mossGreen,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                        style: const TextStyle(
                          fontSize: 15,
                          color: warmBrown,
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.edit_calendar_outlined,
                        color: mossGreen,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'NUMBER OF GUESTS',
                style: TextStyle(
                  color: warmBrown,
                  fontSize: 12,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: beige,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: DropdownButton<int>(
                  value: guests,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: [1, 2, 3, 4, 5, 6].map((number) {
                    return DropdownMenuItem(
                      value: number,
                      child: Text(
                        '$number guests',
                        style: const TextStyle(
                          color: warmBrown,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        guests = value;
                      });
                    }
                  },
                ),
              ),

              const SizedBox(height: 24),
              const Text(
                'ADDITIONAL DETAILS',
                style: TextStyle(
                  color: warmBrown,
                  fontSize: 12,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: notesController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Any special requests?',
                  hintStyle: const TextStyle(
                    color: warmBrown,
                  ),
                  filled: true,
                  fillColor: beige,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isSubmitting ? null : submitBooking,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mossGreen,
                    foregroundColor: cream,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    isSubmitting
                        ? 'Submitting...'
                        : 'Submit Booking Request',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),
              const Center(
                child: Text(
                  'Our team will be happy to assist with your request.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: warmBrown,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
