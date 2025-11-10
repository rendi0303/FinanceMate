import 'package:flutter/material.dart';
import '../widgets/atm_card.dart';
import '../models/transaction.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<Offset>> _slideAnimations;
  late List<Animation<double>> _fadeAnimations;

  final transactions = [
    TransactionModel('Coffee Shop', '-Rp35.000', 'Food'),
    TransactionModel('Grab Ride', '-Rp25.000', 'Travel'),
    TransactionModel('Gym Membership', '-Rp150.000', 'Health'),
    TransactionModel('Movie Ticket', '-Rp60.000', 'Event'),
    TransactionModel('Salary', '+Rp5.000.000', 'Income'),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _slideAnimations = List.generate(
      transactions.length,
      (i) => Tween<Offset>(
        begin: const Offset(0, 0.3),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(i * 0.15, 1.0, curve: Curves.easeOut),
        ),
      ),
    );

    _fadeAnimations = List.generate(
      transactions.length,
      (i) => Tween<double>(
        begin: 0,
        end: 1,
      ).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(i * 0.15, 1.0, curve: Curves.easeIn),
        ),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Finance Mate 💸',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF64B5F6),
        foregroundColor: Colors.white,
      ),

      // BODY
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF90CAF9), Color(0xFFE3F2FD)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== Nama User =====
              const Text(
                'Welcome Back,',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const Text(
                'Rendi Ardiansyah 👋',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              const SizedBox(height: 16),

              // ===== ATM Card Section =====
              SizedBox(
                height: 190,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    AtmCard(
                      bankName: 'Bank BRI',
                      cardNumber: '**** 2345',
                      balance: 'Rp20.500.000',
                      color1: Color(0xFF64B5F6),
                      color2: Color(0xFF1565C0),
                    ),
                    AtmCard(
                      bankName: 'Bank BCA',
                      cardNumber: '**** 8765',
                      balance: 'Rp3.500.000',
                      color1: Color(0xFF7986CB),
                      color2: Color(0xFF303F9F),
                    ),
                    AtmCard(
                      bankName: 'Bank BJB',
                      cardNumber: '**** 8743',
                      balance: 'Rp4.500.000',
                      color1: Color(0xFF4FC3F7),
                      color2: Color(0xFF0288D1),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // ===== Quick Access Section =====
              const Text(
                'Quick Access',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.9,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildMenuBox(
                    color: const Color(0xFF64B5F6),
                    imagePath: 'assets/images/health.jpeg',
                    label: 'Health',
                  ),
                  _buildMenuBox(
                    color: const Color(0xFF4FC3F7),
                    imagePath: 'assets/images/travel.jpeg',
                    label: 'Travel',
                  ),
                  _buildMenuBox(
                    color: const Color(0xFF9575CD),
                    imagePath: 'assets/images/food.jpeg',
                    label: 'Food',
                  ),
                  _buildMenuBox(
                    color: const Color(0xFF42A5F5),
                    imagePath: 'assets/images/event.jpeg',
                    label: 'Event',
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ===== Transaction List with Animation =====
              const Text(
                'Recent Transactions',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              Column(
                children: List.generate(transactions.length, (index) {
                  final t = transactions[index];
                  IconData icon;
                  Color color;

                  switch (t.category) {
                    case 'Food':
                      icon = Icons.fastfood;
                      color = Colors.orange;
                      break;
                    case 'Travel':
                      icon = Icons.directions_car;
                      color = Colors.blueAccent;
                      break;
                    case 'Health':
                      icon = Icons.health_and_safety;
                      color = Colors.green;
                      break;
                    case 'Event':
                      icon = Icons.event;
                      color = Colors.purple;
                      break;
                    case 'Income':
                      icon = Icons.attach_money;
                      color = Colors.teal;
                      break;
                    default:
                      icon = Icons.payment;
                      color = Colors.grey;
                  }

                  return SlideTransition(
                    position: _slideAnimations[index],
                    child: FadeTransition(
                      opacity: _fadeAnimations[index],
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 8,
                              offset: const Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 26,
                              backgroundColor: color.withOpacity(0.15),
                              child: Icon(icon, color: color, size: 28),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    t.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    t.category,
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              t.amount,
                              style: TextStyle(
                                color: t.amount.startsWith('+')
                                    ? Colors.green
                                    : Colors.redAccent,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),

      // ===== Bottom Navigation Bar =====
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF64B5F6), Color(0xFF42A5F5)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, -2),
            )
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Stats'),
            BottomNavigationBarItem(
                icon: Icon(Icons.account_circle), label: 'Profile'),
          ],
        ),
      ),
    );
  }

  // ===== Widget Menu Box =====
  Widget _buildMenuBox({
    required Color color,
    required String imagePath,
    required String label,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.9), Colors.white.withOpacity(0.1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
