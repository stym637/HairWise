import 'package:material_ui/material_ui.dart';
import '../constants/app_images.dart';

class AssessmentRecord {
  final String title;
  final String dateLabel;
  final String summary;
  final String patternTitle;
  final int confidencePercent;
  final String imageUrl;

  const AssessmentRecord({
    required this.title,
    required this.dateLabel,
    required this.summary,
    required this.patternTitle,
    required this.confidencePercent,
    required this.imageUrl,
  });
}

class HairProduct {
  final String id;
  final String category;
  final String title;
  final String brand;
  final String price;
  final String description;
  final String imageUrl;

  const HairProduct({
    required this.id,
    required this.category,
    required this.title,
    required this.brand,
    required this.price,
    required this.description,
    required this.imageUrl,
  });
}

class ExpertProfile {
  final String id;
  final String name;
  final String credentials;
  final String fee;
  final String bio;
  final String nextSlot;
  final String imageUrl;
  final bool isPrimaryCta;

  const ExpertProfile({
    required this.id,
    required this.name,
    required this.credentials,
    required this.fee,
    required this.bio,
    required this.nextSlot,
    required this.imageUrl,
    this.isPrimaryCta = false,
  });
}

class AppointmentBooking {
  final String expertName;
  final String mode;
  final String dateLabel;
  final String timeLabel;
  final String status;

  const AppointmentBooking({
    required this.expertName,
    required this.mode,
    required this.dateLabel,
    required this.timeLabel,
    required this.status,
  });
}

class ChatMessage {
  final String text;
  final bool isUser;

  const ChatMessage({required this.text, required this.isUser});
}

class AppNotificationItem {
  final String title;
  final String timeAgo;
  final String body;
  final IconData icon;
  final bool isHighlighted;

  const AppNotificationItem({
    required this.title,
    required this.timeAgo,
    required this.body,
    required this.icon,
    this.isHighlighted = false,
  });
}

class HairWiseState extends ChangeNotifier {
  // Auth & Phone
  String countryCode = '+91';
  String phoneNumber = '98765 43210';
  bool acceptedTerms = true;

  // Profile Setup
  String fullName = 'Satyam';
  int age = 24;
  String gender = 'Male';
  String location = 'Bengaluru, India';

  double sleepHours = 7;
  String stressLevel = 'Moderate';
  String dietPattern = 'Balanced';
  String waterIntake = '2–3 Litres';
  String exerciseFrequency = '2–3x / wk';

  String hairType = 'Straight';
  String hairTexture = 'Fine / Thin';
  String hairLength = 'Medium';
  String currentRoutine = 'Mild shampoo 3x/week, occasional coconut oil';

  // Questionnaire
  String primaryConcern = 'Hair thinning';
  String concernDuration = '3–6 months';
  String hairFallFrequency = 'Noticeable daily shedding (50–100 strands)';
  bool scalpItching = false;
  String dandruffLevel = 'Mild';
  String familyHistory = 'Yes';
  String washFrequency = '3x / week';
  String priorSpecialistVisit = 'No, first time';

  // Captured / Preview image path (if picked from device)
  String? capturedLocalImagePath;

  // Progress & Assessments
  final List<AssessmentRecord> assessments = [
    const AssessmentRecord(
      title: 'Crown Check #3',
      dateLabel: '04 Dec 2026',
      summary: 'Mild crown thinning • Calm scalp surface',
      patternTitle: 'Mild Crown Thinning Pattern',
      confidencePercent: 84,
      imageUrl: AppImages.scalpSampleAfter,
    ),
    const AssessmentRecord(
      title: 'Crown Check #2',
      dateLabel: '28 Oct 2026',
      summary: 'Routine consistency improved • Mild dryness',
      patternTitle: 'Mild Crown Thinning Pattern',
      confidencePercent: 81,
      imageUrl: AppImages.scalpSampleAfter,
    ),
    const AssessmentRecord(
      title: 'Baseline Check #1',
      dateLabel: '15 Sep 2026',
      summary: 'Initial baseline captured',
      patternTitle: 'Baseline Scalp Snapshot',
      confidencePercent: 79,
      imageUrl: AppImages.scalpSampleBefore,
    ),
  ];

  String personalNotes =
      'Switched to lukewarm water and started evening serum 3 weeks ago.';

  // Products
  final List<HairProduct> products = const [
    HairProduct(
      id: 'follicare_serum',
      category: 'Hair Serums',
      title: 'FolliCare Peptide Serum',
      brand: 'FolliCare Labs',
      price: '₹799',
      description:
          'Lightweight botanical peptide serum formulated to support scalp nourishment and crown density.',
      imageUrl: AppImages.productSerum,
    ),
    HairProduct(
      id: 'pureroot_shampoo',
      category: 'Shampoos',
      title: 'PureRoot Gentle Cleanser',
      brand: 'PureRoot Naturals',
      price: '₹549',
      description:
          'Sulphate-free botanical cleanser that gently removes buildup while keeping the scalp hydrated.',
      imageUrl: AppImages.productShampoo,
    ),
    HairProduct(
      id: 'botanical_oil',
      category: 'Hair Oils',
      title: 'Rosemary & Bhringraj Oil',
      brand: 'VedaRoots',
      price: '₹499',
      description:
          'Cold-pressed botanical scalp oil designed for relaxing Sunday massage and moisture retention.',
      imageUrl: AppImages.onboardingScan,
    ),
    HairProduct(
      id: 'biotin_support',
      category: 'Supplements',
      title: 'Daily Hair Nutrition Complex',
      brand: 'HairWise Care',
      price: '₹699',
      description:
          'Balanced zinc, biotin, and iron-friendly supportive blend to complement whole-food meals.',
      imageUrl: AppImages.productSerum,
    ),
  ];

  final Set<String> favouriteProductIds = {'follicare_serum'};
  final Set<String> bagProductIds = {};

  // Consultation
  final List<ExpertProfile> experts = const [
    ExpertProfile(
      id: 'ananya',
      name: 'Dr. Ananya Verma',
      credentials: 'MD Dermatology • 8 yrs exp (Sample)',
      fee: '₹499',
      bio:
          'Focuses on early-stage thinning, scalp barrier health, and nutrition-led care plans.',
      nextSlot: 'Today, 5:00 PM',
      imageUrl: AppImages.doctorAnanya,
      isPrimaryCta: true,
    ),
    ExpertProfile(
      id: 'rohan',
      name: 'Dr. Rohan Mehta',
      credentials: 'Trichology Specialist • 10 yrs exp (Sample)',
      fee: '₹599',
      bio:
          'Specialises in pattern hair loss guidance and long-term density tracking.',
      nextSlot: 'Tomorrow, 11:30 AM',
      imageUrl: AppImages.doctorRohan,
    ),
  ];

  final List<AppointmentBooking> bookings = [
    const AppointmentBooking(
      expertName: 'Dr. Ananya Verma',
      mode: 'Video Consultation',
      dateLabel: '05 Dec 2026',
      timeLabel: '05:00 PM',
      status: 'Confirmed',
    ),
  ];

  // Assistant Chat & Notifications
  final List<ChatMessage> chatMessages = [
    const ChatMessage(
      text:
          'Hi Satyam! Based on your recent crown check, how can I help with your hair-care routine today?',
      isUser: false,
    ),
    const ChatMessage(
      text: 'How frequently should I wash my hair?',
      isUser: true,
    ),
    const ChatMessage(
      text:
          'For mild dryness and early thinning, washing 3 times a week with a gentle, sulphate-free cleanser helps keep the scalp balanced without stripping natural oils.',
      isUser: false,
    ),
  ];

  final List<AppNotificationItem> notifications = [
    const AppNotificationItem(
      title: 'Assessment Reminder',
      timeAgo: '2h ago',
      body: 'Your next scalp progress check is coming up in 14 days.',
      icon: Icons.photo_camera_outlined,
      isHighlighted: true,
    ),
    const AppNotificationItem(
      title: 'Evening Routine',
      timeAgo: 'Yesterday',
      body: 'Time for your 3-minute evening scalp massage.',
      icon: Icons.bedtime_outlined,
    ),
    const AppNotificationItem(
      title: 'Appointment Update',
      timeAgo: '02 Dec',
      body: 'Your video consultation with Dr. Ananya Verma is confirmed.',
      icon: Icons.event_available_outlined,
    ),
  ];

  // Settings
  bool remindersEnabled = true;

  // Mutators
  void setPhone(String code, String number) {
    countryCode = code;
    phoneNumber = number;
    notifyListeners();
  }

  void setAcceptedTerms(bool value) {
    acceptedTerms = value;
    notifyListeners();
  }

  void updateProfile({
    String? name,
    int? userAge,
    String? userGender,
    String? userLocation,
    double? sleep,
    String? stress,
    String? diet,
    String? water,
    String? exercise,
    String? type,
    String? texture,
    String? length,
    String? routine,
  }) {
    if (name != null) fullName = name;
    if (userAge != null) age = userAge;
    if (userGender != null) gender = userGender;
    if (userLocation != null) location = userLocation;
    if (sleep != null) sleepHours = sleep;
    if (stress != null) stressLevel = stress;
    if (diet != null) dietPattern = diet;
    if (water != null) waterIntake = water;
    if (exercise != null) exerciseFrequency = exercise;
    if (type != null) hairType = type;
    if (texture != null) hairTexture = texture;
    if (length != null) hairLength = length;
    if (routine != null) currentRoutine = routine;
    notifyListeners();
  }

  void updateQuestionnaire({
    String? concern,
    String? duration,
    String? frequency,
    bool? itching,
    String? dandruff,
    String? family,
    String? wash,
    String? specialist,
  }) {
    if (concern != null) primaryConcern = concern;
    if (duration != null) concernDuration = duration;
    if (frequency != null) hairFallFrequency = frequency;
    if (itching != null) scalpItching = itching;
    if (dandruff != null) dandruffLevel = dandruff;
    if (family != null) familyHistory = family;
    if (wash != null) washFrequency = wash;
    if (specialist != null) priorSpecialistVisit = specialist;
    notifyListeners();
  }

  void setCapturedLocalImage(String? path) {
    capturedLocalImagePath = path;
    notifyListeners();
  }

  void saveNewAssessment() {
    final nextNum = assessments.length + 1;
    assessments.insert(
      0,
      AssessmentRecord(
        title: 'Crown Check #$nextNum',
        dateLabel: '04 Dec 2026',
        summary: 'Mild crown thinning • Calm scalp surface',
        patternTitle: 'Mild Crown Thinning Pattern',
        confidencePercent: 84,
        imageUrl: AppImages.scalpSampleAfter,
      ),
    );
    notifyListeners();
  }

  void updatePersonalNotes(String notes) {
    personalNotes = notes;
    notifyListeners();
  }

  void toggleFavourite(String productId) {
    if (favouriteProductIds.contains(productId)) {
      favouriteProductIds.remove(productId);
    } else {
      favouriteProductIds.add(productId);
    }
    notifyListeners();
  }

  void toggleBag(String productId) {
    if (bagProductIds.contains(productId)) {
      bagProductIds.remove(productId);
    } else {
      bagProductIds.add(productId);
    }
    notifyListeners();
  }

  void bookAppointment({
    required String expertName,
    required String dateLabel,
    required String timeLabel,
  }) {
    bookings.insert(
      0,
      AppointmentBooking(
        expertName: expertName,
        mode: 'Video Consultation',
        dateLabel: '$dateLabel 2026',
        timeLabel: timeLabel,
        status: 'Confirmed',
      ),
    );
    notifications.insert(
      0,
      AppNotificationItem(
        title: 'Booking Confirmed',
        timeAgo: 'Just now',
        body:
            'Video consultation with $expertName on $dateLabel at $timeLabel.',
        icon: Icons.event_available_outlined,
        isHighlighted: true,
      ),
    );
    notifyListeners();
  }

  void sendAssistantMessage(String message) {
    final trimmed = message.trim();
    if (trimmed.isEmpty) return;
    chatMessages.add(ChatMessage(text: trimmed, isUser: true));

    final lower = trimmed.toLowerCase();
    String reply;
    if (lower.contains('thin')) {
      reply =
          'Hair thinning can be influenced by genetics (family history: $familyHistory), stress ($stressLevel), sleep (${sleepHours.round()} hrs/night), and scalp care consistency. Pairing your $washFrequency gentle wash with evening peptide massage and balanced iron/protein intake supports healthier density over time.';
    } else if (lower.contains('habit') || lower.contains('scalp')) {
      reply =
          'Key habits for calm scalp health: rinse with lukewarm water instead of hot water, aim for $waterIntake daily hydration, massage your scalp gently for 3 minutes in the evening, and avoid harsh sulfates.';
    } else if (lower.contains('oil') || lower.contains('serum')) {
      reply =
          'Apply 1 ml of a lightweight peptide serum to the crown area at night on a clean, dry scalp, and reserve heavier oil massages for weekly wash days.';
    } else {
      reply =
          'Based on your profile ($hairType hair, concern: $primaryConcern for $concernDuration), staying consistent with your $washFrequency wash schedule and 14-day progress scans will give you clear trend tracking. Ask a specialist in the Consult tab anytime for medical advice.';
    }
    chatMessages.add(ChatMessage(text: reply, isUser: false));
    notifyListeners();
  }

  void setRemindersEnabled(bool enabled) {
    remindersEnabled = enabled;
    notifyListeners();
  }
}

class HairWiseScope extends InheritedNotifier<HairWiseState> {
  const HairWiseScope({
    super.key,
    required HairWiseState state,
    required super.child,
  }) : super(notifier: state);

  static HairWiseState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<HairWiseScope>();
    assert(scope != null, 'HairWiseScope not found in widget tree');
    return scope!.notifier!;
  }
}
