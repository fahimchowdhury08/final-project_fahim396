import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'services_screen.dart';
import 'bookings_screen.dart';
import 'auth/login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final AuthService _authService = AuthService();

  final List<Widget> _screens = [
    const ServicesScreen(),
    const BookingsScreen(),
  ];

  Future<void> _logout() async {
    try {
      await _authService.signOut();
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error logging out: $e')),
        );
      }
    }
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _logout();
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FixGhor'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepPurple,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_repair_service),
            label: 'Services',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_online),
            label: 'Bookings',
          ),
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            // User Header with Profile Info
            FutureBuilder(
              future: _authService.getUserProfile(),
              builder: (context, snapshot) {
                final profile = snapshot.data;
                final user = _authService.currentUser;

                return UserAccountsDrawerHeader(
                  decoration: const BoxDecoration(
                    color: Colors.deepPurple,
                  ),
                  currentAccountPicture: const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: Colors.deepPurple,
                    ),
                  ),
                  accountName: Text(
                    profile?.fullName ?? 'User',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  accountEmail: Text(user?.email ?? ''),
                );
              },
            ),

            // User Information Section
            Expanded(
              child: FutureBuilder(
                future: _authService.getUserProfile(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final profile = snapshot.data;
                  final user = _authService.currentUser;

                  return ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          'User Information',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ),
                      ListTile(
                        leading:
                            const Icon(Icons.person, color: Colors.deepPurple),
                        title: const Text('Full Name'),
                        subtitle: Text(profile?.fullName ?? 'Not provided'),
                      ),
                      ListTile(
                        leading:
                            const Icon(Icons.email, color: Colors.deepPurple),
                        title: const Text('Email'),
                        subtitle: Text(user?.email ?? 'Not provided'),
                      ),
                      if (profile?.phone != null)
                        ListTile(
                          leading:
                              const Icon(Icons.phone, color: Colors.deepPurple),
                          title: const Text('Phone Number'),
                          subtitle: Text(profile!.phone!),
                        ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.home_repair_service,
                            color: Colors.deepPurple),
                        title: const Text('Services'),
                        onTap: () {
                          Navigator.pop(context);
                          setState(() => _selectedIndex = 0);
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.book_online,
                            color: Colors.deepPurple),
                        title: const Text('My Bookings'),
                        onTap: () {
                          Navigator.pop(context);
                          setState(() => _selectedIndex = 1);
                        },
                      ),
                    ],
                  );
                },
              ),
            ),

            // Logout Button at Bottom
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Logout',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                _showLogoutDialog();
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
