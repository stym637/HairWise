class UserProfile {
  final int id;
  final String countryCode;
  final String mobileNumber;
  final String fullName;
  final int age;
  final String gender;
  final String location;
  final String avatarUrl;
  final bool remindersEnabled;

  // Lifestyle
  final int sleepHours;
  final String stressLevel;
  final String dietPattern;
  final String waterIntake;
  final String exerciseFrequency;

  // Hair profile
  final String hairType;
  final String texture;
  final String length;
  final String currentRoutine;

  const UserProfile({
    this.id = 1,
    this.countryCode = '+977',
    this.mobileNumber = '98412 34567',
    this.fullName = 'Satyam',
    this.age = 24,
    this.gender = 'Male',
    this.location = 'Bengaluru, India',
    this.avatarUrl = '',
    this.remindersEnabled = true,
    this.sleepHours = 7,
    this.stressLevel = 'Moderate',
    this.dietPattern = 'Balanced',
    this.waterIntake = '2-3 Litres',
    this.exerciseFrequency = '2-3x / wk',
    this.hairType = 'Straight',
    this.texture = 'Fine / Thin',
    this.length = 'Short',
    this.currentRoutine = 'Mild shampoo 3x/week, occasional coconut oil',
  });

  UserProfile copyWith({
    int? id,
    String? countryCode,
    String? mobileNumber,
    String? fullName,
    int? age,
    String? gender,
    String? location,
    String? avatarUrl,
    bool? remindersEnabled,
    int? sleepHours,
    String? stressLevel,
    String? dietPattern,
    String? waterIntake,
    String? exerciseFrequency,
    String? hairType,
    String? texture,
    String? length,
    String? currentRoutine,
  }) {
    return UserProfile(
      id: id ?? this.id,
      countryCode: countryCode ?? this.countryCode,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      fullName: fullName ?? this.fullName,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      location: location ?? this.location,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      remindersEnabled: remindersEnabled ?? this.remindersEnabled,
      sleepHours: sleepHours ?? this.sleepHours,
      stressLevel: stressLevel ?? this.stressLevel,
      dietPattern: dietPattern ?? this.dietPattern,
      waterIntake: waterIntake ?? this.waterIntake,
      exerciseFrequency: exerciseFrequency ?? this.exerciseFrequency,
      hairType: hairType ?? this.hairType,
      texture: texture ?? this.texture,
      length: length ?? this.length,
      currentRoutine: currentRoutine ?? this.currentRoutine,
    );
  }

  Map<String, dynamic> toProfileUpdateJson() => {
        'full_name': fullName,
        'age': age,
        'gender': gender,
        'location': location,
        'reminders_enabled': remindersEnabled,
        'lifestyle': {
          'sleep_hours': sleepHours,
          'stress_level': stressLevel,
          'diet_pattern': dietPattern,
          'water_intake': waterIntake,
          'exercise_frequency': exerciseFrequency,
        },
        'hair_profile': {
          'hair_type': hairType,
          'texture': texture,
          'length': length,
          'current_routine': currentRoutine,
        },
      };

  factory UserProfile.fromProfileJson(
    Map<String, dynamic> json, {
    String fallbackAvatarUrl = '',
  }) {
    final user = (json['user'] as Map<String, dynamic>?) ?? const {};
    final lifestyle = (json['lifestyle'] as Map<String, dynamic>?) ?? const {};
    final hair = (json['hair_profile'] as Map<String, dynamic>?) ?? const {};
    final avatar = (user['avatar_url'] ?? '').toString();
    final fullName = (user['full_name'] ?? '').toString();
    return UserProfile(
      id: (user['id'] as num?)?.toInt() ?? 1,
      countryCode: (user['country_code'] ?? '+977').toString(),
      mobileNumber: (user['mobile_number'] ?? '').toString(),
      fullName: fullName.isNotEmpty ? fullName : 'Satyam',
      age: (user['age'] as num?)?.toInt() ?? 24,
      gender: (user['gender'] ?? 'Male').toString(),
      location: (user['location'] ?? 'Bengaluru, India').toString(),
      avatarUrl: avatar.isNotEmpty ? avatar : fallbackAvatarUrl,
      remindersEnabled: user['reminders_enabled'] != false,
      sleepHours: (lifestyle['sleep_hours'] as num?)?.toInt() ?? 7,
      stressLevel: (lifestyle['stress_level'] ?? 'Moderate').toString(),
      dietPattern: (lifestyle['diet_pattern'] ?? 'Balanced').toString(),
      waterIntake: (lifestyle['water_intake'] ?? '2-3 Litres').toString(),
      exerciseFrequency: (lifestyle['exercise_frequency'] ?? '2-3x / wk').toString(),
      hairType: (hair['hair_type'] ?? 'Straight').toString(),
      texture: (hair['texture'] ?? 'Medium').toString(),
      length: (hair['length'] ?? 'Short').toString(),
      currentRoutine: (hair['current_routine'] ?? '').toString(),
    );
  }
}

class QuestionnaireAnswers {
  final String primaryConcern;
  final String duration;
  final String hairFallFrequency;
  final bool scalpItching;
  final String dandruffDryness;
  final String familyHistory;
  final String washFrequency;
  final String priorSpecialist;

  const QuestionnaireAnswers({
    this.primaryConcern = 'Hair thinning',
    this.duration = '3–6 months',
    this.hairFallFrequency = 'Noticeable daily shedding (50–100 strands)',
    this.scalpItching = false,
    this.dandruffDryness = 'Mild',
    this.familyHistory = 'Yes',
    this.washFrequency = '3x / week',
    this.priorSpecialist = 'No, first time',
  });

  QuestionnaireAnswers copyWith({
    String? primaryConcern,
    String? duration,
    String? hairFallFrequency,
    bool? scalpItching,
    String? dandruffDryness,
    String? familyHistory,
    String? washFrequency,
    String? priorSpecialist,
  }) {
    return QuestionnaireAnswers(
      primaryConcern: primaryConcern ?? this.primaryConcern,
      duration: duration ?? this.duration,
      hairFallFrequency: hairFallFrequency ?? this.hairFallFrequency,
      scalpItching: scalpItching ?? this.scalpItching,
      dandruffDryness: dandruffDryness ?? this.dandruffDryness,
      familyHistory: familyHistory ?? this.familyHistory,
      washFrequency: washFrequency ?? this.washFrequency,
      priorSpecialist: priorSpecialist ?? this.priorSpecialist,
    );
  }

  Map<String, dynamic> toJson() => {
        'primary_concern': primaryConcern,
        'duration': duration,
        'hair_fall_frequency': hairFallFrequency,
        'scalp_itching': scalpItching,
        'dandruff_dryness': dandruffDryness,
        'family_history': familyHistory,
        'wash_frequency': washFrequency,
        'prior_specialist': priorSpecialist,
      };

  factory QuestionnaireAnswers.fromJson(Map<String, dynamic> json) =>
      QuestionnaireAnswers(
        primaryConcern: (json['primary_concern'] ?? 'Hair thinning').toString(),
        duration: (json['duration'] ?? '3–6 months').toString(),
        hairFallFrequency: (json['hair_fall_frequency'] ??
                'Noticeable daily shedding (50–100 strands)')
            .toString(),
        scalpItching: json['scalp_itching'] == true,
        dandruffDryness: (json['dandruff_dryness'] ?? 'Mild').toString(),
        familyHistory: (json['family_history'] ?? 'Yes').toString(),
        washFrequency: (json['wash_frequency'] ?? '3x / week').toString(),
        priorSpecialist: (json['prior_specialist'] ?? 'No, first time').toString(),
      );
}

class HairAssessment {
  final int id;
  final String title;
  final String dateLabel;
  final String imageUrl;
  final String patternLabel;
  final int confidencePct;
  final String summary;
  final List<String> observations;
  final String subtitle;

  const HairAssessment({
    required this.id,
    required this.title,
    required this.dateLabel,
    required this.imageUrl,
    required this.patternLabel,
    required this.confidencePct,
    required this.summary,
    required this.observations,
    required this.subtitle,
  });

  factory HairAssessment.fromJson(
    Map<String, dynamic> json, {
    String Function(String)? resolveUrl,
  }) {
    final assessedAt = (json['assessed_at'] ?? '').toString();
    final datePart = assessedAt.length >= 10 ? assessedAt.substring(0, 10) : '04 Dec 2026';
    final rawUrl = (json['image_url'] ?? '').toString();
    final resolvedUrl = resolveUrl != null ? resolveUrl(rawUrl) : rawUrl;
    final obs = (json['observations'] as List<dynamic>? ?? const [])
        .map((e) => e.toString())
        .toList();
    return HairAssessment(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: (json['title'] ?? 'Crown Check').toString(),
      dateLabel: datePart,
      imageUrl: resolvedUrl,
      patternLabel: (json['pattern_label'] ?? '').toString(),
      confidencePct: (json['confidence_pct'] as num?)?.toInt() ?? 84,
      summary: (json['summary'] ?? '').toString(),
      observations: obs,
      subtitle: obs.isNotEmpty ? obs.first : (json['pattern_label'] ?? '').toString(),
    );
  }
}

class CareRoutine {
  final String title;
  final String subtitle;
  final String detail;

  const CareRoutine({
    required this.title,
    required this.subtitle,
    required this.detail,
  });

  factory CareRoutine.fromJson(Map<String, dynamic> json) => CareRoutine(
        title: (json['title'] ?? '').toString(),
        subtitle: (json['subtitle'] ?? '').toString(),
        detail: (json['detail'] ?? '').toString(),
      );
}

class HairProduct {
  final int id;
  final String name;
  final String brand;
  final String category;
  final int priceInr;
  final String description;
  final String imageUrl;
  final bool isFavorite;

  const HairProduct({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.priceInr,
    required this.description,
    required this.imageUrl,
    this.isFavorite = false,
  });

  HairProduct copyWith({bool? isFavorite}) => HairProduct(
        id: id,
        name: name,
        brand: brand,
        category: category,
        priceInr: priceInr,
        description: description,
        imageUrl: imageUrl,
        isFavorite: isFavorite ?? this.isFavorite,
      );

  factory HairProduct.fromJson(Map<String, dynamic> json) => HairProduct(
        id: (json['id'] as num).toInt(),
        name: (json['name'] ?? '').toString(),
        brand: (json['brand'] ?? '').toString(),
        category: (json['category'] ?? '').toString(),
        priceInr: (json['price_inr'] as num?)?.round() ?? 0,
        description: (json['description'] ?? '').toString(),
        imageUrl: (json['image_url'] ?? '').toString(),
        isFavorite: json['is_favorite'] == true,
      );
}

class SpecialistDoctor {
  final int id;
  final String name;
  final String credentials;
  final int feeInr;
  final String bio;
  final String nextSlotLabel;
  final String avatarUrl;

  const SpecialistDoctor({
    required this.id,
    required this.name,
    required this.credentials,
    required this.feeInr,
    required this.bio,
    required this.nextSlotLabel,
    required this.avatarUrl,
  });

  factory SpecialistDoctor.fromJson(Map<String, dynamic> json) => SpecialistDoctor(
        id: (json['id'] as num).toInt(),
        name: (json['name'] ?? '').toString(),
        credentials: (json['credentials'] ?? '').toString(),
        feeInr: (json['fee_inr'] as num?)?.round() ?? 499,
        bio: (json['bio'] ?? '').toString(),
        nextSlotLabel: (json['next_slot_label'] ?? '').toString(),
        avatarUrl: (json['avatar_url'] ?? '').toString(),
      );
}

class ConsultationBooking {
  final int id;
  final int specialistId;
  final String specialistName;
  final String slotDate;
  final String slotTime;
  final String mode;
  final String status;

  const ConsultationBooking({
    required this.id,
    required this.specialistId,
    required this.specialistName,
    required this.slotDate,
    required this.slotTime,
    required this.mode,
    required this.status,
  });

  factory ConsultationBooking.fromJson(Map<String, dynamic> json) => ConsultationBooking(
        id: (json['id'] as num?)?.toInt() ?? 0,
        specialistId: (json['specialist_id'] as num?)?.toInt() ?? 1,
        specialistName: (json['specialist_name'] ?? '').toString(),
        slotDate: (json['slot_date'] ?? '').toString(),
        slotTime: (json['slot_time'] ?? '').toString(),
        mode: (json['mode'] ?? 'Video Consultation').toString(),
        status: (json['status'] ?? 'Confirmed').toString(),
      );
}

class AssistantChatMessage {
  final String sender; // 'user' | 'assistant'
  final String message;

  const AssistantChatMessage({required this.sender, required this.message});

  factory AssistantChatMessage.fromJson(Map<String, dynamic> json) =>
      AssistantChatMessage(
        sender: (json['sender'] ?? 'assistant').toString(),
        message: (json['message'] ?? '').toString(),
      );
}

class AppNotificationItem {
  final int id;
  final String title;
  final String body;
  final String timeLabel;
  final String iconName;
  final bool isRead;

  const AppNotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.timeLabel,
    required this.iconName,
    this.isRead = false,
  });

  factory AppNotificationItem.fromJson(Map<String, dynamic> json) {
    final created = (json['created_at'] ?? '').toString();
    final label = created.length >= 10 ? created.substring(0, 10) : 'Recent';
    return AppNotificationItem(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: (json['title'] ?? '').toString(),
      body: (json['body'] ?? '').toString(),
      timeLabel: label,
      iconName: (json['icon_name'] ?? 'notifications').toString(),
      isRead: json['is_read'] == true,
    );
  }

  AppNotificationItem copyWith({bool? isRead}) => AppNotificationItem(
        id: id,
        title: title,
        body: body,
        timeLabel: timeLabel,
        iconName: iconName,
        isRead: isRead ?? this.isRead,
      );
}
