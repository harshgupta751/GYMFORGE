// ============================================================
//  GYMFORGE — Premium Gym Management App
//  Single-file Flutter App  |  main.dart
//  Part 1: Imports, Constants, Theme, Models, Dummy Data
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;

// ─────────────────────────────────────────────
//  ENTRY POINT
// ─────────────────────────────────────────────
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const GymForgeApp());
}

// ─────────────────────────────────────────────
//  THEME PROVIDER
// ─────────────────────────────────────────────
class ThemeProvider extends ChangeNotifier {
  bool _isDark = true;
  bool get isDark => _isDark;

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }
}

// Global theme provider instance
final ThemeProvider themeProvider = ThemeProvider();

// ─────────────────────────────────────────────
//  APP COLORS
// ─────────────────────────────────────────────
class AppColors {
  // Brand
  static const Color neonLime    = Color(0xFFD4FF00);
  static const Color energyOrange= Color(0xFFFF6B35);
  static const Color electricBlue= Color(0xFF00D4FF);

  // Dark theme
  static const Color darkBg      = Color(0xFF0A0A0A);
  static const Color darkSurface = Color(0xFF141414);
  static const Color darkCard    = Color(0xFF1C1C1C);
  static const Color darkBorder  = Color(0xFF2A2A2A);
  static const Color darkText    = Color(0xFFF0F0F0);
  static const Color darkSubtext = Color(0xFF888888);

  // Light theme
  static const Color lightBg     = Color(0xFFF7F7F7);
  static const Color lightSurface= Color(0xFFFFFFFF);
  static const Color lightCard   = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE5E5E5);
  static const Color lightText   = Color(0xFF0D0D0D);
  static const Color lightSubtext= Color(0xFF666666);

  // Difficulty badge colors
  static const Color beginner    = Color(0xFF00C853);
  static const Color intermediate= Color(0xFFFF9800);
  static const Color advanced    = Color(0xFFEF5350);

  // Membership accent colors
  static const Color goldAccent  = Color(0xFFFFD700);
  static const Color silverAccent= Color(0xFFB0BEC5);
  static const Color platAccent  = Color(0xFF7C4DFF);
}

// ─────────────────────────────────────────────
//  APP TEXT STYLES
// ─────────────────────────────────────────────
class AppTextStyles {
  static const String _fontFamily = 'Roboto';

  static TextStyle displayLarge(bool isDark) => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 32,
    fontWeight: FontWeight.w900,
    letterSpacing: -1.0,
    color: isDark ? AppColors.darkText : AppColors.lightText,
  );

  static TextStyle headlineMedium(bool isDark) => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 22,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
    color: isDark ? AppColors.darkText : AppColors.lightText,
  );

  static TextStyle titleLarge(bool isDark) => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: isDark ? AppColors.darkText : AppColors.lightText,
  );

  static TextStyle titleMedium(bool isDark) => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: isDark ? AppColors.darkText : AppColors.lightText,
  );

  static TextStyle bodyMedium(bool isDark) => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
  );

  static TextStyle labelSmall(bool isDark) => TextStyle(
    fontFamily: _fontFamily,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.8,
    color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
  );
}

// ─────────────────────────────────────────────
//  THEME DATA FACTORY
// ─────────────────────────────────────────────
class AppTheme {
  static ThemeData darkTheme() => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBg,
    primaryColor: AppColors.neonLime,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.neonLime,
      secondary: AppColors.energyOrange,
      background: AppColors.darkBg,
      surface: AppColors.darkSurface,
      onPrimary: AppColors.darkBg,
      onBackground: AppColors.darkText,
      onSurface: AppColors.darkText,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkBg,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.darkText),
      titleTextStyle: TextStyle(
        color: AppColors.darkText,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.darkCard,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.darkBorder, width: 1),
      ),
    ),
    dividerColor: AppColors.darkBorder,
    fontFamily: 'Roboto',
  );

  static ThemeData lightTheme() => ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBg,
    primaryColor: AppColors.neonLime,
    colorScheme: const ColorScheme.light(
      primary: AppColors.neonLime,
      secondary: AppColors.energyOrange,
      background: AppColors.lightBg,
      surface: AppColors.lightSurface,
      onPrimary: AppColors.lightText,
      onBackground: AppColors.lightText,
      onSurface: AppColors.lightText,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.lightBg,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.lightText),
      titleTextStyle: TextStyle(
        color: AppColors.lightText,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.lightCard,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.lightBorder, width: 1),
      ),
    ),
    dividerColor: AppColors.lightBorder,
    fontFamily: 'Roboto',
  );
}

// ─────────────────────────────────────────────
//  ROOT APP WIDGET
// ─────────────────────────────────────────────
class GymForgeApp extends StatefulWidget {
  const GymForgeApp({super.key});

  @override
  State<GymForgeApp> createState() => _GymForgeAppState();
}

class _GymForgeAppState extends State<GymForgeApp> {
  @override
  void initState() {
    super.initState();
    themeProvider.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GymForge',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,
      initialRoute: '/',
      routes: {
        '/':               (_) => const SplashScreen(),
        '/onboarding':     (_) => const OnboardingScreen(),
        '/login':          (_) => const LoginScreen(),
        '/signup':         (_) => const SignupScreen(),
        '/home':           (_) => const HomeScreen(),
        '/workouts':       (_) => const WorkoutListScreen(),
        '/workout-detail': (_) => const WorkoutDetailScreen(),
        '/memberships':    (_) => const MembershipScreen(),
        '/trainers':       (_) => const TrainerListScreen(),
        '/trainer-detail': (_) => const TrainerDetailScreen(),
      },
    );
  }
}

// ─────────────────────────────────────────────
//  AUTH STATE  (simple in-memory dummy)
// ─────────────────────────────────────────────
class AuthState {
  static UserModel? currentUser;
  static bool get isLoggedIn => currentUser != null;

  static bool login(String email, String password) {
    final match = DummyData.users.where(
      (u) => u.email.toLowerCase() == email.toLowerCase() && password == 'gym123',
    );
    if (match.isNotEmpty) {
      currentUser = match.first;
      return true;
    }
    return false;
  }

  static bool signup(String name, String email, String password) {
    // Dummy signup — always succeeds, creates temp user
    currentUser = UserModel(
      id: 'u_new',
      name: name,
      email: email,
      avatarUrl: 'https://i.pravatar.cc/150?img=33',
      membershipType: 'Basic',
      joinDate: DateTime.now(),
    );
    return true;
  }

  static void logout() => currentUser = null;
}

// ═══════════════════════════════════════════════════════════
//  ██████  DATA MODELS
// ═══════════════════════════════════════════════════════════

// ─────────────────────────────────────────────
//  USER MODEL
// ─────────────────────────────────────────────
class UserModel {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final String membershipType;
  final DateTime joinDate;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.avatarUrl,
    required this.membershipType,
    required this.joinDate,
  });
}

// ─────────────────────────────────────────────
//  WORKOUT MODEL
// ─────────────────────────────────────────────
class WorkoutModel {
  final String id;
  final String name;
  final String category;   // Strength, Cardio, Flexibility, HIIT, Calisthenics
  final String difficulty; // Beginner, Intermediate, Advanced
  final int durationMinutes;
  final String description;
  final String imageUrl;
  final List<String> targetMuscles;
  final int caloriesBurned;
  final List<String> steps;

  const WorkoutModel({
    required this.id,
    required this.name,
    required this.category,
    required this.difficulty,
    required this.durationMinutes,
    required this.description,
    required this.imageUrl,
    required this.targetMuscles,
    required this.caloriesBurned,
    required this.steps,
  });
}

// ─────────────────────────────────────────────
//  MEMBERSHIP PLAN MODEL
// ─────────────────────────────────────────────
class MembershipPlanModel {
  final String id;
  final String title;
  final String billingCycle; // Monthly, Yearly
  final double price;
  final List<String> features;
  final bool isPopular;
  final Color accentColor;
  final IconData icon;

  const MembershipPlanModel({
    required this.id,
    required this.title,
    required this.billingCycle,
    required this.price,
    required this.features,
    required this.isPopular,
    required this.accentColor,
    required this.icon,
  });

  double get monthlyEquivalent =>
      billingCycle == 'Yearly' ? price / 12 : price;

  int get savingsPercent {
    if (billingCycle != 'Yearly') return 0;
    // Compare against monthly * 12
    return 20; // standardised savings display
  }
}

// ─────────────────────────────────────────────
//  TRAINER MODEL
// ─────────────────────────────────────────────
class TrainerModel {
  final String id;
  final String name;
  final String specialty;
  final String bio;
  final String avatarUrl;
  final double rating;
  final int experienceYears;
  final List<String> certifications;
  final List<String> availableDays;
  final int clientCount;

  const TrainerModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.bio,
    required this.avatarUrl,
    required this.rating,
    required this.experienceYears,
    required this.certifications,
    required this.availableDays,
    required this.clientCount,
  });
}

// ─────────────────────────────────────────────
//  FILTER MODEL
// ─────────────────────────────────────────────
class WorkoutFilter {
  String? category;
  String? difficulty;
  int? maxDuration;
  String sortBy; // 'name', 'duration', 'calories'

  WorkoutFilter({
    this.category,
    this.difficulty,
    this.maxDuration,
    this.sortBy = 'name',
  });

  WorkoutFilter copyWith({
    String? category,
    String? difficulty,
    int? maxDuration,
    String? sortBy,
    bool clearCategory = false,
    bool clearDifficulty = false,
    bool clearMaxDuration = false,
  }) {
    return WorkoutFilter(
      category:    clearCategory   ? null : (category    ?? this.category),
      difficulty:  clearDifficulty ? null : (difficulty  ?? this.difficulty),
      maxDuration: clearMaxDuration? null : (maxDuration ?? this.maxDuration),
      sortBy:      sortBy ?? this.sortBy,
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  ██████  DUMMY DATA
// ═══════════════════════════════════════════════════════════
class DummyData {
  // ── USERS ─────────────────────────────────────────────────
  static final List<UserModel> users = [
    UserModel(
      id: 'u1',
      name: 'Alex Carter',
      email: 'alex@gymforge.com',
      avatarUrl: 'https://i.pravatar.cc/150?img=11',
      membershipType: 'Pro',
      joinDate: DateTime(2024, 1, 15),
    ),
    UserModel(
      id: 'u2',
      name: 'Jordan Mills',
      email: 'jordan@gymforge.com',
      avatarUrl: 'https://i.pravatar.cc/150?img=22',
      membershipType: 'Elite',
      joinDate: DateTime(2023, 9, 3),
    ),
  ];

  // ── WORKOUTS ──────────────────────────────────────────────
  static final List<WorkoutModel> workouts = [
    WorkoutModel(
      id: 'w1',
      name: 'Barbell Bench Press',
      category: 'Strength',
      difficulty: 'Intermediate',
      durationMinutes: 45,
      description:
          'The king of upper-body exercises. This compound movement targets the chest, shoulders, and triceps simultaneously, building raw pushing strength and muscle mass.',
      imageUrl:
          'https://images.unsplash.com/photo-1534368786749-b63e05c92717?w=600&q=80',
      targetMuscles: ['Chest', 'Triceps', 'Anterior Deltoids'],
      caloriesBurned: 280,
      steps: [
        'Lie flat on the bench with feet firmly on the floor.',
        'Grip the bar slightly wider than shoulder-width.',
        'Unrack the bar and lower it slowly to your mid-chest.',
        'Press explosively back to full extension.',
        'Complete 4 sets of 8–10 reps with progressive overload.',
      ],
    ),
    WorkoutModel(
      id: 'w2',
      name: 'Conventional Deadlift',
      category: 'Strength',
      difficulty: 'Advanced',
      durationMinutes: 50,
      description:
          'The ultimate full-body strength builder. The deadlift engages virtually every major muscle group, from the posterior chain to the traps and forearms.',
      imageUrl:
          'https://images.unsplash.com/photo-1517344884509-a0c97ec11bcc?w=600&q=80',
      targetMuscles: ['Hamstrings', 'Glutes', 'Lower Back', 'Traps'],
      caloriesBurned: 400,
      steps: [
        'Stand with feet hip-width apart, bar over mid-foot.',
        'Hinge at hips, grip the bar just outside your legs.',
        'Brace your core, lift your chest, and create tension.',
        'Drive through the floor, extending hips and knees together.',
        'Lock out at the top — hips and shoulders rise simultaneously.',
      ],
    ),
    WorkoutModel(
      id: 'w3',
      name: 'HIIT Sprint Intervals',
      category: 'HIIT',
      difficulty: 'Advanced',
      durationMinutes: 25,
      description:
          'High-Intensity Interval Training protocol that alternates between maximum-effort sprints and active recovery. Maximizes fat burn and cardiovascular adaptation.',
      imageUrl:
          'https://images.unsplash.com/photo-1552674605-db6ffd4facb5?w=600&q=80',
      targetMuscles: ['Quads', 'Hamstrings', 'Calves', 'Cardiovascular System'],
      caloriesBurned: 380,
      steps: [
        '5-minute warm-up jog at 60% effort.',
        'Sprint at 95% max effort for 30 seconds.',
        'Walk or slow jog for 90 seconds recovery.',
        'Repeat sprint/recovery cycle 8–10 times.',
        '5-minute cool-down walk.',
      ],
    ),
    WorkoutModel(
      id: 'w4',
      name: 'Vinyasa Yoga Flow',
      category: 'Flexibility',
      difficulty: 'Beginner',
      durationMinutes: 60,
      description:
          'A dynamic sequence linking breath with movement. Improves flexibility, balance, and mindfulness while building functional core stability.',
      imageUrl:
          'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=600&q=80',
      targetMuscles: ['Full Body', 'Core', 'Hip Flexors', 'Spine'],
      caloriesBurned: 180,
      steps: [
        'Begin in Mountain Pose — ground your feet and breathe.',
        'Flow through Sun Salutation A × 3 rounds.',
        'Warrior I → Warrior II → Reverse Warrior sequence.',
        'Move into Triangle Pose and hold for 5 breaths each side.',
        'Close with Savasana for 5–10 minutes.',
      ],
    ),
    WorkoutModel(
      id: 'w5',
      name: 'Weighted Pull-Ups',
      category: 'Calisthenics',
      difficulty: 'Advanced',
      durationMinutes: 35,
      description:
          'The gold standard of back and bicep training. Adding weight via a belt takes this bodyweight classic to elite strength territory.',
      imageUrl:
          'https://images.unsplash.com/photo-1598971639058-fab3c3109a00?w=600&q=80',
      targetMuscles: ['Latissimus Dorsi', 'Biceps', 'Rhomboids', 'Rear Deltoids'],
      caloriesBurned: 220,
      steps: [
        'Attach weight to a dipping belt securely.',
        'Hang from the bar with a dead hang — full arm extension.',
        'Retract scapulae and initiate the pull with your lats.',
        'Drive elbows down until chin clears the bar.',
        'Lower under control — 3-second negative.',
      ],
    ),
    WorkoutModel(
      id: 'w6',
      name: 'Cycling Sprints',
      category: 'Cardio',
      difficulty: 'Intermediate',
      durationMinutes: 40,
      description:
          'Indoor cycling sprints deliver cardiovascular endurance gains and lower-body muscular endurance with zero impact on joints.',
      imageUrl:
          'https://images.unsplash.com/photo-1485965120184-e220f721d03e?w=600&q=80',
      targetMuscles: ['Quads', 'Hamstrings', 'Glutes', 'Calves'],
      caloriesBurned: 320,
      steps: [
        '10-minute warm-up at moderate resistance.',
        'Increase resistance to challenging level.',
        'Sprint at max cadence for 1 minute.',
        'Recover at low resistance for 2 minutes.',
        'Repeat 6–8 cycles then cool down.',
      ],
    ),
    WorkoutModel(
      id: 'w7',
      name: 'Core Plank Circuit',
      category: 'Calisthenics',
      difficulty: 'Beginner',
      durationMinutes: 20,
      description:
          'A focused isometric core circuit building deep abdominal stability, anti-rotation strength, and endurance across all planes of movement.',
      imageUrl:
          'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?w=600&q=80',
      targetMuscles: ['Transverse Abdominis', 'Obliques', 'Glutes', 'Shoulders'],
      caloriesBurned: 130,
      steps: [
        'Standard plank: 3 × 60-second holds.',
        'Side plank left: 3 × 45-second holds.',
        'Side plank right: 3 × 45-second holds.',
        'Plank with alternating shoulder taps: 3 × 20 reps.',
        'RKC Plank (maximum tension): 3 × 20-second holds.',
      ],
    ),
    WorkoutModel(
      id: 'w8',
      name: 'Kettlebell Swings',
      category: 'HIIT',
      difficulty: 'Intermediate',
      durationMinutes: 30,
      description:
          'The kettlebell swing is arguably the most efficient exercise in existence — building power, cardio, and posterior chain strength simultaneously.',
      imageUrl:
          'https://images.unsplash.com/photo-1607962837359-5e7e89f86776?w=600&q=80',
      targetMuscles: ['Glutes', 'Hamstrings', 'Lower Back', 'Shoulders'],
      caloriesBurned: 300,
      steps: [
        'Stand with feet shoulder-width, kettlebell on floor ahead.',
        'Hinge deeply at hips, hike kettlebell back between legs.',
        'Drive hips forward explosively — not a squat, a hip hinge.',
        'Allow bell to float to chest height on the hip-drive momentum.',
        'Perform 10 sets of 10 reps with 30-second rest between sets.',
      ],
    ),
    WorkoutModel(
      id: 'w9',
      name: 'Box Jump Plyometrics',
      category: 'HIIT',
      difficulty: 'Intermediate',
      durationMinutes: 30,
      description:
          'Explosive plyometric training that develops fast-twitch muscle fibers, vertical power, and athletic performance across all sports.',
      imageUrl:
          'https://images.unsplash.com/photo-1549060279-7e168fcee0c2?w=600&q=80',
      targetMuscles: ['Quads', 'Glutes', 'Calves', 'Hip Flexors'],
      caloriesBurned: 260,
      steps: [
        'Stand facing a sturdy plyo box (20–24 inches).',
        'Load hips back into a quarter squat position.',
        'Swing arms back then explosively forward as you jump.',
        'Land softly on top of the box with bent knees.',
        'Step down — never jump down — and reset.',
      ],
    ),
    WorkoutModel(
      id: 'w10',
      name: 'Overhead Press',
      category: 'Strength',
      difficulty: 'Intermediate',
      durationMinutes: 40,
      description:
          'The standing overhead press builds total shoulder mass, upper-back stability, and full-body tension in a way no machine can replicate.',
      imageUrl:
          'https://images.unsplash.com/photo-1541534741688-6078c6bfb5c5?w=600&q=80',
      targetMuscles: ['Deltoids', 'Triceps', 'Upper Trapezius', 'Core'],
      caloriesBurned: 240,
      steps: [
        'Hold bar at shoulder height, hands just outside shoulders.',
        'Brace core aggressively — glutes, abs, and legs tight.',
        'Press bar directly overhead to full arm lockout.',
        'Bar should move in a slight arc, not straight up.',
        'Lower under control to collar bones and repeat.',
      ],
    ),
  ];

  // ── MEMBERSHIP PLANS ──────────────────────────────────────
  static final List<MembershipPlanModel> plans = [
    MembershipPlanModel(
      id: 'p1',
      title: 'Starter',
      billingCycle: 'Monthly',
      price: 499,
      isPopular: false,
      accentColor: AppColors.silverAccent,
      icon: Icons.fitness_center_outlined,
      features: [
        'Access to gym floor',
        'Locker room access',
        '2 group classes/month',
        'Basic fitness assessment',
        'Mobile app access',
      ],
    ),
    MembershipPlanModel(
      id: 'p2',
      title: 'Pro',
      billingCycle: 'Monthly',
      price: 999,
      isPopular: true,
      accentColor: AppColors.neonLime,
      icon: Icons.bolt_rounded,
      features: [
        'Everything in Starter',
        'Unlimited group classes',
        '1 PT session/month',
        'Nutrition consultation',
        'Advanced analytics',
        'Guest passes × 2',
      ],
    ),
    MembershipPlanModel(
      id: 'p3',
      title: 'Elite',
      billingCycle: 'Monthly',
      price: 1999,
      isPopular: false,
      accentColor: AppColors.goldAccent,
      icon: Icons.workspace_premium_rounded,
      features: [
        'Everything in Pro',
        '4 PT sessions/month',
        'Priority class booking',
        'Dedicated locker',
        'Recovery suite access',
        'Quarterly body scan',
        'Unlimited guest passes',
      ],
    ),
    MembershipPlanModel(
      id: 'p4',
      title: 'Pro Annual',
      billingCycle: 'Yearly',
      price: 9990,
      isPopular: false,
      accentColor: AppColors.electricBlue,
      icon: Icons.star_rounded,
      features: [
        'All Pro monthly features',
        '2 months free (vs monthly)',
        '3 PT sessions/month',
        'Free gym merchandise kit',
        'Priority customer support',
      ],
    ),
    MembershipPlanModel(
      id: 'p5',
      title: 'Elite Annual',
      billingCycle: 'Yearly',
      price: 19990,
      isPopular: false,
      accentColor: AppColors.platAccent,
      icon: Icons.diamond_rounded,
      features: [
        'All Elite monthly features',
        '2 months free (vs monthly)',
        '6 PT sessions/month',
        'Personalized meal plan',
        'Bi-annual health screening',
        'VIP lounge access',
        'Family add-on discount 20%',
      ],
    ),
  ];

  // ── TRAINERS ──────────────────────────────────────────────
  static final List<TrainerModel> trainers = [
    TrainerModel(
      id: 't1',
      name: 'Marcus Reed',
      specialty: 'Strength & Powerlifting',
      bio:
          'Former national-level powerlifter with 12 years of coaching experience. Marcus specializes in building raw strength through proven progressive overload methodologies. His no-nonsense approach has helped over 200 clients hit lifetime PRs.',
      avatarUrl: 'https://i.pravatar.cc/300?img=51',
      rating: 4.9,
      experienceYears: 12,
      certifications: ['NSCA-CSCS', 'USAW Level 2', 'Precision Nutrition L1'],
      availableDays: ['Mon', 'Tue', 'Wed', 'Fri'],
      clientCount: 214,
    ),
    TrainerModel(
      id: 't2',
      name: 'Priya Sharma',
      specialty: 'Yoga & Flexibility',
      bio:
          'RYT-500 certified yoga instructor with training in Mysore, India. Priya integrates traditional Ashtanga principles with modern mobility science. Her sessions restore movement quality and reduce chronic pain patterns.',
      avatarUrl: 'https://i.pravatar.cc/300?img=45',
      rating: 4.8,
      experienceYears: 8,
      certifications: ['RYT-500', 'FRC Mobility Specialist', 'Pre/Post-natal Yoga'],
      availableDays: ['Mon', 'Wed', 'Thu', 'Sat', 'Sun'],
      clientCount: 178,
    ),
    TrainerModel(
      id: 't3',
      name: 'Jake Torres',
      specialty: 'HIIT & Athletic Conditioning',
      bio:
          'Ex-collegiate sprinter turned elite conditioning coach. Jake\'s high-energy sessions are built on sports science — every interval, rest period, and movement pattern is precisely engineered for maximum output.',
      avatarUrl: 'https://i.pravatar.cc/300?img=53',
      rating: 4.7,
      experienceYears: 7,
      certifications: ['ACSM-CPT', 'EXOS Performance Specialist', 'TRX Certified'],
      availableDays: ['Tue', 'Thu', 'Fri', 'Sat'],
      clientCount: 156,
    ),
    TrainerModel(
      id: 't4',
      name: 'Sofia Meier',
      specialty: 'Olympic Weightlifting',
      bio:
          'Competitive Olympic weightlifter and USAW coach. Sofia breaks down the snatch and clean & jerk into teachable progressions accessible to all levels. Technical mastery is her hallmark.',
      avatarUrl: 'https://i.pravatar.cc/300?img=44',
      rating: 4.9,
      experienceYears: 10,
      certifications: ['USAW Level 2', 'NSCA-CSCS', 'CrossFit L3'],
      availableDays: ['Mon', 'Tue', 'Thu', 'Fri'],
      clientCount: 132,
    ),
    TrainerModel(
      id: 't5',
      name: 'Liam Chen',
      specialty: 'Calisthenics & Movement',
      bio:
          'Liam has mastered the art of bodyweight movement — from handstands to muscle-ups to the human flag. He teaches clients to own their bodies in space through progressive skill-based programming.',
      avatarUrl: 'https://i.pravatar.cc/300?img=60',
      rating: 4.8,
      experienceYears: 6,
      certifications: ['GMB Trainer', 'Animal Flow L2', 'FRC Mobility Specialist'],
      availableDays: ['Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
      clientCount: 119,
    ),
    TrainerModel(
      id: 't6',
      name: 'Anika Patel',
      specialty: 'Nutrition & Wellness Coaching',
      bio:
          'Board-certified nutrition coach and wellness strategist. Anika takes a root-cause approach to body composition — addressing sleep, stress, hormones, and diet as an interconnected system rather than isolated variables.',
      avatarUrl: 'https://i.pravatar.cc/300?img=47',
      rating: 4.9,
      experienceYears: 9,
      certifications: ['Precision Nutrition L2', 'NASM-CNC', 'ACE Health Coach'],
      availableDays: ['Mon', 'Tue', 'Wed', 'Fri', 'Sat'],
      clientCount: 241,
    ),
  ];

  // ── ONBOARDING SLIDES ────────────────────────────────────
  static const List<Map<String, dynamic>> onboardingSlides = [
    {
      'title': 'Train Smarter',
      'subtitle':
          'Access 100+ expert-designed workout programs built for real, measurable results.',
      'icon': Icons.fitness_center_rounded,
      'gradient': [Color(0xFF0A0A0A), Color(0xFF1a1a2e)],
      'accentColor': AppColors.neonLime,
    },
    {
      'title': 'Elite Trainers',
      'subtitle':
          'Work directly with certified coaches who specialize in your exact fitness goals.',
      'icon': Icons.people_alt_rounded,
      'gradient': [Color(0xFF0A0A0A), Color(0xFF1a0a1e)],
      'accentColor': AppColors.energyOrange,
    },
    {
      'title': 'Track Progress',
      'subtitle':
          'Visualize your transformation journey with detailed analytics and milestones.',
      'icon': Icons.trending_up_rounded,
      'gradient': [Color(0xFF0A0A0A), Color(0xFF001a1e)],
      'accentColor': AppColors.electricBlue,
    },
  ];

  // ── HOME STATS ───────────────────────────────────────────
  static const Map<String, dynamic> homeStats = {
    'activeMembers': 1248,
    'totalTrainers': 24,
    'workoutPrograms': 86,
    'avgRating': 4.8,
  };

  // ── CATEGORY LIST ────────────────────────────────────────
  static const List<String> workoutCategories = [
    'All',
    'Strength',
    'Cardio',
    'HIIT',
    'Flexibility',
    'Calisthenics',
  ];

  static const List<String> difficultyLevels = [
    'All',
    'Beginner',
    'Intermediate',
    'Advanced',
  ];
}

// ═══════════════════════════════════════════════════════════
//  ██████  PART 2 — SHARED WIDGETS
// ═══════════════════════════════════════════════════════════

// ─────────────────────────────────────────────
//  APP LOGO WIDGET
// ─────────────────────────────────────────────
class AppLogo extends StatelessWidget {
  final double size;
  final bool showText;
  const AppLogo({super.key, this.size = 48, this.showText = true});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.neonLime,
            borderRadius: BorderRadius.circular(size * 0.28),
          ),
          child: Icon(
            Icons.bolt_rounded,
            color: AppColors.darkBg,
            size: size * 0.62,
          ),
        ),
        if (showText) ...[
          SizedBox(width: size * 0.22),
          Text(
            'GymForge',
            style: TextStyle(
              fontSize: size * 0.5,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
              color: themeProvider.isDark
                  ? AppColors.darkText
                  : AppColors.lightText,
            ),
          ),
        ],
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  GRADIENT BUTTON
// ─────────────────────────────────────────────
class GradientButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final double height;
  final bool isOutlined;
  final Color? overrideColor;

  const GradientButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.height = 54,
    this.isOutlined = false,
    this.overrideColor,
  });

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 120));
    _scale = Tween<double>(begin: 1.0, end: 0.95).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = widget.overrideColor ?? AppColors.neonLime;
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: widget.isOutlined
            ? Container(
                height: widget.height,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(widget.height / 2),
                  border: Border.all(color: accent, width: 1.5),
                ),
                child: _buttonChild(accent, isOutlined: true),
              )
            : Container(
                height: widget.height,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(widget.height / 2),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withOpacity(0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: _buttonChild(accent, isOutlined: false),
              ),
      ),
    );
  }

  Widget _buttonChild(Color accent, {required bool isOutlined}) {
    final textColor = isOutlined
        ? accent
        : (themeProvider.isDark ? AppColors.darkBg : AppColors.darkBg);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.icon != null) ...[
          Icon(widget.icon, color: textColor, size: 20),
          const SizedBox(width: 8),
        ],
        Text(
          widget.label,
          style: TextStyle(
            color: textColor,
            fontSize: 15,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  SECTION HEADER
// ─────────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDark;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.headlineMedium(isDark)),
        if (actionLabel != null)
          GestureDetector(
            onTap: onAction,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.neonLime.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                actionLabel!,
                style: const TextStyle(
                  color: AppColors.neonLime,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  FADE + SLIDE ANIMATION WRAPPER
// ─────────────────────────────────────────────
class AnimatedEntrance extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final double slideOffset;

  const AnimatedEntrance({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.slideOffset = 30.0,
  });

  @override
  State<AnimatedEntrance> createState() => _AnimatedEntranceState();
}

class _AnimatedEntranceState extends State<AnimatedEntrance>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 550));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: Offset(0, widget.slideOffset / 100),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    Future.delayed(widget.delay, () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
        opacity: _fade,
        child: SlideTransition(position: _slide, child: widget.child),
      );
}

// ─────────────────────────────────────────────
//  DIFFICULTY BADGE
// ─────────────────────────────────────────────
class DifficultyBadge extends StatelessWidget {
  final String difficulty;
  const DifficultyBadge({super.key, required this.difficulty});

  Color get _color {
    switch (difficulty) {
      case 'Beginner':
        return AppColors.beginner;
      case 'Advanced':
        return AppColors.advanced;
      default:
        return AppColors.intermediate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: _color.withOpacity(0.4), width: 1),
      ),
      child: Text(
        difficulty.toUpperCase(),
        style: TextStyle(
          color: _color,
          fontSize: 9,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  CATEGORY BADGE
// ─────────────────────────────────────────────
class CategoryBadge extends StatelessWidget {
  final String category;
  const CategoryBadge({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.neonLime.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        category.toUpperCase(),
        style: const TextStyle(
          color: AppColors.neonLime,
          fontSize: 9,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  STAR RATING WIDGET
// ─────────────────────────────────────────────
class StarRating extends StatelessWidget {
  final double rating;
  final double size;
  const StarRating({super.key, required this.rating, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, color: AppColors.goldAccent, size: size),
        const SizedBox(width: 3),
        Text(
          rating.toStringAsFixed(1),
          style: TextStyle(
            color: AppColors.goldAccent,
            fontSize: size - 1,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  STAT CHIP (calories / duration / muscles)
// ─────────────────────────────────────────────
class StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;

  const StatChip({
    super.key,
    required this.icon,
    required this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDark;
    final c = color ?? AppColors.neonLime;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: c.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: c.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: c),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.darkText : AppColors.lightText,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  THEME TOGGLE BUTTON (top-right AppBar action)
// ─────────────────────────────────────────────
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => themeProvider.toggleTheme(),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(right: 16),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: themeProvider.isDark
              ? AppColors.darkCard
              : AppColors.lightCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: themeProvider.isDark
                ? AppColors.darkBorder
                : AppColors.lightBorder,
          ),
        ),
        child: Icon(
          themeProvider.isDark
              ? Icons.light_mode_rounded
              : Icons.dark_mode_rounded,
          size: 18,
          color: themeProvider.isDark
              ? AppColors.neonLime
              : AppColors.lightText,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  CUSTOM TEXT FIELD
// ─────────────────────────────────────────────
class AppTextField extends StatefulWidget {
  final String label;
  final String hint;
  final IconData prefixIcon;
  final bool isPassword;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.prefixIcon,
    required this.controller,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _obscure = true;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDark;
    final borderColor = _focused ? AppColors.neonLime : (isDark ? AppColors.darkBorder : AppColors.lightBorder);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
            color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
          ),
        ),
        const SizedBox(height: 8),
        Focus(
          onFocusChange: (f) => setState(() => _focused = f),
          child: TextFormField(
            controller: widget.controller,
            obscureText: widget.isPassword && _obscure,
            keyboardType: widget.keyboardType,
            validator: widget.validator,
            style: TextStyle(
              color: isDark ? AppColors.darkText : AppColors.lightText,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: TextStyle(
                color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                fontSize: 14,
              ),
              prefixIcon: Icon(widget.prefixIcon, size: 20, color: _focused ? AppColors.neonLime : (isDark ? AppColors.darkSubtext : AppColors.lightSubtext)),
              suffixIcon: widget.isPassword
                  ? IconButton(
                      icon: Icon(
                        _obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                        size: 20,
                        color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                      ),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    )
                  : null,
              filled: true,
              fillColor: isDark ? AppColors.darkCard : AppColors.lightCard,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.neonLime, width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.advanced, width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.advanced, width: 1.5),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  ██████  SPLASH SCREEN
// ═══════════════════════════════════════════════════════════
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoCtrl;
  late AnimationController _textCtrl;
  late AnimationController _pulseCtrl;

  late Animation<double> _logoScale;
  late Animation<double> _logoFade;
  late Animation<double> _textFade;
  late Animation<Offset> _textSlide;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();

    _logoCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _textCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _pulseCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat(reverse: true);

    _logoScale = Tween<double>(begin: 0.4, end: 1.0).animate(
        CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut));
    _logoFade = CurvedAnimation(parent: _logoCtrl, curve: Curves.easeIn);
    _textFade = CurvedAnimation(parent: _textCtrl, curve: Curves.easeOut);
    _textSlide = Tween<Offset>(
            begin: const Offset(0, 0.4), end: Offset.zero)
        .animate(CurvedAnimation(parent: _textCtrl, curve: Curves.easeOutCubic));
    _pulse = Tween<double>(begin: 1.0, end: 1.08)
        .animate(CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));

    _runSequence();
  }

  Future<void> _runSequence() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _logoCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    _textCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 1800));
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/onboarding');
    }
  }

  @override
  void dispose() {
    _logoCtrl.dispose();
    _textCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Stack(
        children: [
          // Background radial glow
          Center(
            child: ScaleTransition(
              scale: _pulse,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.neonLime.withOpacity(0.12),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Main content
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo icon
                FadeTransition(
                  opacity: _logoFade,
                  child: ScaleTransition(
                    scale: _logoScale,
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: AppColors.neonLime,
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.neonLime.withOpacity(0.4),
                            blurRadius: 30,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.bolt_rounded,
                        color: AppColors.darkBg,
                        size: 54,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // App name
                FadeTransition(
                  opacity: _textFade,
                  child: SlideTransition(
                    position: _textSlide,
                    child: Column(
                      children: [
                        const Text(
                          'GymForge',
                          style: TextStyle(
                            color: AppColors.darkText,
                            fontSize: 38,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1.2,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'FORGE YOUR BEST SELF',
                          style: TextStyle(
                            color: AppColors.neonLime.withOpacity(0.8),
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 3.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Bottom loader
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _textFade,
              child: Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.neonLime.withOpacity(0.6),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  ██████  ONBOARDING SCREEN
// ═══════════════════════════════════════════════════════════
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageCtrl = PageController();
  int _currentPage = 0;

  late AnimationController _iconCtrl;
  late Animation<double> _iconScale;
  late Animation<double> _iconRotate;

  @override
  void initState() {
    super.initState();
    _iconCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _iconScale = Tween<double>(begin: 0.6, end: 1.0).animate(
        CurvedAnimation(parent: _iconCtrl, curve: Curves.elasticOut));
    _iconRotate = Tween<double>(begin: -0.1, end: 0.0).animate(
        CurvedAnimation(parent: _iconCtrl, curve: Curves.easeOut));
    _iconCtrl.forward();
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    _iconCtrl.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < DummyData.onboardingSlides.length - 1) {
      _pageCtrl.nextPage(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut);
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  void _onPageChanged(int page) {
    setState(() => _currentPage = page);
    _iconCtrl.reset();
    _iconCtrl.forward();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Stack(
        children: [
          // PageView
          PageView.builder(
            controller: _pageCtrl,
            onPageChanged: _onPageChanged,
            itemCount: DummyData.onboardingSlides.length,
            itemBuilder: (ctx, i) {
              final slide = DummyData.onboardingSlides[i];
              final accent = slide['accentColor'] as Color;
              return _OnboardingSlide(
                title: slide['title'] as String,
                subtitle: slide['subtitle'] as String,
                icon: slide['icon'] as IconData,
                accentColor: accent,
                iconScale: _iconScale,
                iconRotate: _iconRotate,
                screenSize: size,
              );
            },
          ),
          // Bottom controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _OnboardingControls(
              currentPage: _currentPage,
              total: DummyData.onboardingSlides.length,
              slides: DummyData.onboardingSlides,
              onNext: _nextPage,
              onSkip: () => Navigator.pushReplacementNamed(context, '/login'),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final Animation<double> iconScale;
  final Animation<double> iconRotate;
  final Size screenSize;

  const _OnboardingSlide({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.iconScale,
    required this.iconRotate,
    required this.screenSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.darkBg,
      child: Stack(
        children: [
          // Large background circle
          Positioned(
            top: -80,
            right: -80,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    accentColor.withOpacity(0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 120,
            left: -60,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    accentColor.withOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          // Main slide content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 80),
                // Animated icon container
                ScaleTransition(
                  scale: iconScale,
                  child: RotationTransition(
                    turns: iconRotate,
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(
                          color: accentColor.withOpacity(0.3),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: accentColor.withOpacity(0.15),
                            blurRadius: 40,
                            spreadRadius: 8,
                          ),
                        ],
                      ),
                      child: Icon(icon, color: accentColor, size: 68),
                    ),
                  ),
                ),
                const SizedBox(height: 52),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.darkText,
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.0,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.darkSubtext,
                    fontSize: 15,
                    height: 1.6,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingControls extends StatelessWidget {
  final int currentPage;
  final int total;
  final List<Map<String, dynamic>> slides;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  const _OnboardingControls({
    required this.currentPage,
    required this.total,
    required this.slides,
    required this.onNext,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    final accent = slides[currentPage]['accentColor'] as Color;
    final isLast = currentPage == total - 1;

    return Container(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 48),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.darkBg.withOpacity(0),
            AppColors.darkBg.withOpacity(0.95),
            AppColors.darkBg,
          ],
        ),
      ),
      child: Column(
        children: [
          // Dot indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(total, (i) {
              final active = i == currentPage;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: active ? 28 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: active ? accent : AppColors.darkBorder,
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
          const SizedBox(height: 28),
          // CTA Button
          GradientButton(
            label: isLast ? 'Get Started' : 'Continue',
            onTap: onNext,
            icon: isLast ? Icons.rocket_launch_rounded : Icons.arrow_forward_rounded,
            overrideColor: accent,
          ),
          const SizedBox(height: 16),
          // Skip button
          if (!isLast)
            GestureDetector(
              onTap: onSkip,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  'Skip for now',
                  style: TextStyle(
                    color: AppColors.darkSubtext,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  ██████  LOGIN SCREEN
// ═══════════════════════════════════════════════════════════
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController(text: 'alex@gymforge.com');
  final _passCtrl = TextEditingController(text: 'gym123');
  bool _loading = false;
  String? _error;

  late AnimationController _entranceCtrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _entranceCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _fade = CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
            begin: const Offset(0, 0.06), end: Offset.zero)
        .animate(CurvedAnimation(
            parent: _entranceCtrl, curve: Curves.easeOutCubic));
    _entranceCtrl.forward();
  }

  @override
  void dispose() {
    _entranceCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { _loading = true; _error = null; });
    await Future.delayed(const Duration(milliseconds: 800)); // simulated delay
    final ok = AuthState.login(_emailCtrl.text.trim(), _passCtrl.text.trim());
    if (!mounted) return;
    if (ok) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      setState(() {
        _loading = false;
        _error = 'Invalid credentials. Use password: gym123';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDark;
    final bg = isDark ? AppColors.darkBg : AppColors.lightBg;

    return Scaffold(
      backgroundColor: bg,
      body: FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    // Logo
                    const AppLogo(size: 40),
                    const SizedBox(height: 48),
                    // Headline
                    Text('Welcome\nBack.',
                        style: AppTextStyles.displayLarge(isDark)),
                    const SizedBox(height: 8),
                    Text(
                      'Sign in to continue your transformation.',
                      style: AppTextStyles.bodyMedium(isDark),
                    ),
                    const SizedBox(height: 28),

                    // Email field
                    AppTextField(
                      label: 'EMAIL ADDRESS',
                      hint: 'you@example.com',
                      prefixIcon: Icons.mail_outline_rounded,
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) => (v == null || !v.contains('@'))
                          ? 'Enter a valid email'
                          : null,
                    ),
                    const SizedBox(height: 20),

                    // Password field
                    AppTextField(
                      label: 'PASSWORD',
                      hint: '••••••••',
                      prefixIcon: Icons.lock_outline_rounded,
                      controller: _passCtrl,
                      isPassword: true,
                      validator: (v) => (v == null || v.length < 4)
                          ? 'Password too short'
                          : null,
                    ),
                    const SizedBox(height: 8),

                    // Forgot password (decorative)
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: const Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: AppColors.neonLime,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Error message
                    if (_error != null) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.advanced.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: AppColors.advanced.withOpacity(0.3)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.error_outline_rounded,
                                color: AppColors.advanced, size: 16),
                            const SizedBox(width: 8),
                            Expanded(
                                child: Text(_error!,
                                    style: const TextStyle(
                                        color: AppColors.advanced,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500))),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],

                    // Login button
                    _loading
                        ? Container(
                            height: 54,
                            decoration: BoxDecoration(
                              color: AppColors.neonLime,
                              borderRadius: BorderRadius.circular(27),
                            ),
                            child: const Center(
                              child: SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: AppColors.darkBg,
                                ),
                              ),
                            ),
                          )
                        : GradientButton(
                            label: 'Sign In',
                            icon: Icons.login_rounded,
                            onTap: _login,
                          ),
                    const SizedBox(height: 24),

                    // Divider
                    Row(children: [
                      Expanded(
                          child: Divider(
                              color: isDark
                                  ? AppColors.darkBorder
                                  : AppColors.lightBorder)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text('or',
                            style: AppTextStyles.bodyMedium(isDark)),
                      ),
                      Expanded(
                          child: Divider(
                              color: isDark
                                  ? AppColors.darkBorder
                                  : AppColors.lightBorder)),
                    ]),
                    const SizedBox(height: 24),

                    // Sign up redirect
                    GradientButton(
                      label: 'Create Account',
                      onTap: () =>
                          Navigator.pushNamed(context, '/signup'),
                      isOutlined: true,
                      icon: Icons.person_add_outlined,
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  ██████  SIGNUP SCREEN
// ═══════════════════════════════════════════════════════════
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _loading = false;
  bool _agreed = false;

  late AnimationController _entranceCtrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _entranceCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _fade = CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
            begin: const Offset(0, 0.06), end: Offset.zero)
        .animate(CurvedAnimation(
            parent: _entranceCtrl, curve: Curves.easeOutCubic));
    _entranceCtrl.forward();
  }

  @override
  void dispose() {
    _entranceCtrl.dispose();
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please agree to the terms.')),
      );
      return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 900));
    AuthState.signup(
        _nameCtrl.text.trim(), _emailCtrl.text.trim(), _passCtrl.text.trim());
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDark;
    final bg = isDark ? AppColors.darkBg : AppColors.lightBg;

    return Scaffold(
      backgroundColor: bg,
      body: FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    // Back button
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkCard
                              : AppColors.lightCard,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isDark
                                ? AppColors.darkBorder
                                : AppColors.lightBorder,
                          ),
                        ),
                        child: Icon(Icons.arrow_back_rounded,
                            size: 20,
                            color: isDark
                                ? AppColors.darkText
                                : AppColors.lightText),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text('Create\nAccount.', style: AppTextStyles.displayLarge(isDark)),
                    const SizedBox(height: 8),
                    Text(
                      'Join thousands forging their best selves.',
                      style: AppTextStyles.bodyMedium(isDark),
                    ),
                    const SizedBox(height: 36),

                    // Full name
                    AppTextField(
                      label: 'FULL NAME',
                      hint: 'John Carter',
                      prefixIcon: Icons.person_outline_rounded,
                      controller: _nameCtrl,
                      validator: (v) => (v == null || v.trim().length < 2)
                          ? 'Enter your full name'
                          : null,
                    ),
                    const SizedBox(height: 20),

                    // Email
                    AppTextField(
                      label: 'EMAIL ADDRESS',
                      hint: 'you@example.com',
                      prefixIcon: Icons.mail_outline_rounded,
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) =>
                          (v == null || !v.contains('@'))
                              ? 'Enter a valid email'
                              : null,
                    ),
                    const SizedBox(height: 20),

                    // Password
                    AppTextField(
                      label: 'PASSWORD',
                      hint: 'Minimum 6 characters',
                      prefixIcon: Icons.lock_outline_rounded,
                      controller: _passCtrl,
                      isPassword: true,
                      validator: (v) => (v == null || v.length < 6)
                          ? 'Minimum 6 characters required'
                          : null,
                    ),
                    const SizedBox(height: 20),

                    // Confirm password
                    AppTextField(
                      label: 'CONFIRM PASSWORD',
                      hint: 'Repeat your password',
                      prefixIcon: Icons.lock_outline_rounded,
                      controller: _confirmCtrl,
                      isPassword: true,
                      validator: (v) => v != _passCtrl.text
                          ? 'Passwords do not match'
                          : null,
                    ),
                    const SizedBox(height: 24),

                    // Terms checkbox
                    GestureDetector(
                      onTap: () => setState(() => _agreed = !_agreed),
                      child: Row(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: _agreed
                                  ? AppColors.neonLime
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: _agreed
                                    ? AppColors.neonLime
                                    : (isDark
                                        ? AppColors.darkBorder
                                        : AppColors.lightBorder),
                                width: 1.5,
                              ),
                            ),
                            child: _agreed
                                ? const Icon(Icons.check_rounded,
                                    size: 14, color: AppColors.darkBg)
                                : null,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  fontSize: 13,
                                  color: isDark
                                      ? AppColors.darkSubtext
                                      : AppColors.lightSubtext,
                                ),
                                children: const [
                                  TextSpan(text: 'I agree to the '),
                                  TextSpan(
                                    text: 'Terms of Service',
                                    style: TextStyle(
                                        color: AppColors.neonLime,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  TextSpan(text: ' and '),
                                  TextSpan(
                                    text: 'Privacy Policy',
                                    style: TextStyle(
                                        color: AppColors.neonLime,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Signup button
                    _loading
                        ? Container(
                            height: 54,
                            decoration: BoxDecoration(
                              color: AppColors.neonLime,
                              borderRadius: BorderRadius.circular(27),
                            ),
                            child: const Center(
                              child: SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: AppColors.darkBg),
                              ),
                            ),
                          )
                        : GradientButton(
                            label: 'Create My Account',
                            icon: Icons.rocket_launch_rounded,
                            onTap: _signup,
                          ),
                    const SizedBox(height: 24),

                    // Already have account
                    Center(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark
                                  ? AppColors.darkSubtext
                                  : AppColors.lightSubtext,
                            ),
                            children: const [
                              TextSpan(text: 'Already a member? '),
                              TextSpan(
                                text: 'Sign In',
                                style: TextStyle(
                                  color: AppColors.neonLime,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


// ═══════════════════════════════════════════════════════════
//  ██████  PART 3A — HOME SCREEN
// ═══════════════════════════════════════════════════════════
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));
    _ctrl.forward();
    themeProvider.addListener(_onTheme);
  }

  void _onTheme() => setState(() {});

  @override
  void dispose() {
    _ctrl.dispose();
    themeProvider.removeListener(_onTheme);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDark;
    final user = AuthState.currentUser;
    final bg = isDark ? AppColors.darkBg : AppColors.lightBg;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  children: [
                    const AppLogo(size: 32),
                    const Spacer(),
                    const ThemeToggleButton(),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: () => _showProfileSheet(context),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.neonLime, width: 2),
                        ),
                        child: ClipOval(
                          child: user != null
                              ? Image.network(user.avatarUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) =>
                                      const Icon(Icons.person_rounded))
                              : const Icon(Icons.person_rounded),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: AnimatedEntrance(
                delay: const Duration(milliseconds: 100),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good ${_greeting()},',
                        style: AppTextStyles.bodyMedium(isDark).copyWith(fontSize: 15),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user?.name.split(' ').first ?? 'Athlete',
                        style: AppTextStyles.displayLarge(isDark),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: AnimatedEntrance(
                delay: const Duration(milliseconds: 180),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                  child: _StatsRow(isDark: isDark),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: AnimatedEntrance(
                delay: const Duration(milliseconds: 240),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                  child: _HeroBanner(isDark: isDark),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: AnimatedEntrance(
                delay: const Duration(milliseconds: 300),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 32, 20, 0),
                  child: SectionHeader(
                    title: 'Workout Plans',
                    actionLabel: 'See All',
                    onAction: () => Navigator.pushNamed(context, '/workouts'),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: AnimatedEntrance(
                delay: const Duration(milliseconds: 360),
                child: SizedBox(
                  height: 210,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    itemCount: DummyData.workouts.length.clamp(0, 5),
                    itemBuilder: (ctx, i) => Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: _WorkoutCardSmall(workout: DummyData.workouts[i]),
                    ),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: AnimatedEntrance(
                delay: const Duration(milliseconds: 420),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 32, 20, 0),
                  child: SectionHeader(
                    title: 'Memberships',
                    actionLabel: 'View Plans',
                    onAction: () => Navigator.pushNamed(context, '/memberships'),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: AnimatedEntrance(
                delay: const Duration(milliseconds: 470),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: _MembershipPreviewCard(isDark: isDark),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: AnimatedEntrance(
                delay: const Duration(milliseconds: 520),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 32, 20, 0),
                  child: SectionHeader(
                    title: 'Our Trainers',
                    actionLabel: 'Meet All',
                    onAction: () => Navigator.pushNamed(context, '/trainers'),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: AnimatedEntrance(
                delay: const Duration(milliseconds: 570),
                child: SizedBox(
                  height: 128,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    itemCount: DummyData.trainers.length,
                    itemBuilder: (ctx, i) => Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: _TrainerAvatarChip(trainer: DummyData.trainers[i]),
                    ),
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        ),
      ),
    );
  }

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Morning';
    if (h < 17) return 'Afternoon';
    return 'Evening';
  }

  void _showProfileSheet(BuildContext context) {
    final isDark = themeProvider.isDark;
    final user = AuthState.currentUser;
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            CircleAvatar(
              radius: 40,
              backgroundImage: user != null ? NetworkImage(user.avatarUrl) : null,
              backgroundColor: AppColors.neonLime.withOpacity(0.2),
              child: user == null
                  ? const Icon(Icons.person_rounded, size: 40, color: AppColors.neonLime)
                  : null,
            ),
            const SizedBox(height: 14),
            Text(user?.name ?? 'Guest', style: AppTextStyles.titleLarge(isDark)),
            const SizedBox(height: 4),
            Text(user?.email ?? '', style: AppTextStyles.bodyMedium(isDark)),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.neonLime.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(user?.membershipType ?? 'Free',
                  style: const TextStyle(
                      color: AppColors.neonLime, fontSize: 12, fontWeight: FontWeight.w700)),
            ),
            const SizedBox(height: 28),
            GradientButton(
              label: 'Sign Out',
              isOutlined: true,
              icon: Icons.logout_rounded,
              overrideColor: AppColors.advanced,
              onTap: () {
                AuthState.logout();
                Navigator.pushReplacementNamed(context, '/login');
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ── Home sub-widgets ──────────────────────────────────────

class _StatsRow extends StatelessWidget {
  final bool isDark;
  const _StatsRow({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final stats = DummyData.homeStats;
    final items = [
      {'icon': Icons.people_alt_rounded,       'value': '${stats['activeMembers']}', 'label': 'Members',  'color': AppColors.neonLime},
      {'icon': Icons.fitness_center_rounded,   'value': '${stats['totalTrainers']}', 'label': 'Trainers', 'color': AppColors.energyOrange},
      {'icon': Icons.sports_gymnastics_rounded,'value': '${stats['workoutPrograms']}','label': 'Programs', 'color': AppColors.electricBlue},
      {'icon': Icons.star_rounded,             'value': '${stats['avgRating']}',      'label': 'Rating',   'color': AppColors.goldAccent},
    ];
    return Row(
      children: items.map((s) {
        final color = s['color'] as Color;
        return Expanded(
          child: Container(
            margin: const EdgeInsets.only(right: 10),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.lightCard,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
            ),
            child: Column(
              children: [
                Icon(s['icon'] as IconData, color: color, size: 20),
                const SizedBox(height: 6),
                Text(s['value'] as String,
                    style: TextStyle(
                        color: isDark ? AppColors.darkText : AppColors.lightText,
                        fontSize: 15, fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(s['label'] as String,
                    style: TextStyle(
                        color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                        fontSize: 9, fontWeight: FontWeight.w600, letterSpacing: 0.4),
                    textAlign: TextAlign.center),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  final bool isDark;
  const _HeroBanner({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/workouts'),
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xFF1a2a0a), Color(0xFF0A1A0A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: AppColors.neonLime.withOpacity(0.25), width: 1),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -20, top: -20,
              child: Container(
                width: 180, height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [
                    AppColors.neonLime.withOpacity(0.12),
                    Colors.transparent,
                  ]),
                ),
              ),
            ),
            Positioned(
              right: 24, top: 0, bottom: 0,
              child: Icon(Icons.fitness_center_rounded,
                  size: 80, color: AppColors.neonLime.withOpacity(0.15)),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.neonLime.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text("TODAY'S CHALLENGE",
                        style: TextStyle(
                            color: AppColors.neonLime, fontSize: 9,
                            fontWeight: FontWeight.w800, letterSpacing: 1.2)),
                  ),
                  const SizedBox(height: 10),
                  const Text('Power Hour\nWorkout',
                      style: TextStyle(
                          color: AppColors.darkText, fontSize: 22,
                          fontWeight: FontWeight.w900, height: 1.1, letterSpacing: -0.5)),
                  const SizedBox(height: 12),
                  Row(children: [
                    const Icon(Icons.timer_outlined, color: AppColors.neonLime, size: 14),
                    const SizedBox(width: 4),
                    const Text('60 min',
                        style: TextStyle(color: AppColors.neonLime, fontSize: 12, fontWeight: FontWeight.w600)),
                    const SizedBox(width: 16),
                    const Icon(Icons.local_fire_department_rounded, color: AppColors.energyOrange, size: 14),
                    const SizedBox(width: 4),
                    const Text('450 kcal',
                        style: TextStyle(color: AppColors.energyOrange, fontSize: 12, fontWeight: FontWeight.w600)),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WorkoutCardSmall extends StatelessWidget {
  final WorkoutModel workout;
  const _WorkoutCardSmall({required this.workout});

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDark;
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/workout-detail', arguments: workout),
      child: Hero(
        tag: 'workout_img_${workout.id}',
        child: Container(
          width: 155,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.network(
                  workout.imageUrl, height: 100, width: double.infinity, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 100, color: AppColors.neonLime.withOpacity(0.1),
                    child: const Icon(Icons.fitness_center_rounded, color: AppColors.neonLime, size: 32),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(workout.name,
                        maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.titleMedium(isDark).copyWith(fontSize: 13)),
                    const SizedBox(height: 6),
                    Row(children: [
                      const Icon(Icons.timer_outlined, size: 11, color: AppColors.neonLime),
                      const SizedBox(width: 3),
                      Text('${workout.durationMinutes}m',
                          style: const TextStyle(color: AppColors.neonLime, fontSize: 11, fontWeight: FontWeight.w600)),
                      const SizedBox(width: 8),
                      DifficultyBadge(difficulty: workout.difficulty),
                    ]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MembershipPreviewCard extends StatelessWidget {
  final bool isDark;
  const _MembershipPreviewCard({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final plan = DummyData.plans.firstWhere((p) => p.isPopular);
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/memberships'),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [plan.accentColor.withOpacity(0.12), plan.accentColor.withOpacity(0.04)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: plan.accentColor.withOpacity(0.3), width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(
                color: plan.accentColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(plan.icon, color: plan.accentColor, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Text(plan.title, style: AppTextStyles.titleLarge(isDark)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: plan.accentColor, borderRadius: BorderRadius.circular(6)),
                      child: const Text('POPULAR',
                          style: TextStyle(color: AppColors.darkBg, fontSize: 8,
                              fontWeight: FontWeight.w900, letterSpacing: 0.6)),
                    ),
                  ]),
                  const SizedBox(height: 4),
                  RichText(
                    text: TextSpan(children: [
                      TextSpan(
                          text: '${plan.price.toInt()}',
                          style: TextStyle(color: plan.accentColor, fontSize: 20, fontWeight: FontWeight.w900)),
                      TextSpan(text: ' / month', style: AppTextStyles.bodyMedium(isDark)),
                    ]),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded,
                size: 16, color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext),
          ],
        ),
      ),
    );
  }
}

class _TrainerAvatarChip extends StatelessWidget {
  final TrainerModel trainer;
  const _TrainerAvatarChip({required this.trainer});

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDark;
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/trainer-detail', arguments: trainer),
      child: Column(
        children: [
          Hero(
            tag: 'trainer_avatar_${trainer.id}',
            child: Container(
              width: 64, height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.neonLime.withOpacity(0.5), width: 2),
              ),
              child: ClipOval(
                child: Image.network(trainer.avatarUrl, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                        color: AppColors.neonLime.withOpacity(0.1),
                        child: const Icon(Icons.person_rounded, color: AppColors.neonLime))),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 68,
            child: Text(trainer.name.split(' ').first,
                textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: isDark ? AppColors.darkText : AppColors.lightText,
                    fontSize: 11, fontWeight: FontWeight.w600)),
          ),
          const SizedBox(height: 2),
          StarRating(rating: trainer.rating, size: 11),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  ██████  PART 3B — WORKOUT LIST SCREEN
// ═══════════════════════════════════════════════════════════
class WorkoutListScreen extends StatefulWidget {
  const WorkoutListScreen({super.key});
  @override
  State<WorkoutListScreen> createState() => _WorkoutListScreenState();
}

class _WorkoutListScreenState extends State<WorkoutListScreen> {
  WorkoutFilter _filter = WorkoutFilter();
  String _searchQuery = '';
  final TextEditingController _searchCtrl = TextEditingController();

  List<WorkoutModel> get _filtered {
    var list = DummyData.workouts.where((w) {
      if (_filter.category != null && _filter.category != 'All' && w.category != _filter.category) return false;
      if (_filter.difficulty != null && _filter.difficulty != 'All' && w.difficulty != _filter.difficulty) return false;
      if (_filter.maxDuration != null && w.durationMinutes > _filter.maxDuration!) return false;
      if (_searchQuery.isNotEmpty &&
          !w.name.toLowerCase().contains(_searchQuery.toLowerCase()) &&
          !w.category.toLowerCase().contains(_searchQuery.toLowerCase())) return false;
      return true;
    }).toList();
    switch (_filter.sortBy) {
      case 'duration': list.sort((a, b) => a.durationMinutes.compareTo(b.durationMinutes)); break;
      case 'calories': list.sort((a, b) => b.caloriesBurned.compareTo(a.caloriesBurned)); break;
      default:         list.sort((a, b) => a.name.compareTo(b.name));
    }
    return list;
  }

  @override
  void initState() {
    super.initState();
    themeProvider.addListener(_onTheme);
  }

  void _onTheme() => setState(() {});

  @override
  void dispose() {
    _searchCtrl.dispose();
    themeProvider.removeListener(_onTheme);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDark;
    final bg = isDark ? AppColors.darkBg : AppColors.lightBg;
    final results = _filtered;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back_rounded,
                        color: isDark ? AppColors.darkText : AppColors.lightText),
                  ),
                  const SizedBox(width: 16),
                  Text('Workout Plans', style: AppTextStyles.headlineMedium(isDark)),
                  const Spacer(),
                  const ThemeToggleButton(),
                ],
              ),
            ),
            // Search
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.lightCard,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                ),
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (v) => setState(() => _searchQuery = v),
                  style: TextStyle(color: isDark ? AppColors.darkText : AppColors.lightText, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Search workouts...',
                    hintStyle: TextStyle(color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext, fontSize: 14),
                    prefixIcon: Icon(Icons.search_rounded,
                        color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext, size: 20),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.close_rounded, size: 18,
                                color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext),
                            onPressed: () { _searchCtrl.clear(); setState(() => _searchQuery = ''); })
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),
            // Category chips
            SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                itemCount: DummyData.workoutCategories.length,
                itemBuilder: (ctx, i) {
                  final cat = DummyData.workoutCategories[i];
                  final active = (_filter.category ?? 'All') == cat;
                  return GestureDetector(
                    onTap: () => setState(() =>
                        _filter = _filter.copyWith(category: cat, clearCategory: cat == 'All')),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: active ? AppColors.neonLime : (isDark ? AppColors.darkCard : AppColors.lightCard),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: active ? AppColors.neonLime : (isDark ? AppColors.darkBorder : AppColors.lightBorder)),
                      ),
                      child: Text(cat,
                          style: TextStyle(
                              color: active ? AppColors.darkBg : (isDark ? AppColors.darkText : AppColors.lightText),
                              fontSize: 12, fontWeight: FontWeight.w700)),
                    ),
                  );
                },
              ),
            ),
            // Filters row
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: Row(
                children: [
                  Expanded(
                    child: _DropdownFilter(
                      isDark: isDark,
                      label: 'Difficulty',
                      value: _filter.difficulty ?? 'All',
                      items: DummyData.difficultyLevels,
                      onChanged: (v) => setState(() =>
                          _filter = _filter.copyWith(difficulty: v, clearDifficulty: v == 'All')),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _DropdownFilter(
                      isDark: isDark,
                      label: 'Sort by',
                      value: _filter.sortBy,
                      items: const ['name', 'duration', 'calories'],
                      onChanged: (v) => setState(() => _filter = _filter.copyWith(sortBy: v)),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
              child: Text('${results.length} workout${results.length != 1 ? 's' : ''} found',
                  style: AppTextStyles.labelSmall(isDark)),
            ),
            Expanded(
              child: results.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.search_off_rounded, size: 56,
                              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                          const SizedBox(height: 16),
                          Text('No workouts match your filters', style: AppTextStyles.bodyMedium(isDark)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      itemCount: results.length,
                      itemBuilder: (ctx, i) => AnimatedEntrance(
                        delay: Duration(milliseconds: i * 60),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: _WorkoutListTile(workout: results[i]),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DropdownFilter extends StatelessWidget {
  final bool isDark;
  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String> onChanged;
  const _DropdownFilter({required this.isDark, required this.label,
      required this.value, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          dropdownColor: isDark ? AppColors.darkCard : AppColors.lightCard,
          style: TextStyle(
              color: isDark ? AppColors.darkText : AppColors.lightText,
              fontSize: 12, fontWeight: FontWeight.w600),
          icon: Icon(Icons.keyboard_arrow_down_rounded, size: 18,
              color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (v) => onChanged(v!),
        ),
      ),
    );
  }
}

class _WorkoutListTile extends StatelessWidget {
  final WorkoutModel workout;
  const _WorkoutListTile({required this.workout});

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDark;
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/workout-detail', arguments: workout),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        child: Row(
          children: [
            Hero(
              tag: 'workout_img_${workout.id}',
              child: ClipRRect(
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                child: Image.network(workout.imageUrl,
                    width: 100, height: 100, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                        width: 100, height: 100, color: AppColors.neonLime.withOpacity(0.1),
                        child: const Icon(Icons.fitness_center_rounded, color: AppColors.neonLime, size: 32))),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      CategoryBadge(category: workout.category),
                      const SizedBox(width: 6),
                      DifficultyBadge(difficulty: workout.difficulty),
                    ]),
                    const SizedBox(height: 8),
                    Text(workout.name,
                        style: AppTextStyles.titleMedium(isDark),
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 6),
                    Row(children: [
                      const Icon(Icons.timer_outlined, size: 12, color: AppColors.neonLime),
                      const SizedBox(width: 4),
                      Text('${workout.durationMinutes} min',
                          style: const TextStyle(color: AppColors.neonLime, fontSize: 12, fontWeight: FontWeight.w600)),
                      const SizedBox(width: 12),
                      const Icon(Icons.local_fire_department_rounded, size: 12, color: AppColors.energyOrange),
                      const SizedBox(width: 4),
                      Text('${workout.caloriesBurned} kcal',
                          style: const TextStyle(color: AppColors.energyOrange, fontSize: 12, fontWeight: FontWeight.w600)),
                    ]),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Icon(Icons.arrow_forward_ios_rounded, size: 14,
                  color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  ██████  PART 3C — WORKOUT DETAIL SCREEN
// ═══════════════════════════════════════════════════════════
class WorkoutDetailScreen extends StatefulWidget {
  const WorkoutDetailScreen({super.key});
  @override
  State<WorkoutDetailScreen> createState() => _WorkoutDetailScreenState();
}

class _WorkoutDetailScreenState extends State<WorkoutDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _ctrl.forward();
    themeProvider.addListener(_onTheme);
  }

  void _onTheme() => setState(() {});

  @override
  void dispose() {
    _ctrl.dispose();
    themeProvider.removeListener(_onTheme);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final workout = ModalRoute.of(context)!.settings.arguments as WorkoutModel?;
    if (workout == null) return const Scaffold(body: Center(child: Text('Not found')));
    final isDark = themeProvider.isDark;
    final bg = isDark ? AppColors.darkBg : AppColors.lightBg;

    return Scaffold(
      backgroundColor: bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: bg,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.black.withOpacity(0.4), borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 20),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.black.withOpacity(0.4), borderRadius: BorderRadius.circular(12)),
                child: const ThemeToggleButton(),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'workout_img_${workout.id}',
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(workout.imageUrl, fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                            color: AppColors.neonLime.withOpacity(0.1),
                            child: const Icon(Icons.fitness_center_rounded, size: 60, color: AppColors.neonLime))),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, bg.withOpacity(0.9)],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        CategoryBadge(category: workout.category),
                        const SizedBox(width: 8),
                        DifficultyBadge(difficulty: workout.difficulty),
                      ]),
                      const SizedBox(height: 14),
                      Text(workout.name,
                          style: AppTextStyles.displayLarge(isDark).copyWith(fontSize: 28)),
                      const SizedBox(height: 16),
                      Row(children: [
                        StatChip(icon: Icons.timer_outlined, label: '${workout.durationMinutes} min', color: AppColors.neonLime),
                        const SizedBox(width: 8),
                        StatChip(icon: Icons.local_fire_department_rounded, label: '${workout.caloriesBurned} kcal', color: AppColors.energyOrange),
                      ]),
                      const SizedBox(height: 24),
                      Text('About', style: AppTextStyles.titleLarge(isDark)),
                      const SizedBox(height: 10),
                      Text(workout.description,
                          style: AppTextStyles.bodyMedium(isDark).copyWith(fontSize: 14, height: 1.7)),
                      const SizedBox(height: 24),
                      Text('Target Muscles', style: AppTextStyles.titleLarge(isDark)),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8, runSpacing: 8,
                        children: workout.targetMuscles
                            .map((m) => StatChip(icon: Icons.sports_gymnastics_rounded, label: m, color: AppColors.electricBlue))
                            .toList(),
                      ),
                      const SizedBox(height: 28),
                      Text('How To Do It', style: AppTextStyles.titleLarge(isDark)),
                      const SizedBox(height: 16),
                      ...workout.steps.asMap().entries.map((entry) {
                        final i = entry.key;
                        return AnimatedEntrance(
                          delay: Duration(milliseconds: 100 + i * 80),
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 30, height: 30,
                                  decoration: BoxDecoration(color: AppColors.neonLime, borderRadius: BorderRadius.circular(8)),
                                  child: Center(child: Text('${i + 1}',
                                      style: const TextStyle(color: AppColors.darkBg, fontSize: 13, fontWeight: FontWeight.w800))),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 5),
                                    child: Text(entry.value,
                                        style: AppTextStyles.bodyMedium(isDark).copyWith(fontSize: 14, height: 1.5)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: 32),
                      GradientButton(
                        label: 'Start Workout',
                        icon: Icons.play_arrow_rounded,
                        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Workout started! Give it your all.'))),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  ██████  PART 3D — MEMBERSHIP SCREEN
// ═══════════════════════════════════════════════════════════
class MembershipScreen extends StatefulWidget {
  const MembershipScreen({super.key});
  @override
  State<MembershipScreen> createState() => _MembershipScreenState();
}

class _MembershipScreenState extends State<MembershipScreen>
    with SingleTickerProviderStateMixin {
  String _cycle = 'Monthly';
  late AnimationController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _tabCtrl.forward();
    themeProvider.addListener(_onTheme);
  }

  void _onTheme() => setState(() {});

  @override
  void dispose() {
    _tabCtrl.dispose();
    themeProvider.removeListener(_onTheme);
    super.dispose();
  }

  List<MembershipPlanModel> get _visiblePlans =>
      DummyData.plans.where((p) => p.billingCycle == _cycle).toList();

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDark;
    final bg = isDark ? AppColors.darkBg : AppColors.lightBg;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back_rounded,
                        color: isDark ? AppColors.darkText : AppColors.lightText),
                  ),
                  const SizedBox(width: 16),
                  Text('Memberships', style: AppTextStyles.headlineMedium(isDark)),
                  const Spacer(),
                  const ThemeToggleButton(),
                ],
              ),
            ),
            AnimatedEntrance(
              delay: const Duration(milliseconds: 100),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Text('Choose the plan that fits your goals.',
                    style: AppTextStyles.bodyMedium(isDark)),
              ),
            ),
            // Billing toggle
            AnimatedEntrance(
              delay: const Duration(milliseconds: 160),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Container(
                  height: 46,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : AppColors.lightCard,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                  ),
                  child: Row(
                    children: ['Monthly', 'Yearly'].map((cycle) {
                      final active = _cycle == cycle;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () { setState(() => _cycle = cycle); _tabCtrl.reset(); _tabCtrl.forward(); },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            margin: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: active ? AppColors.neonLime : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(cycle,
                                      style: TextStyle(
                                          color: active ? AppColors.darkBg : (isDark ? AppColors.darkSubtext : AppColors.lightSubtext),
                                          fontSize: 13, fontWeight: FontWeight.w700)),
                                  if (cycle == 'Yearly') ...[
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                          color: active ? AppColors.darkBg : AppColors.neonLime,
                                          borderRadius: BorderRadius.circular(4)),
                                      child: Text('SAVE 20%',
                                          style: TextStyle(
                                              color: active ? AppColors.neonLime : AppColors.darkBg,
                                              fontSize: 7, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
                                    ),
                                  ]
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
                itemCount: _visiblePlans.length,
                itemBuilder: (ctx, i) => AnimatedEntrance(
                  delay: Duration(milliseconds: i * 100),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _MembershipCard(plan: _visiblePlans[i], isDark: isDark),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MembershipCard extends StatefulWidget {
  final MembershipPlanModel plan;
  final bool isDark;
  const _MembershipCard({required this.plan, required this.isDark});
  @override
  State<_MembershipCard> createState() => _MembershipCardState();
}

class _MembershipCardState extends State<_MembershipCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 120));
    _scale = Tween<double>(begin: 1.0, end: 0.97)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final plan = widget.plan;
    final isDark = widget.isDark;
    final accent = plan.accentColor;

    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); _showSelectDialog(context, plan); },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
                color: plan.isPopular ? accent : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                width: plan.isPopular ? 2 : 1),
            boxShadow: plan.isPopular
                ? [BoxShadow(color: accent.withOpacity(0.15), blurRadius: 20, offset: const Offset(0, 8))]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(
                        color: accent.withOpacity(0.12), borderRadius: BorderRadius.circular(13)),
                    child: Icon(plan.icon, color: accent, size: 26),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Text(plan.title, style: AppTextStyles.titleLarge(isDark)),
                          if (plan.isPopular) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(6)),
                              child: const Text('MOST POPULAR',
                                  style: TextStyle(color: AppColors.darkBg, fontSize: 8,
                                      fontWeight: FontWeight.w900, letterSpacing: 0.5)),
                            ),
                          ],
                        ]),
                        const SizedBox(height: 4),
                        Text(plan.billingCycle, style: AppTextStyles.labelSmall(isDark)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: plan.price),
                duration: const Duration(milliseconds: 600),
                builder: (_, val, __) => RichText(
                  text: TextSpan(children: [
                    TextSpan(text: '\u20B9', style: TextStyle(color: accent, fontSize: 20, fontWeight: FontWeight.w700)),
                    TextSpan(
                        text: val.toInt().toString(),
                        style: TextStyle(
                            color: isDark ? AppColors.darkText : AppColors.lightText,
                            fontSize: 36, fontWeight: FontWeight.w900, letterSpacing: -1)),
                    TextSpan(text: plan.billingCycle == 'Yearly' ? ' / year' : ' / month',
                        style: AppTextStyles.bodyMedium(isDark)),
                  ]),
                ),
              ),
              if (plan.billingCycle == 'Yearly') ...[
                const SizedBox(height: 4),
                Text('\u20B9${plan.monthlyEquivalent.toStringAsFixed(0)}/mo \u00B7 Save 20% vs monthly',
                    style: TextStyle(color: accent, fontSize: 12, fontWeight: FontWeight.w600)),
              ],
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 18),
                child: Divider(color: isDark ? AppColors.darkBorder : AppColors.lightBorder, height: 1),
              ),
              ...plan.features.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(children: [
                  Container(
                    width: 20, height: 20,
                    decoration: BoxDecoration(color: accent.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                    child: Icon(Icons.check_rounded, size: 13, color: accent),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(f, style: AppTextStyles.bodyMedium(isDark).copyWith(fontSize: 13))),
                ]),
              )),
              const SizedBox(height: 18),
              GradientButton(
                label: 'Choose ${plan.title}',
                onTap: () => _showSelectDialog(context, plan),
                overrideColor: accent,
                icon: Icons.arrow_forward_rounded,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSelectDialog(BuildContext context, MembershipPlanModel plan) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: themeProvider.isDark ? AppColors.darkSurface : AppColors.lightSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Confirm Plan', style: AppTextStyles.titleLarge(themeProvider.isDark)),
        content: Text(
            'Subscribe to ${plan.title} for \u20B9${plan.price.toInt()}/${plan.billingCycle == 'Yearly' ? 'year' : 'month'}?',
            style: AppTextStyles.bodyMedium(themeProvider.isDark)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: TextStyle(color: themeProvider.isDark ? AppColors.darkSubtext : AppColors.lightSubtext))),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text('${plan.title} plan activated!'),
                  backgroundColor: AppColors.neonLime));
            },
            child: const Text('Confirm', style: TextStyle(color: AppColors.neonLime, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  ██████  PART 3E — TRAINER LIST SCREEN
// ═══════════════════════════════════════════════════════════
class TrainerListScreen extends StatefulWidget {
  const TrainerListScreen({super.key});
  @override
  State<TrainerListScreen> createState() => _TrainerListScreenState();
}

class _TrainerListScreenState extends State<TrainerListScreen> {
  @override
  void initState() { super.initState(); themeProvider.addListener(_onTheme); }
  void _onTheme() => setState(() {});
  @override
  void dispose() { themeProvider.removeListener(_onTheme); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDark;
    final bg = isDark ? AppColors.darkBg : AppColors.lightBg;
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back_rounded,
                        color: isDark ? AppColors.darkText : AppColors.lightText),
                  ),
                  const SizedBox(width: 16),
                  Text('Our Trainers', style: AppTextStyles.headlineMedium(isDark)),
                  const Spacer(),
                  const ThemeToggleButton(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Text('${DummyData.trainers.length} certified coaches ready for you',
                  style: AppTextStyles.bodyMedium(isDark)),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
                itemCount: DummyData.trainers.length,
                itemBuilder: (ctx, i) => AnimatedEntrance(
                  delay: Duration(milliseconds: i * 80),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _TrainerListCard(trainer: DummyData.trainers[i]),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrainerListCard extends StatelessWidget {
  final TrainerModel trainer;
  const _TrainerListCard({required this.trainer});

  @override
  Widget build(BuildContext context) {
    final isDark = themeProvider.isDark;
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/trainer-detail', arguments: trainer),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        child: Row(
          children: [
            Hero(
              tag: 'trainer_avatar_${trainer.id}',
              child: Container(
                width: 70, height: 70,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.neonLime.withOpacity(0.5), width: 2)),
                child: ClipOval(
                  child: Image.network(trainer.avatarUrl, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                          color: AppColors.neonLime.withOpacity(0.1),
                          child: const Icon(Icons.person_rounded, color: AppColors.neonLime, size: 32))),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(trainer.name, style: AppTextStyles.titleMedium(isDark)),
                  const SizedBox(height: 3),
                  Text(trainer.specialty,
                      style: AppTextStyles.bodyMedium(isDark).copyWith(fontSize: 12),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Row(children: [
                    StarRating(rating: trainer.rating),
                    const SizedBox(width: 12),
                    Icon(Icons.work_outline_rounded, size: 12,
                        color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext),
                    const SizedBox(width: 4),
                    Text('${trainer.experienceYears}y exp', style: AppTextStyles.labelSmall(isDark)),
                    const SizedBox(width: 12),
                    Icon(Icons.people_outline_rounded, size: 12,
                        color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext),
                    const SizedBox(width: 4),
                    Text('${trainer.clientCount}', style: AppTextStyles.labelSmall(isDark)),
                  ]),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 14,
                color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  ██████  PART 3F — TRAINER DETAIL SCREEN
// ═══════════════════════════════════════════════════════════
class TrainerDetailScreen extends StatefulWidget {
  const TrainerDetailScreen({super.key});
  @override
  State<TrainerDetailScreen> createState() => _TrainerDetailScreenState();
}

class _TrainerDetailScreenState extends State<TrainerDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _ctrl.forward();
    themeProvider.addListener(_onTheme);
  }

  void _onTheme() => setState(() {});

  @override
  void dispose() { _ctrl.dispose(); themeProvider.removeListener(_onTheme); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final trainer = ModalRoute.of(context)!.settings.arguments as TrainerModel?;
    if (trainer == null) return const Scaffold(body: Center(child: Text('Not found')));
    final isDark = themeProvider.isDark;
    final bg = isDark ? AppColors.darkBg : AppColors.lightBg;

    return Scaffold(
      backgroundColor: bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: bg,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.black.withOpacity(0.4), borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 20),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.black.withOpacity(0.4), borderRadius: BorderRadius.circular(12)),
                child: const ThemeToggleButton(),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft, end: Alignment.bottomRight,
                        colors: [AppColors.neonLime.withOpacity(0.08), AppColors.darkBg],
                      ),
                    ),
                  ),
                  Positioned(
                    right: -40, top: -40,
                    child: Container(
                      width: 220, height: 220,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(colors: [AppColors.neonLime.withOpacity(0.1), Colors.transparent]),
                      ),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 60),
                        Hero(
                          tag: 'trainer_avatar_${trainer.id}',
                          child: Container(
                            width: 110, height: 110,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.neonLime, width: 3),
                              boxShadow: [BoxShadow(color: AppColors.neonLime.withOpacity(0.3), blurRadius: 24, spreadRadius: 2)],
                            ),
                            child: ClipOval(
                              child: Image.network(trainer.avatarUrl, fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                      color: AppColors.neonLime.withOpacity(0.1),
                                      child: const Icon(Icons.person_rounded, color: AppColors.neonLime, size: 50))),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Column(
                          children: [
                            Text(trainer.name,
                                style: AppTextStyles.displayLarge(isDark).copyWith(fontSize: 26)),
                            const SizedBox(height: 6),
                            Text(trainer.specialty,
                                style: const TextStyle(color: AppColors.neonLime, fontSize: 14, fontWeight: FontWeight.w600)),
                            const SizedBox(height: 10),
                            StarRating(rating: trainer.rating, size: 16),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(children: [
                        Expanded(child: _TrainerStatBox(isDark: isDark, icon: Icons.workspace_premium_rounded,
                            value: '${trainer.experienceYears}+', label: 'Years Exp', color: AppColors.neonLime)),
                        const SizedBox(width: 10),
                        Expanded(child: _TrainerStatBox(isDark: isDark, icon: Icons.people_alt_rounded,
                            value: '${trainer.clientCount}', label: 'Clients', color: AppColors.energyOrange)),
                        const SizedBox(width: 10),
                        Expanded(child: _TrainerStatBox(isDark: isDark, icon: Icons.verified_rounded,
                            value: '${trainer.certifications.length}', label: 'Certs', color: AppColors.electricBlue)),
                      ]),
                      const SizedBox(height: 28),
                      Text('About', style: AppTextStyles.titleLarge(isDark)),
                      const SizedBox(height: 10),
                      Text(trainer.bio,
                          style: AppTextStyles.bodyMedium(isDark).copyWith(fontSize: 14, height: 1.7)),
                      const SizedBox(height: 28),
                      Text('Certifications', style: AppTextStyles.titleLarge(isDark)),
                      const SizedBox(height: 12),
                      ...trainer.certifications.map((cert) => AnimatedEntrance(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(children: [
                            Container(
                              width: 32, height: 32,
                              decoration: BoxDecoration(
                                  color: AppColors.neonLime.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                              child: const Icon(Icons.verified_rounded, color: AppColors.neonLime, size: 18),
                            ),
                            const SizedBox(width: 12),
                            Text(cert, style: AppTextStyles.titleMedium(isDark)),
                          ]),
                        ),
                      )),
                      const SizedBox(height: 28),
                      Text('Available Days', style: AppTextStyles.titleLarge(isDark)),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8, runSpacing: 8,
                        children: trainer.availableDays.map((day) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppColors.neonLime.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.neonLime.withOpacity(0.3)),
                          ),
                          child: Text(day,
                              style: const TextStyle(color: AppColors.neonLime, fontSize: 13, fontWeight: FontWeight.w700)),
                        )).toList(),
                      ),
                      const SizedBox(height: 36),
                      GradientButton(
                        label: 'Book a Session',
                        icon: Icons.calendar_today_rounded,
                        onTap: () => showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            title: Text('Session Booked!', style: AppTextStyles.titleLarge(isDark)),
                            content: Text(
                                'Your session with ${trainer.name} has been requested. They will confirm within 24 hours.',
                                style: AppTextStyles.bodyMedium(isDark)),
                            actions: [
                              TextButton(onPressed: () => Navigator.pop(context),
                                  child: const Text('Done', style: TextStyle(color: AppColors.neonLime, fontWeight: FontWeight.w700))),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      GradientButton(
                        label: 'Send Message',
                        icon: Icons.chat_bubble_outline_rounded,
                        isOutlined: true,
                        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Message sent to ${trainer.name}!'))),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrainerStatBox extends StatelessWidget {
  final bool isDark;
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _TrainerStatBox({
    required this.isDark, required this.icon,
    required this.value, required this.label, required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(
              color: isDark ? AppColors.darkText : AppColors.lightText,
              fontSize: 20, fontWeight: FontWeight.w900)),
          const SizedBox(height: 3),
          Text(label, style: TextStyle(
              color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
              fontSize: 10, fontWeight: FontWeight.w600, letterSpacing: 0.3)),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  END OF FILE — GymForge v1.0 — All Screens Complete
// ═══════════════════════════════════════════════════════════