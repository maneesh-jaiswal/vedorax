import 'package:flutter/material.dart';

// import 'booking_confirm_screen.dart';
import 'booking_confirm_screen.dart';

class DoctorProfileScreen extends StatefulWidget {
  const DoctorProfileScreen({super.key});

  @override
  State<DoctorProfileScreen> createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen> {
  String _selectedDate = 'Today 26';
  String _selectedTime = '10:30 AM';

  final List<Map<String, String>> _dates = [
    {'day': 'Today', 'date': '26'},
    {'day': 'Tomorrow', 'date': '27'},
    {'day': 'Wed', 'date': '28'},
    {'day': 'Thu', 'date': '29'},
  ];

  final List<String> _morningSlots = ['10:00 AM', '10:30 AM', '11:00 AM', '11:30 AM'];
  final List<String> _afternoonSlots = ['02:00 PM', '02:30 PM', '03:00 PM', '03:30 PM', '04:00 PM'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F7FA),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Doctor Profile',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Center(
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.blue.shade50, width: 2),
                        ),
                        child: CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.blue.shade50,
                          child: const Icon(Icons.person, size: 40, color: Colors.blue), // Placeholder
                        ),
                      ),
                      Positioned(
                        bottom: 4,
                        right: 4,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(color: Color(0xFF148F77), shape: BoxShape.circle),
                            child: const Icon(Icons.check, color: Colors.white, size: 10),
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Dr. Aisha Sharma', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1B3A5C))),
                  const SizedBox(height: 4),
                  const Text('Cardiologist • MBBS, MD', style: TextStyle(color: Colors.grey, fontSize: 14)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.indigo.shade50.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.star, color: Colors.amber, size: 16),
                            SizedBox(width: 4),
                            Text('4.8', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                            Text(' • ', style: TextStyle(color: Colors.grey, fontSize: 12)),
                            Text('1,254 reviews', style: TextStyle(color: Color(0xFF148F77), fontSize: 12, decoration: TextDecoration.underline)),
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Fee Cards
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF148F77).withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(color: const Color(0xFF148F77).withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
                              child: const Icon(Icons.add_box_outlined, color: Color(0xFF148F77), size: 16),
                            ),
                            const SizedBox(width: 8),
                            const Text('Clinic Visit', style: TextStyle(color: Color(0xFF148F77), fontSize: 12, fontWeight: FontWeight.w600)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text('Rs 500', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1B3A5C))),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF148F77).withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(color: const Color(0xFF148F77).withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
                              child: const Icon(Icons.videocam_outlined, color: Color(0xFF148F77), size: 16),
                            ),
                            const SizedBox(width: 8),
                            const Text('Video Consult', style: TextStyle(color: Color(0xFF148F77), fontSize: 12, fontWeight: FontWeight.w600)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text('Rs 300', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1B3A5C))),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // About Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('About', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1B3A5C))),
                  const SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: Colors.indigo.shade50.withOpacity(0.5), shape: BoxShape.circle),
                        child: const Icon(Icons.location_on_outlined, color: Color(0xFF1B3A5C), size: 20),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Vedorax Heart Center', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            SizedBox(height: 4),
                            Text('123 Wellness Avenue, Health City, Mumbai 400001', style: TextStyle(color: Colors.grey, fontSize: 12, height: 1.4)),
                            SizedBox(height: 8),
                            Text('GET DIRECTIONS', style: TextStyle(color: Color(0xFF148F77), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: Colors.indigo.shade50.withOpacity(0.5), shape: BoxShape.circle),
                        child: const Icon(Icons.access_time, color: Color(0xFF1B3A5C), size: 20),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Clinic Timings', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            SizedBox(height: 4),
                            Text('Mon - Sat: 10:00 AM - 06:00 PM', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: Colors.indigo.shade50.withOpacity(0.5), shape: BoxShape.circle),
                        child: const Icon(Icons.language, color: Color(0xFF1B3A5C), size: 20),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Languages Spoken', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                _buildLanguageChip('English'),
                                const SizedBox(width: 8),
                                _buildLanguageChip('Hindi'),
                                const SizedBox(width: 8),
                                _buildLanguageChip('Marathi'),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Book a Slot Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Book a Slot', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1B3A5C))),
                Text('VIEW ALL', style: TextStyle(color: Color(0xFF148F77), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
              ],
            ),
            const SizedBox(height: 16),

            // Dates
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _dates.map((d) {
                bool isSelected = _selectedDate == '${d['day']} ${d['date']}';
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedDate = '${d['day']} ${d['date']}'),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFF1B3A5C) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: isSelected ? const Color(0xFF1B3A5C) : Colors.grey.shade200),
                      ),
                      child: Column(
                        children: [
                          Text(d['day']!, style: TextStyle(color: isSelected ? Colors.white70 : Colors.grey, fontSize: 12)),
                          const SizedBox(height: 4),
                          Text(d['date']!, style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Morning Slots
            const Text('Morning Slots', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1B3A5C))),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _morningSlots.map((time) {
                bool isSelected = _selectedTime == time;
                return GestureDetector(
                  onTap: () => setState(() => _selectedTime = time),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF148F77).withOpacity(0.1) : Colors.indigo.shade50.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: isSelected ? const Color(0xFF148F77) : Colors.transparent),
                    ),
                    child: Text(time, style: TextStyle(color: isSelected ? const Color(0xFF148F77) : Colors.grey.shade700, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Afternoon Slots
            const Text('Afternoon Slots', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1B3A5C))),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _afternoonSlots.map((time) {
                bool isSelected = _selectedTime == time;
                return GestureDetector(
                  onTap: () => setState(() => _selectedTime = time),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF148F77).withOpacity(0.1) : Colors.indigo.shade50.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: isSelected ? const Color(0xFF148F77) : Colors.transparent),
                    ),
                    child: Text(time, style: TextStyle(color: isSelected ? const Color(0xFF148F77) : Colors.grey.shade700, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 32),

            // Patient Reviews Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Patient Reviews', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1B3A5C))),
                Text('SEE ALL', style: TextStyle(color: Color(0xFF148F77), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
              ],
            ),
            const SizedBox(height: 16),

            // Rating Summary
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Column(
                    children: [
                      const Text('4.8', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1B3A5C))),
                      const SizedBox(height: 4),
                      Row(
                        children: List.generate(5, (index) => const Icon(Icons.star, color: Colors.amber, size: 14)),
                      ),
                      const SizedBox(height: 4),
                      const Text('1,254 Total', style: TextStyle(color: Colors.grey, fontSize: 10)),
                    ],
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      children: [
                        _buildRatingBar(5, 0.8),
                        _buildRatingBar(4, 0.3),
                        _buildRatingBar(3, 0.1),
                        _buildRatingBar(2, 0.05),
                        _buildRatingBar(1, 0.02),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Review 1
            _buildReviewCard('R', const Color(0xFF1B3A5C), 'Rahul M.', '2 days ago', 'Dr. Sharma is incredibly patient and thorough. She took the time to explain my test results clearly and outlined a sensible lifestyle plan. Highly...'),
            const SizedBox(height: 12),

            // Review 2
            _buildReviewCard('S', const Color(0xFF148F77), 'Sneha K.', '1 week ago', 'Very professional clinic environment. The wait time was minimal and the consultation felt unhurried. Excellent diagnostic skills.'),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
        ),
        child: SafeArea(
          child: SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                // Navigate to Booking Confirm Screen
                Navigator.push(context, MaterialPageRoute(builder: (context) => const BookingConfirmScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF148F77),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Book Appointment', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageChip(String lang) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF148F77).withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(lang, style: const TextStyle(color: Color(0xFF148F77), fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildRatingBar(int star, double fillPercentage) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        children: [
          Text('$star', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 4,
              decoration: BoxDecoration(color: Colors.indigo.shade50, borderRadius: BorderRadius.circular(2)),
              child: Row(
                children: [
                  Expanded(
                    flex: (fillPercentage * 100).toInt(),
                    child: Container(decoration: BoxDecoration(color: const Color(0xFF148F77), borderRadius: BorderRadius.circular(2))),
                  ),
                  Expanded(
                    flex: ((1 - fillPercentage) * 100).toInt(),
                    child: const SizedBox(),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildReviewCard(String initial, Color color, String name, String time, String text) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: color,
                child: Text(initial, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(time, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                  ],
                ),
              ),
              Row(
                children: List.generate(5, (index) => const Icon(Icons.star, color: Colors.amber, size: 14)),
              )
            ],
          ),
          const SizedBox(height: 12),
          Text(text, style: const TextStyle(color: Colors.grey, fontSize: 12, height: 1.4)),
        ],
      ),
    );
  }
}
