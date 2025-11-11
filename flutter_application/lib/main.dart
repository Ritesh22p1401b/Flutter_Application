// lib/main.dart
// Copy this file into lib/main.dart
// BookMyShow - single-file demo app
// - Splash screen
// - Centered card Login & Signup (mobile style)
// - Home: compact movie cards, date display, top bar with logo + cart badge
// - Modal bottom sheet (movie details) + seat selector bottom sheet (interactive)
// - Cart (selected seats) and Checkout -> moves to Booking History
// - Profile with logout
// Everything is in-memory (no backend). Easy to extend: edit `sampleMovies`.

// import 'dart:async';
// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
//
// void main() {
//   runApp(const BookMyShowApp());
// }
//
// /// ---------------- App State (singleton, in-memory) ----------------
// class AppState {
//   AppState._();
//   static final AppState instance = AppState._();
//
//   /// Cart: list of CartItem (not yet confirmed)
//   final ValueNotifier<List<CartItem>> cart = ValueNotifier<List<CartItem>>([]);
//
//   /// Confirmed bookings history
//   final ValueNotifier<List<Booking>> bookings = ValueNotifier<List<Booking>>([]);
//
//   /// Logged-in user email (mock)
//   String? userEmail;
// }
//
// /// ---------------- Models ----------------
// class Movie {
//   final String id;
//   final String title;
//   final String imageUrl;
//   final double pricePerSeat;
//   final String genre;
//   final String duration;
//
//   Movie({
//     required this.id,
//     required this.title,
//     required this.imageUrl,
//     required this.pricePerSeat,
//     required this.genre,
//     required this.duration,
//   });
// }
//
// class CartItem {
//   final Movie movie;
//   final List<String> seats;
//   final double price; // seats.length * movie.pricePerSeat
//   CartItem({required this.movie, required this.seats, required this.price});
// }
//
// class Booking {
//   final String id;
//   final Movie movie;
//   final List<String> seats;
//   final DateTime when;
//   final double total;
//   Booking({required this.id, required this.movie, required this.seats, required this.when, required this.total});
// }
//
// /// ---------------- Main App ----------------
// class BookMyShowApp extends StatelessWidget {
//   const BookMyShowApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'BookMyShow',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: true,
//         colorSchemeSeed: Colors.deepPurple,
//       ),
//       home: const SplashScreen(),
//     );
//   }
// }
//
// /// ---------------- Splash Screen ----------------
// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});
//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }
// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     Timer(const Duration(milliseconds: 1400), () {
//       Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AuthPage()));
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return const Scaffold(
//       backgroundColor: Colors.deepPurple,
//       body: Center(
//         child: Column(mainAxisSize: MainAxisSize.min, children: [
//           Icon(Icons.movie, size: 86, color: Colors.white),
//           SizedBox(height: 12),
//           Text('Welcome to', style: TextStyle(fontSize: 18, color: Colors.white70)),
//           SizedBox(height: 6),
//           Text('BookMyShow', style: TextStyle(fontSize: 36, color: Colors.white, fontWeight: FontWeight.bold)),
//         ]),
//       ),
//     );
//   }
// }
//
// /// ---------------- Auth Page (Login card centered; link to Signup) ----------------
// class AuthPage extends StatelessWidget {
//   const AuthPage({super.key});
//   @override
//   Widget build(BuildContext context) => const LoginPage();
// }
//
// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});
//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }
// class _LoginPageState extends State<LoginPage> {
//   final _email = TextEditingController();
//   final _pass = TextEditingController();
//   final _formKey = GlobalKey<FormState>();
//
//   void _login() {
//     if (!_formKey.currentState!.validate()) return;
//     AppState.instance.userEmail = _email.text.trim();
//     // show success dialog then navigate to home
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text('Login'),
//         content: const Text('Successfully logged in'),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context); // close dialog
//               Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainShell()));
//             },
//             child: const Text('OK'),
//           )
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // Centered card (mobile style)
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//           child: Card(
//             elevation: 10,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//             child: Padding(
//               padding: const EdgeInsets.all(18),
//               child: Form(
//                 key: _formKey,
//                 child: Column(mainAxisSize: MainAxisSize.min, children: [
//                   const Icon(Icons.movie, size: 52, color: Colors.deepPurple),
//                   const SizedBox(height: 8),
//                   const Text('BookMyShow', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 12),
//                   TextFormField(
//                     controller: _email,
//                     keyboardType: TextInputType.emailAddress,
//                     decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email)),
//                     validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter email' : null,
//                   ),
//                   const SizedBox(height: 8),
//                   TextFormField(
//                     controller: _pass,
//                     decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock)),
//                     obscureText: true,
//                     validator: (v) => (v == null || v.length < 3) ? 'Password too short' : null,
//                   ),
//                   const SizedBox(height: 14),
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(onPressed: _login, child: const Text('Login')),
//                   ),
//                   const SizedBox(height: 8),
//                   Row(mainAxisAlignment: MainAxisAlignment.center, children: [
//                     const Text("Don't have an account?"),
//                     TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupPage())), child: const Text('Sign up'))
//                   ]),
//                 ]),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// /// ---------------- Signup Page (centered card; vertical fields with icons) ----------------
// class SignupPage extends StatefulWidget {
//   const SignupPage({super.key});
//   @override
//   State<SignupPage> createState() => _SignupPageState();
// }
// class _SignupPageState extends State<SignupPage> {
//   final _username = TextEditingController();
//   final _email = TextEditingController();
//   final _first = TextEditingController();
//   final _last = TextEditingController();
//   final _pass = TextEditingController();
//   final _confirm = TextEditingController();
//   final _formKey = GlobalKey<FormState>();
//
//   void _signup() {
//     if (!_formKey.currentState!.validate()) return;
//     AppState.instance.userEmail = _email.text.trim();
//     showDialog(context: context, builder: (_) => AlertDialog(
//       title: const Text('Signup'),
//       content: const Text('Successfully signed up'),
//       actions: [TextButton(onPressed: () {
//         Navigator.pop(context);
//         Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainShell()));
//       }, child: const Text('OK'))],
//     ));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//           child: Card(
//             elevation: 10,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Form(
//                 key: _formKey,
//                 child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
//                   const Icon(Icons.movie, size: 48, color: Colors.deepPurple),
//                   const SizedBox(height: 8),
//                   const Text('Create Account', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 12),
//
//                   // Username
//                   TextFormField(
//                     controller: _username,
//                     decoration: const InputDecoration(labelText: 'Username', prefixIcon: Icon(Icons.person)),
//                     validator: (v) => (v==null||v.isEmpty)?'Enter username':null,
//                   ),
//                   const SizedBox(height: 10),
//
//                   // First name
//                   TextFormField(
//                     controller: _first,
//                     decoration: const InputDecoration(labelText: 'First name', prefixIcon: Icon(Icons.badge)),
//                     validator: (v) => (v==null||v.isEmpty)?'Enter first name':null,
//                   ),
//                   const SizedBox(height: 10),
//
//                   // Last name
//                   TextFormField(
//                     controller: _last,
//                     decoration: const InputDecoration(labelText: 'Last name', prefixIcon: Icon(Icons.badge_outlined)),
//                     validator: (v) => (v==null||v.isEmpty)?'Enter last name':null,
//                   ),
//                   const SizedBox(height: 10),
//
//                   // Email
//                   TextFormField(
//                     controller: _email,
//                     keyboardType: TextInputType.emailAddress,
//                     decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email)),
//                     validator: (v) => (v==null||v.isEmpty)?'Enter email':null,
//                   ),
//                   const SizedBox(height: 10),
//
//                   // Password
//                   TextFormField(
//                     controller: _pass,
//                     decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock)),
//                     obscureText: true,
//                     validator: (v) => (v==null||v.length<3)?'Password too short':null,
//                   ),
//                   const SizedBox(height: 10),
//
//                   // Confirm Password
//                   TextFormField(
//                     controller: _confirm,
//                     decoration: const InputDecoration(labelText: 'Confirm Password', prefixIcon: Icon(Icons.lock_outline)),
//                     obscureText: true,
//                     validator: (v) => v != _pass.text ? 'Passwords do not match' : null,
//                   ),
//                   const SizedBox(height: 14),
//
//                   SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _signup, child: const Text('Sign up'))),
//                   const SizedBox(height: 8),
//                   Center(child: TextButton(onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage())), child: const Text('Already have an account? Login'))),
//                 ]),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// lib/main.dart
// BookMyShow demo with Firebase Authentication (Email/Password)
// UI unchanged, only backend updated

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart'; // generated by flutterfire configure

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const BookMyShowApp());
}

/// ---------------- App State ----------------
class AppState {
  AppState._();
  static final AppState instance = AppState._();

  final ValueNotifier<List<CartItem>> cart = ValueNotifier<List<CartItem>>([]);
  final ValueNotifier<List<Booking>> bookings = ValueNotifier<List<Booking>>([]);

  String? userEmail;
}

/// ---------------- Models ----------------
class Movie {
  final String id;
  final String title;
  final String imageUrl;
  final double pricePerSeat;
  final String genre;
  final String duration;
  Movie({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.pricePerSeat,
    required this.genre,
    required this.duration,
  });
}

class CartItem {
  final Movie movie;
  final List<String> seats;
  final double price;
  CartItem({required this.movie, required this.seats, required this.price});
}

class Booking {
  final String id;
  final Movie movie;
  final List<String> seats;
  final DateTime when;
  final double total;
  Booking({
    required this.id,
    required this.movie,
    required this.seats,
    required this.when,
    required this.total,
  });
}

/// ---------------- Main App ----------------
class BookMyShowApp extends StatelessWidget {
  const BookMyShowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BookMyShow',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const SplashScreen(),
    );
  }
}

/// ---------------- Splash Screen ----------------
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 1400), () {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        AppState.instance.userEmail = user.email;
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainShell()));
      } else {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AuthPage()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.movie, size: 86, color: Colors.white),
          SizedBox(height: 12),
          Text('Welcome to', style: TextStyle(fontSize: 18, color: Colors.white70)),
          SizedBox(height: 6),
          Text('BookMyShow', style: TextStyle(fontSize: 36, color: Colors.white, fontWeight: FontWeight.bold)),
        ]),
      ),
    );
  }
}

/// ---------------- Auth Pages ----------------
class AuthPage extends StatelessWidget {
  const AuthPage({super.key});
  @override
  Widget build(BuildContext context) => const LoginPage();
}

/// ---------------- Login Page ----------------
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _email.text.trim(),
        password: _pass.text.trim(),
      );
      AppState.instance.userEmail = _email.text.trim();

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Login'),
          content: const Text('Successfully logged in'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainShell()));
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Login failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Form(
                key: _formKey,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.movie, size: 52, color: Colors.deepPurple),
                  const SizedBox(height: 8),
                  const Text('BookMyShow', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email)),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter email' : null,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _pass,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock)),
                    validator: (v) => (v == null || v.length < 6) ? 'Password too short' : null,
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: _login, child: const Text('Login')),
                  ),
                  const SizedBox(height: 8),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text("Don't have an account?"),
                    TextButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupPage())),
                      child: const Text('Sign up'),
                    )
                  ]),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// ---------------- Signup Page ----------------
class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _username = TextEditingController();
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _confirm = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _email.text.trim(),
        password: _pass.text.trim(),
      );
      AppState.instance.userEmail = _email.text.trim();

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Signup'),
          content: const Text('Successfully signed up'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainShell()));
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Signup failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.movie, size: 48, color: Colors.deepPurple),
                  const SizedBox(height: 8),
                  const Text('Create Account', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  TextFormField(controller: _username, decoration: const InputDecoration(labelText: 'Username', prefixIcon: Icon(Icons.person)), validator: (v) => v!.isEmpty ? 'Enter username' : null),
                  const SizedBox(height: 10),
                  TextFormField(controller: _first, decoration: const InputDecoration(labelText: 'First Name', prefixIcon: Icon(Icons.badge)), validator: (v) => v!.isEmpty ? 'Enter first name' : null),
                  const SizedBox(height: 10),
                  TextFormField(controller: _last, decoration: const InputDecoration(labelText: 'Last Name', prefixIcon: Icon(Icons.badge_outlined)), validator: (v) => v!.isEmpty ? 'Enter last name' : null),
                  const SizedBox(height: 10),
                  TextFormField(controller: _email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email)), validator: (v) => v!.isEmpty ? 'Enter email' : null),
                  const SizedBox(height: 10),
                  TextFormField(controller: _pass, obscureText: true, decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock)), validator: (v) => v!.length < 6 ? 'Password too short' : null),
                  const SizedBox(height: 10),
                  TextFormField(controller: _confirm, obscureText: true, decoration: const InputDecoration(labelText: 'Confirm Password', prefixIcon: Icon(Icons.lock_outline)), validator: (v) => v != _pass.text ? 'Passwords do not match' : null),
                  const SizedBox(height: 14),
                  SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _signup, child: const Text('Sign Up'))),
                  const SizedBox(height: 8),
                  TextButton(onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage())), child: const Text('Already have an account? Login')),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// ---------------- The Rest of the App ----------------
/// (Home, SeatSelector, Cart, Bookings, Profile — unchanged UI)
/// 🔹 Only Profile logout now calls FirebaseAuth.instance.signOut()

// (Paste your existing MainShell, HomeScreen, MovieDetailSheet, SeatSelectorSheet,
// CartPage, BookingsScreen, and ProfileScreen here — they work as before.)
// Just change Profile logout to include FirebaseAuth.instance.signOut().










/// ---------------- Main shell (Bottom nav with Home / Bookings / Profile) ----------------
class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}
class _MainShellState extends State<MainShell> {
  int _index = 0;

  // sample movies — easy to extend
  static final List<Movie> sampleMovies = [
    Movie(id: 'm1', title: 'Inception', imageUrl: 'assets/photo1.jpg', pricePerSeat: 220, genre: 'Sci-Fi', duration: '2h 28m'),
    Movie(id: 'm2', title: 'Interstellar', imageUrl: 'assets/photo2.jpg', pricePerSeat: 240, genre: 'Adventure', duration: '2h 49m'),
    Movie(id: 'm3', title: 'Avengers: Endgame', imageUrl: 'assets/photo3.jpg', pricePerSeat: 300, genre: 'Action', duration: '3h 2m'),
    Movie(id: 'm4', title: 'The Matrix', imageUrl: 'assets/photo4.jpg', pricePerSeat: 200, genre: 'Sci-Fi', duration: '2h 16m'),
  ];

  void _openCart() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage()));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(movies: sampleMovies, onOpenSeatSelector: _openSeatSelector),
      const BookingsScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(children: const [Icon(Icons.movie), SizedBox(width: 8), Text('BookMyShow')]),
        actions: [
          ValueListenableBuilder<List<CartItem>>(
            valueListenable: AppState.instance.cart,
            builder: (context, cart, _) {
              return IconButton(
                onPressed: _openCart,
                icon: Stack(children: [
                  const Icon(Icons.shopping_cart),
                  if (cart.isNotEmpty)
                    Positioned(right: 0, top: 0, child: Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(12)), child: Text('${cart.length}', style: const TextStyle(color: Colors.white, fontSize: 12)))),
                ]),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        selectedItemColor: Colors.deepPurple,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Bookings'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  void _openSeatSelector(Movie movie) {
    // open detail sheet first, from there user can open seat selector
    showModalBottomSheet(context: context, isScrollControlled: true, builder: (_) => MovieDetailSheet(movie: movie));
  }
}

/// ---------------- Home Screen (compact movie cards + today/date display) ----------------
class HomeScreen extends StatelessWidget {
  final List<Movie> movies;
  final void Function(Movie) onOpenSeatSelector;
  const HomeScreen({super.key, required this.movies, required this.onOpenSeatSelector});

  @override
  Widget build(BuildContext context) {
    final today = DateFormat('EEE, dd MMM').format(DateTime.now());
    return SafeArea(
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(children: [
            Expanded(child: Text('Now Showing • $today', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
            IconButton(onPressed: () => _showFilterDialog(context), icon: const Icon(Icons.filter_list)),
          ]),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            itemCount: movies.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.62, crossAxisSpacing: 12, mainAxisSpacing: 12),
            itemBuilder: (ctx, i) {
              final m = movies[i];
              return GestureDetector(
                onTap: () => onOpenSeatSelector(m),
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  clipBehavior: Clip.hardEdge,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    // poster (small)
                    AspectRatio(aspectRatio: 3/4, child: Image.network(m.imageUrl, fit: BoxFit.cover, errorBuilder: (c,e,s)=>Container(color: Colors.grey[300], child: const Icon(Icons.broken_image)))),
                    Padding(padding: const EdgeInsets.all(8), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(m.title, style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text('${m.genre} • ${m.duration}', style: const TextStyle(fontSize: 12, color: Colors.grey)), const SizedBox(height: 8), Text('₹${m.pricePerSeat.toStringAsFixed(0)} / seat')])),
                  ]),
                ),
              );
            },
          ),
        ),
      ]),
    );
  }

  static void _showFilterDialog(BuildContext context) {
    showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Filters'), content: const Text('Filter UI placeholder'), actions: [TextButton(onPressed: ()=> Navigator.pop(context), child: const Text('Close'))]));
  }
}

/// ---------------- Movie Detail Modal + open Seat Selector ----------------
class MovieDetailSheet extends StatelessWidget {
  final Movie movie;
  const MovieDetailSheet({super.key, required this.movie});
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.64,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (ctx, sc) {
        return SingleChildScrollView(
          controller: sc,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Center(child: Container(height: 5, width: 60, color: Colors.grey[300])),
              const SizedBox(height: 10),
              Row(children: [
                ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(movie.imageUrl, width: 96, height: 140, fit: BoxFit.cover, errorBuilder: (c,e,s)=>Container(width:96, height:140, color: Colors.grey[300]))),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(movie.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), const SizedBox(height: 6), Text('${movie.genre} • ${movie.duration}'), const SizedBox(height: 8), Text('₹${movie.pricePerSeat.toStringAsFixed(0)} per seat', style: const TextStyle(fontWeight: FontWeight.w600))]))
              ]),
              const SizedBox(height: 12),
              const Text('Synopsis', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text('Demo synopsis. Replace with actual synopsis later.'),
              const SizedBox(height: 18),
              SizedBox(width: double.infinity, child: ElevatedButton.icon(onPressed: () {
                Navigator.pop(context); // close detail sheet, then open seat selector
                Future.delayed(const Duration(milliseconds: 200), () {
                  showModalBottomSheet(context: ctx, isScrollControlled: true, builder: (_) => SeatSelectorSheet(movie: movie));
                });
              }, icon: const Icon(Icons.event_seat), label: const Text('Select Seats'))),
              const SizedBox(height: 12),
            ]),
          ),
        );
      },
    );
  }
}

/// ---------------- Seat Selector (bottom sheet) - interactive UI ----------------
class SeatSelectorSheet extends StatefulWidget {
  final Movie movie;
  const SeatSelectorSheet({super.key, required this.movie});

  @override
  State<SeatSelectorSheet> createState() => _SeatSelectorSheetState();
}
class _SeatSelectorSheetState extends State<SeatSelectorSheet> {
  final List<String> _rows = ['A','B','C','D','E'];
  final int _cols = 7;

  late Map<String,int> seatState; // 0=available,1=booked,2=selected

  @override
  void initState() {
    super.initState();
    seatState = {};
    final rnd = Random();
    for (var r in _rows) {
      for (var c=1; c<=_cols; c++) {
        final id = '$r$c';
        seatState[id] = (rnd.nextDouble() < 0.12) ? 1 : 0; // some pre-booked
      }
    }
  }

  List<String> get selectedSeats => seatState.entries.where((e)=> e.value==2).map((e)=> e.key).toList();
  double get total => selectedSeats.length * widget.movie.pricePerSeat;

  void _toggle(String id) {
    setState(() {
      if (seatState[id]==0) seatState[id] = 2;
      else if (seatState[id]==2) seatState[id] = 0;
      // booked (1) ignored
    });
  }

  void _addToCart() {
    if (selectedSeats.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Select at least one seat')));
      return;
    }
    final item = CartItem(movie: widget.movie, seats: List.from(selectedSeats), price: total);
    AppState.instance.cart.value = [...AppState.instance.cart.value, item];
    // mark seats as booked locally (so they appear unavailable in this selector instance)
    setState(() {
      for (var s in selectedSeats) seatState[s] = 1;
    });
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added ${item.seats.length} seats to cart')));
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.45,
      maxChildSize: 0.98,
      builder: (ctx, sc) {
        return SingleChildScrollView(
          controller: sc,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Center(child: Container(height: 5, width: 60, color: Colors.grey[300])),
              const SizedBox(height: 10),
              Text('Select Seats • ${widget.movie.title}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 12),
              Row(children: [ _legend(Colors.green,'Available'), const SizedBox(width:8), _legend(Colors.red,'Booked'), const SizedBox(width:8), _legend(Colors.orange,'Selected') ]),
              const SizedBox(height: 12),
              Column(children: _rows.map((r){
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical:6),
                  child: Row(children: [
                    SizedBox(width: 28, child: Text(r, style: const TextStyle(fontWeight: FontWeight.bold))),
                    const SizedBox(width: 8),
                    Expanded(child: Wrap(spacing:8, runSpacing:8, children: List.generate(_cols, (i){
                      final id = '$r${i+1}';
                      final st = seatState[id]!;
                      Color bg = st==1 ? Colors.red : (st==2 ? Colors.orange : Colors.green);
                      return GestureDetector(
                        onTap: st==1 ? null : ()=> _toggle(id),
                        child: Container(width:48, height:36, alignment: Alignment.center, decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6)), child: Text(id, style: const TextStyle(color: Colors.white))),
                      );
                    })) )
                  ]),
                );
              }).toList()),
              const SizedBox(height: 12),
              Text('Selected: ${selectedSeats.join(', ')}'),
              const SizedBox(height: 6),
              Text('Total: ₹${total.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Row(children: [Expanded(child: OutlinedButton(onPressed: ()=> setState(()=> seatState.updateAll((k,v) => v==2?0:v)), child: const Text('Clear'))), const SizedBox(width:12), ElevatedButton(onPressed: _addToCart, child: const Text('Add to Cart'))]),
              const SizedBox(height: 20),
            ]),
          ),
        );
      },
    );
  }

  Widget _legend(Color c, String label) => Row(children: [Container(width:18, height:12, color: c), const SizedBox(width:6), Text(label)]);
}

/// ---------------- Cart Page (shows selected seats; checkout confirms bookings) ----------------
class CartPage extends StatelessWidget {
  void _checkout(BuildContext context, List<CartItem> items) {
    if (items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cart is empty')));
      return;
    }
    // convert cart items to bookings and clear cart
    final now = DateTime.now();
    final bookings = AppState.instance.bookings.value;
    final newBookings = items.map((ci) => Booking(id: Random().nextInt(999999).toString(), movie: ci.movie, seats: ci.seats, when: now, total: ci.price)).toList();
    AppState.instance.bookings.value = [...bookings, ...newBookings];
    AppState.instance.cart.value = [];
    showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Success'), content: const Text('Booking confirmed'),actions: [
      TextButton(
        onPressed: () {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const MainShell()),
                (route) => false, // removes all previous routes
          );
        },
        child: const Text('OK'),
      ),
    ],));
  }

  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<CartItem>>(
      valueListenable: AppState.instance.cart,
      builder: (context, cart, _) {
        final total = cart.fold<double>(0, (p, e) => p + e.price);
        return Scaffold(
          appBar: AppBar(title: const Text('Cart')),
          body: Padding(
            padding: const EdgeInsets.all(12),
            child: cart.isEmpty
                ? const Center(child: Text('No selected seats.'))
                : Column(children: [
              Expanded(child: ListView.builder(itemCount: cart.length, itemBuilder: (ctx,i){
                final it = cart[i];
                return Card(margin: const EdgeInsets.symmetric(vertical:6), child: ListTile(leading: Image.network(it.movie.imageUrl, width:50, height:70, fit: BoxFit.cover, errorBuilder: (c,e,s)=> Container(width:50,height:70,color:Colors.grey[300])), title: Text(it.movie.title), subtitle: Text('Seats: ${it.seats.join(', ')}'), trailing: Text('₹${it.price.toStringAsFixed(0)}')));
              })),
              const SizedBox(height: 8),
              Text('Total: ₹${total.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Row(children: [Expanded(child: OutlinedButton(onPressed: () => AppState.instance.cart.value = [], child: const Text('Clear'))), const SizedBox(width: 12), ElevatedButton(onPressed: ()=> _checkout(context, cart), child: const Text('Checkout'))]),
            ]),
          ),
        );
      },
    );
  }
}

/// ---------------- Bookings Screen ----------------
class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Booking>>(
      valueListenable: AppState.instance.bookings,
      builder: (context, bookings, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Bookings')),
          body: bookings.isEmpty
              ? const Center(child: Text('No bookings yet'))
              : ListView.builder(padding: const EdgeInsets.all(12), itemCount: bookings.length, itemBuilder: (ctx, i) {
            final b = bookings[i];
            return Card(margin: const EdgeInsets.symmetric(vertical: 8), child: ListTile(leading: Image.network(b.movie.imageUrl, width:56, height:80, fit: BoxFit.cover, errorBuilder: (c,e,s)=>Container(width:56, height:80, color:Colors.grey[300])), title: Text(b.movie.title), subtitle: Text('Seats: ${b.seats.join(', ')}\n${DateFormat('dd MMM yyyy hh:mm a').format(b.when)}'), trailing: Text('₹${b.total.toStringAsFixed(0)}')));
          }),
        );
      },
    );
  }
}

/// ---------------- Profile Screen ----------------
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  void _logout(BuildContext context) {
    AppState.instance.userEmail = null;
    AppState.instance.cart.value = [];
    AppState.instance.bookings.value = [];
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginPage()), (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final email = AppState.instance.userEmail ?? 'guest@example.com';
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(child: Padding(padding: const EdgeInsets.all(16), child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.person, size: 86, color: Colors.deepPurple),
        const SizedBox(height: 12),
        Text(email, style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 12),
        ElevatedButton(onPressed: () => _logout(context), child: const Text('Logout')),
      ])) ),
    );
  }
}
