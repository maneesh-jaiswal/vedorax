import 'package:flutter/material.dart';

import 'doctor_search_screen.dart';
import 'my_appointments_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(),
              const SizedBox(height: 24),
              _buildGreetingRow(),
              const SizedBox(height: 20),
              _buildSearchBar(),
              const SizedBox(height: 24),
              _buildAdBanner(),
              const SizedBox(height: 24),
              _buildQuickActions(),
              const SizedBox(height: 24),
              _buildAIBanner(),
              const SizedBox(height: 24),
              _buildReminderCard(),
              const SizedBox(height: 20),
              _buildTwoCardsRow(),
              const SizedBox(height: 20),
              _buildHealthVault(),
              const SizedBox(height: 20),
              _buildWalletStrip(),
              const SizedBox(height: 24),
              _buildRecentActivityHeader(),
              const SizedBox(height: 16),
              _buildRecentActivityList(),
              const SizedBox(height: 20),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Load More',
                    style: TextStyle(
                      color: Color(0xFF148F77),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const DoctorSearchScreen()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MyAppointmentsScreen()),
            );
          } else {
            setState(() {
              _selectedIndex = index;
            });
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF148F77),
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
        unselectedLabelStyle: const TextStyle(fontSize: 10),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: 'Map'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: 'Bookings'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: const [
            Icon(Icons.location_on, color: Color(0xFF1B3A5C), size: 20),
            SizedBox(width: 4),
            Text(
              'Ambikapur',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Icon(Icons.keyboard_arrow_down, size: 20),
          ],
        ),
        Row(
          children: [
            const Icon(Icons.favorite_border, size: 24),
            const SizedBox(width: 16),
            Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications_none, size: 24),
                Positioned(
                  right: -4,
                  top: -4,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      '3',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),
            const Icon(Icons.shopping_cart_outlined, size: 24),
          ],
        ),
      ],
    );
  }

  Widget _buildGreetingRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Namaste, Maneesh!',
              style: TextStyle(
                color: Color(0xFF1B3A5C),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Tuesday, 24 October 2023',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 40,
                  height: 40,
                  child: CircularProgressIndicator(
                    value: 0.78,
                    backgroundColor: Colors.grey.shade200,
                    color: const Color(0xFF148F77),
                    strokeWidth: 4,
                  ),
                ),
                const Text(
                  '78',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'GOOD',
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 50,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: const [
          Icon(Icons.search, color: Colors.grey),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Search doctors, medicines, labs...',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
          Icon(Icons.mic, color: Color(0xFF148F77)),
        ],
      ),
    );
  }

  Widget _buildAdBanner() {
    return Column(
      children: [
        Container(
          height: 150,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: const Color(0xFF1B3A5C), // Dark blue placeholder for image
          ),
          child: Stack(
            children: [
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'SPONSORED',
                    style: TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 20,
                top: 40,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Expert Care at Veda Clinic',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Book Now',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 12,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.5), shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.5), shape: BoxShape.circle),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'ADVERTISEMENT',
          style: TextStyle(color: Colors.grey, fontSize: 8, letterSpacing: 0.5),
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {'icon': Icons.medical_services, 'color': Colors.blue, 'label': 'Doctor'},
      {'icon': Icons.local_hospital, 'color': const Color(0xFF1B3A5C), 'label': 'Hospital'},
      {'icon': Icons.smart_toy, 'color': Colors.purple, 'label': 'AI Partner'},
      {'icon': Icons.science, 'color': Colors.orange, 'label': 'Lab Test'},
      {'icon': Icons.bloodtype, 'color': Colors.red, 'label': 'Blood Bank'},
      {'icon': Icons.airport_shuttle, 'color': Colors.redAccent, 'label': 'Ambulance'},
      {'icon': Icons.description, 'color': const Color(0xFF148F77), 'label': 'Reports'},
      {'icon': Icons.local_pharmacy, 'color': Colors.green, 'label': 'Pharmacy'},
      {'icon': Icons.sos, 'color': Colors.red, 'label': 'SOS'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'QUICK ACTIONS',
          style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 1.0,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: actions.length,
          itemBuilder: (context, index) {
            final action = actions[index];
            return GestureDetector(
              onTap: () {
                if (action['label'] == 'Doctor') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DoctorSearchScreen()),
                  );
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: (action['color'] as Color).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        action['icon'] as IconData,
                        color: action['color'] as Color,
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      action['label'] as String,
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildAIBanner() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFF148F77), Color(0xFF0D6352)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    '24/7 AI HEALTH PARTNER',
                    style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Chat with Dr. Priya AI',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Ask health questions in Hindi or English',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 16),
                Row(
                  children: const [
                    Text(
                      'Start Consultation',
                      style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.2),
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 40),
          )
        ],
      ),
    );
  }

  Widget _buildReminderCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 4,
              decoration: const BoxDecoration(
                color: Color(0xFF148F77),
                borderRadius: BorderRadius.horizontal(left: Radius.circular(12)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.medication, color: Color(0xFF148F77)),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text('REMINDERS', style: TextStyle(color: Colors.grey, fontSize: 8, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('Metformin', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  SizedBox(height: 2),
                  Text('8:00 PM • After Dinner', style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.green, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTwoCardsRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'UPCOMING APPOINTMENT',
                  style: TextStyle(color: Colors.grey, fontSize: 8, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.blue.shade50,
                      radius: 16,
                      child: const Icon(Icons.person, size: 20, color: Colors.blue),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Dr. Varun Sh...', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12), overflow: TextOverflow.ellipsis),
                          Text('Cardiologist', style: TextStyle(color: Colors.grey, fontSize: 10)),
                        ],
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.teal.shade50,
                        border: Border.all(color: const Color(0xFF148F77).withOpacity(0.3)),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text('Today', style: TextStyle(color: Color(0xFF148F77), fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        border: Border.all(color: Colors.blue.withOpacity(0.3)),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text('10:45 AM', style: TextStyle(color: Colors.blue, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 36,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF148F77),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text('Join Call', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'FAMILY HEALTH',
                      style: TextStyle(color: Colors.grey, fontSize: 8, fontWeight: FontWeight.bold),
                    ),
                    Icon(Icons.people, size: 16, color: Color(0xFF148F77)),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 32,
                  child: Stack(
                    children: [
                      Positioned(left: 0, child: CircleAvatar(backgroundColor: Colors.blue.shade100, radius: 16, child: const Icon(Icons.person, size: 16, color: Colors.blue))),
                      Positioned(left: 20, child: CircleAvatar(backgroundColor: Colors.pink.shade100, radius: 16, child: const Icon(Icons.person, size: 16, color: Colors.pink))),
                      Positioned(left: 40, child: CircleAvatar(backgroundColor: Colors.orange.shade100, radius: 16, child: const Icon(Icons.person, size: 16, color: Colors.orange))),
                      Positioned(left: 60, child: CircleAvatar(backgroundColor: const Color(0xFF148F77), radius: 16, child: const Text('+3', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)))),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text('5 Members Linked', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 36,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      side: const BorderSide(color: Color(0xFF148F77)),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text('Manage Family', style: TextStyle(color: Color(0xFF148F77), fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHealthVault() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Health Vault', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1B3A5C))),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.teal.shade50, shape: BoxShape.circle),
                child: const Icon(Icons.lock_outline, color: Color(0xFF148F77), size: 16),
              )
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildVaultStat('12', 'REPORTS'),
              Container(width: 1, height: 30, color: Colors.grey.shade200),
              _buildVaultStat('08', 'SCRIPTS'),
              Container(width: 1, height: 30, color: Colors.grey.shade200),
              _buildVaultStat('02', 'VAX'),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1B3A5C),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Open Vault', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildVaultStat(String number, String label) {
    return Column(
      children: [
        Text(number, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 8, letterSpacing: 1)),
      ],
    );
  }

  Widget _buildWalletStrip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.teal.shade50, borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.account_balance_wallet, color: Color(0xFF148F77), size: 20),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Text('Health Wallet', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1B3A5C))),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              Text('₹1,250', style: TextStyle(color: Color(0xFF148F77), fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text('View History →', style: TextStyle(color: Color(0xFF148F77), fontSize: 10)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildRecentActivityHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          'Recent Activity',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1B3A5C)),
        ),
        Text(
          'See All',
          style: TextStyle(color: Color(0xFF148F77), fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildRecentActivityList() {
    final activities = [
      {
        'dotColor': Colors.blue,
        'title': 'Appointment Booked',
        'subtitle': 'Dr. Varun Sharma, Cardiologist',
        'category': 'APPOINTMENT',
        'categoryColor': Colors.blue.shade50,
        'categoryTextColor': Colors.blue,
        'time': 'Today 10:45 AM'
      },
      {
        'dotColor': Colors.orange,
        'title': 'Lab Test Completed',
        'subtitle': 'City Lab Diagnostics, Lipid Profile',
        'category': 'LAB REPORT',
        'categoryColor': Colors.orange.shade50,
        'categoryTextColor': Colors.orange,
        'time': 'Yesterday'
      },
      {
        'dotColor': Colors.green,
        'title': 'Medicine Ordered',
        'subtitle': 'Metformin 500mg, x30',
        'category': 'PHARMACY',
        'categoryColor': Colors.green.shade50,
        'categoryTextColor': Colors.green,
        'time': 'Oct 22'
      },
      {
        'dotColor': const Color(0xFF148F77),
        'title': 'Prescription Added',
        'subtitle': 'Dr. Sharma, General Consultation',
        'category': 'PRESCRIPTION',
        'categoryColor': Colors.teal.shade50,
        'categoryTextColor': const Color(0xFF148F77),
        'time': 'Oct 15'
      },
      {
        'dotColor': Colors.yellow.shade700,
        'title': 'Cashback Received',
        'subtitle': 'Referral bonus ₹50',
        'category': 'WALLET',
        'categoryColor': Colors.yellow.shade50,
        'categoryTextColor': Colors.yellow.shade800,
        'time': 'Oct 12'
      },
      {
        'dotColor': Colors.red,
        'title': 'Surgery Record',
        'subtitle': 'Dr. Patel, Minor procedure',
        'category': 'SURGERY',
        'categoryColor': Colors.red.shade50,
        'categoryTextColor': Colors.red,
        'time': 'Nov 2022'
      },
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: activities.length,
      itemBuilder: (context, index) {
        final item = activities[index];
        final isLast = index == activities.length - 1;
        
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 30,
                child: Column(
                  children: [
                    const SizedBox(height: 6),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(color: item['dotColor'] as Color, shape: BoxShape.circle),
                    ),
                    if (!isLast)
                      Expanded(child: Container(width: 1, color: Colors.grey.shade200))
                    else
                      const Expanded(child: SizedBox()),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            const SizedBox(height: 4),
                            Text(item['subtitle'] as String, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: item['categoryColor'] as Color,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                item['category'] as String,
                                style: TextStyle(color: item['categoryTextColor'] as Color, fontSize: 8, fontWeight: FontWeight.bold),
                              ),
                            )
                          ],
                        ),
                      ),
                      Text(item['time'] as String, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                    ],
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
