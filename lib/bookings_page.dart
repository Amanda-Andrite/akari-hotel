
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

  //Default values for the booking form
  String bookingType = 'Restaurant Reservation';
  int guests = 2;
  DateTime selectedDate = DateTime.now().add(
    const Duration(days: 1),
  );

  //Controller for additional details
  final TextEditingController notesController = TextEditingController();

  //Prevents the form from being submitted more than once
  bool isSubmitting = false;

  //Opens the date picker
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

  //Saves the booking request to Firebase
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
          content: Text('Your booking request has been submitted!'),
        ),
      );

      notesController.clear();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Something went wrong. Please try again.'),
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
    //Checks the screen width to adjust the layout
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 900;
    final isTablet = screenWidth >= 600 && screenWidth < 900;

    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? 60 : (isTablet ? 40 : 24),
                  vertical: isDesktop ? 45 : 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //Page introduction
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

                    Text(
                      'Plan your stay.',
                      style: TextStyle(
                        color: warmBrown,
                        fontSize: isDesktop ? 38 : 30,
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

                    SizedBox(height: isDesktop ? 40 : 28),

                    //Booking form
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(isDesktop ? 35 : 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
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

                          SizedBox(height: isDesktop ? 30 : 24),

                          //Date and guest selection
                          if (isDesktop)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: _dateField(),
                                ),
                                const SizedBox(width: 25),
                                Expanded(
                                  child: _guestField(),
                                ),
                              ],
                            )
                          else
                            Column(
                              children: [
                                _dateField(),
                                const SizedBox(height: 24),
                                _guestField(),
                              ],
                            ),

                          SizedBox(height: isDesktop ? 30 : 24),

                          //Additional details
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
                            maxLines: 4,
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

                          SizedBox(height: isDesktop ? 30 : 28),

                          //Submit booking request
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: isSubmitting ? null : submitBooking,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: mossGreen,
                                foregroundColor: cream,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 18,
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
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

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

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  //Date selection field
  Widget _dateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                Expanded(
                  child: Text(
                    '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                    style: const TextStyle(
                      fontSize: 15,
                      color: warmBrown,
                    ),
                  ),
                ),
                const Icon(
                  Icons.edit_calendar_outlined,
                  color: mossGreen,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  //Guest selection field
  Widget _guestField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
          padding: const EdgeInsets.symmetric(horizontal: 16),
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
      ],
    );
  }
}
