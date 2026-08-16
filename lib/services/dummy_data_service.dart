import 'package:flutter/material.dart';
import '../models/plant_model.dart';
import '../models/scan_record_model.dart';
import '../models/diagnosis_model.dart';
import '../models/chat_message_model.dart';
import '../models/care_tip_model.dart';
import '../models/reminder_model.dart';

/// Single source of truth for all dummy/mock data used across the app.
/// Screens read from here instead of hard-coding data inline.
class DummyDataService {
  DummyDataService._();

  // ── Plants ──────────────────────────────────────────────────────────────────

  static final List<PlantModel> plants = [
    const PlantModel(
      id: 'p1',
      name: 'Tomato Plant',
      type: 'Vegetable',
      datePlanted: 'Mar 10, 2025',
      health: PlantHealth.diseased,
      icon: Icons.local_florist_rounded,
      note: 'Early Blight detected',
    ),
    const PlantModel(
      id: 'p2',
      name: 'Peace Lily',
      type: 'Indoor Plant',
      datePlanted: 'Jan 5, 2025',
      health: PlantHealth.healthy,
      icon: Icons.spa_rounded,
      note: 'Doing great!',
    ),
    const PlantModel(
      id: 'p3',
      name: 'Rose Bush',
      type: 'Flowering',
      datePlanted: 'Feb 14, 2025',
      health: PlantHealth.atRisk,
      icon: Icons.local_florist_rounded,
      note: 'Leaf spot observed',
    ),
    const PlantModel(
      id: 'p4',
      name: 'Chilli Plant',
      type: 'Vegetable',
      datePlanted: 'Apr 1, 2025',
      health: PlantHealth.healthy,
      icon: Icons.eco_rounded,
      note: 'Growing well',
    ),
    const PlantModel(
      id: 'p5',
      name: 'Basil',
      type: 'Herb',
      datePlanted: 'Apr 15, 2025',
      health: PlantHealth.healthy,
      icon: Icons.grass_rounded,
      note: 'Healthy & fragrant',
    ),
    const PlantModel(
      id: 'p6',
      name: 'Mango Seedling',
      type: 'Fruit Tree',
      datePlanted: 'May 1, 2025',
      health: PlantHealth.healthy,
      icon: Icons.park_rounded,
      note: 'Sprouting well',
    ),
    const PlantModel(
      id: 'p7',
      name: 'Spider Plant',
      type: 'Indoor Plant',
      datePlanted: 'Jun 3, 2025',
      health: PlantHealth.atRisk,
      icon: Icons.yard_rounded,
      note: 'Slight tip browning',
    ),
    const PlantModel(
      id: 'p8',
      name: 'Aloe Vera',
      type: 'Succulent',
      datePlanted: 'Mar 20, 2025',
      health: PlantHealth.healthy,
      icon: Icons.spa_rounded,
      note: 'Low water needed',
    ),
  ];

  // ── Scan History ────────────────────────────────────────────────────────────

  static final List<ScanRecordModel> scanHistory = [
    const ScanRecordModel(
      id: 'sr1',
      plantName: 'Tomato',
      issueSummary: 'Early Blight detected',
      date: 'Today, 9:14 AM',
      status: ScanStatus.diseased,
      plantIcon: Icons.local_florist_rounded,
      confidence: '94%',
      diagnosisId: 'd1',
    ),
    const ScanRecordModel(
      id: 'sr2',
      plantName: 'Rose',
      issueSummary: 'Healthy – no issues found',
      date: 'Yesterday, 4:30 PM',
      status: ScanStatus.healthy,
      plantIcon: Icons.spa_rounded,
      confidence: '98%',
      diagnosisId: 'd2',
    ),
    const ScanRecordModel(
      id: 'sr3',
      plantName: 'Chilli',
      issueSummary: 'Nitrogen deficiency detected',
      date: 'Jul 19, 2:10 PM',
      status: ScanStatus.warning,
      plantIcon: Icons.eco_rounded,
      confidence: '87%',
      diagnosisId: 'd3',
    ),
    const ScanRecordModel(
      id: 'sr4',
      plantName: 'Peace Lily',
      issueSummary: 'Overwatering signs detected',
      date: 'Jul 17, 11:00 AM',
      status: ScanStatus.warning,
      plantIcon: Icons.spa_rounded,
      confidence: '82%',
      diagnosisId: null,
    ),
    const ScanRecordModel(
      id: 'sr5',
      plantName: 'Basil',
      issueSummary: 'Healthy – growing well',
      date: 'Jul 15, 8:45 AM',
      status: ScanStatus.healthy,
      plantIcon: Icons.grass_rounded,
      confidence: '96%',
      diagnosisId: null,
    ),
    const ScanRecordModel(
      id: 'sr6',
      plantName: 'Tomato',
      issueSummary: 'Leaf curl virus suspected',
      date: 'Jul 12, 3:00 PM',
      status: ScanStatus.diseased,
      plantIcon: Icons.local_florist_rounded,
      confidence: '79%',
      diagnosisId: null,
    ),
    const ScanRecordModel(
      id: 'sr7',
      plantName: 'Mango Seedling',
      issueSummary: 'Healthy – no issues found',
      date: 'Jul 10, 10:20 AM',
      status: ScanStatus.healthy,
      plantIcon: Icons.park_rounded,
      confidence: '91%',
      diagnosisId: null,
    ),
  ];

  // ── Diagnoses ───────────────────────────────────────────────────────────────

  static final Map<String, DiagnosisModel> diagnoses = {
    'd1': DiagnosisModel(
      id: 'd1',
      plantName: 'Tomato',
      healthStatus: ScanStatus.diseased,
      healthLabel: 'Needs Attention',
      confidence: 0.94,
      diseaseName: 'Early Blight Disease',
      diseaseScientific: 'Alternaria solani – Fungal',
      severity: 'Moderate',
      affectedArea: '~35% of leaf surface',
      stage: 'Early Stage',
      symptoms: [
        'Brown spots with concentric rings on leaves',
        'Yellowing edges around lesions',
        'Lower leaves affected first',
        'Dark fungal spores visible on spots',
      ],
      indicators: const [
        HealthIndicator(
          icon: Icons.water_drop_rounded,
          iconColor: Color(0xFF1565C0),
          label: 'Water\nRequirement',
          value: 'Moderate',
        ),
        HealthIndicator(
          icon: Icons.science_rounded,
          iconColor: Color(0xFFE65100),
          label: 'Nutrient\nStatus',
          value: 'N-deficient',
        ),
        HealthIndicator(
          icon: Icons.wb_sunny_rounded,
          iconColor: Color(0xFFF9A825),
          label: 'Sunlight\nNeeds',
          value: 'Full Sun',
        ),
      ],
      treatmentSteps: const [
        TreatmentStep(
          icon: Icons.content_cut_rounded,
          color: Color(0xFFC62828),
          title: 'Remove Infected Leaves',
          detail: 'Cut off all visibly infected leaves immediately to stop spread.',
        ),
        TreatmentStep(
          icon: Icons.sanitizer_rounded,
          color: Color(0xFF00897B),
          title: 'Apply Organic Fungicide',
          detail: 'Spray neem oil or copper-based fungicide every 7–10 days.',
        ),
        TreatmentStep(
          icon: Icons.air_rounded,
          color: Color(0xFF2E7D32),
          title: 'Improve Air Circulation',
          detail: 'Space plants further apart and prune dense inner branches.',
        ),
        TreatmentStep(
          icon: Icons.water_drop_rounded,
          color: Color(0xFF1565C0),
          title: 'Adjust Watering',
          detail:
              'Water at the base only; avoid wetting leaves. Use morning watering.',
        ),
      ],
      imagePlantLabel: 'Tomato Plant Leaf',
      imageScanLabel: 'Scanned just now',
    ),
    'd2': DiagnosisModel(
      id: 'd2',
      plantName: 'Rose',
      healthStatus: ScanStatus.healthy,
      healthLabel: 'Healthy',
      confidence: 0.98,
      diseaseName: 'No Disease Detected',
      diseaseScientific: 'Plant appears healthy',
      severity: 'None',
      affectedArea: 'N/A',
      stage: 'N/A',
      symptoms: [
        'Leaves are vibrant green',
        'No visible spots or discolouration',
        'Stem and buds look healthy',
      ],
      indicators: const [
        HealthIndicator(
          icon: Icons.water_drop_rounded,
          iconColor: Color(0xFF1565C0),
          label: 'Water\nRequirement',
          value: 'Low',
        ),
        HealthIndicator(
          icon: Icons.science_rounded,
          iconColor: Color(0xFF2E7D32),
          label: 'Nutrient\nStatus',
          value: 'Balanced',
        ),
        HealthIndicator(
          icon: Icons.wb_sunny_rounded,
          iconColor: Color(0xFFF9A825),
          label: 'Sunlight\nNeeds',
          value: 'Partial',
        ),
      ],
      treatmentSteps: const [
        TreatmentStep(
          icon: Icons.check_circle_rounded,
          color: Color(0xFF2E7D32),
          title: 'Continue Current Care',
          detail: 'Your rose is thriving. Keep up the current watering schedule.',
        ),
        TreatmentStep(
          icon: Icons.science_rounded,
          color: Color(0xFF00897B),
          title: 'Monthly Fertilising',
          detail: 'Apply balanced NPK fertiliser once a month for continued growth.',
        ),
      ],
      imagePlantLabel: 'Rose Bush',
      imageScanLabel: 'Scanned yesterday',
    ),
    'd3': DiagnosisModel(
      id: 'd3',
      plantName: 'Chilli',
      healthStatus: ScanStatus.warning,
      healthLabel: 'Needs Care',
      confidence: 0.87,
      diseaseName: 'Nitrogen Deficiency',
      diseaseScientific: 'Nutrient Deficiency – Abiotic',
      severity: 'Mild',
      affectedArea: '~20% of foliage',
      stage: 'Early Stage',
      symptoms: [
        'Pale yellow-green colour on older leaves',
        'Leaf tips turning light yellow',
        'Reduced leaf size compared to healthy plants',
        'Slow overall growth rate',
      ],
      indicators: const [
        HealthIndicator(
          icon: Icons.water_drop_rounded,
          iconColor: Color(0xFF1565C0),
          label: 'Water\nRequirement',
          value: 'Moderate',
        ),
        HealthIndicator(
          icon: Icons.science_rounded,
          iconColor: Color(0xFFE65100),
          label: 'Nutrient\nStatus',
          value: 'N-deficient',
        ),
        HealthIndicator(
          icon: Icons.wb_sunny_rounded,
          iconColor: Color(0xFFF9A825),
          label: 'Sunlight\nNeeds',
          value: 'Full Sun',
        ),
      ],
      treatmentSteps: const [
        TreatmentStep(
          icon: Icons.science_rounded,
          color: Color(0xFF00897B),
          title: 'Apply Nitrogen Fertiliser',
          detail: 'Use urea or ammonium nitrate – apply every 14 days.',
        ),
        TreatmentStep(
          icon: Icons.water_drop_rounded,
          color: Color(0xFF1565C0),
          title: 'Maintain Consistent Watering',
          detail: 'Ensure steady moisture to help nutrient uptake.',
        ),
        TreatmentStep(
          icon: Icons.eco_rounded,
          color: Color(0xFF2E7D32),
          title: 'Add Compost',
          detail: 'Enrich soil with organic compost to improve nitrogen content.',
        ),
      ],
      imagePlantLabel: 'Chilli Plant',
      imageScanLabel: 'Scanned Jul 19',
    ),
  };

  /// Returns the diagnosis for a scan record, or the default (d1) as fallback.
  static DiagnosisModel diagnosisForScan(ScanRecordModel record) {
    if (record.diagnosisId != null && diagnoses.containsKey(record.diagnosisId)) {
      return diagnoses[record.diagnosisId]!;
    }
    return diagnoses['d1']!;
  }

  // ── Reminders ───────────────────────────────────────────────────────────────

  static const List<ReminderModel> reminders = [
    ReminderModel(
      icon: Icons.water_drop_rounded,
      color: Color(0xFF1565C0),
      text: 'Water Tomato plants – due today',
    ),
    ReminderModel(
      icon: Icons.wb_sunny_rounded,
      color: Color(0xFFF9A825),
      text: 'Move Peace Lily to indirect sunlight',
    ),
    ReminderModel(
      icon: Icons.science_rounded,
      color: Color(0xFF00897B),
      text: 'Apply fertiliser to Rose – overdue',
    ),
  ];

  // ── Care Data per plant ─────────────────────────────────────────────────────

  static const List<PlantCareModel> plantCareData = [
    PlantCareModel(
      plantName: 'Tomato',
      waterDays: {0, 2, 4, 6},
      fertiliserDays: {3},
      waterFrequency: 'Moderate – every 2 days',
      waterAmount: '250ml',
      soilMoisture: 0.55,
      waterTip: 'Water at the base early morning. Avoid overwatering.',
      fertilisers: [
        FertiliserSuggestion(
          name: 'NPK 10-10-10',
          detail: 'Balanced fertiliser – apply every 2 weeks',
          color: Color(0xFF00897B),
        ),
        FertiliserSuggestion(
          name: 'Bone Meal',
          detail: 'Phosphorus boost for root development',
          color: Color(0xFF795548),
        ),
        FertiliserSuggestion(
          name: 'Neem Cake',
          detail: 'Organic pest repellent + nutrient enricher',
          color: Color(0xFF2E7D32),
        ),
      ],
      sunlightLabel: 'Full Sun',
      sunlightDetail: '6–8 hours of direct sunlight daily',
      sunlightProgress: 0.75,
      growthHeights: [12.0, 18.0, 24.0, 30.0, 36.0, 42.0],
      growthMonths: ['Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
    ),
    PlantCareModel(
      plantName: 'Peace Lily',
      waterDays: {1, 4},
      fertiliserDays: {6},
      waterFrequency: 'Low – every 4 days',
      waterAmount: '150ml',
      soilMoisture: 0.40,
      waterTip: 'Peace lily prefers indirect light. Let topsoil dry between watering.',
      fertilisers: [
        FertiliserSuggestion(
          name: 'Liquid Houseplant Food',
          detail: 'Use diluted liquid fertiliser monthly',
          color: Color(0xFF00897B),
        ),
        FertiliserSuggestion(
          name: 'Slow-Release Granules',
          detail: 'Apply at base every 3 months',
          color: Color(0xFF558B2F),
        ),
      ],
      sunlightLabel: 'Low to Indirect Light',
      sunlightDetail: '2–4 hours of filtered light daily',
      sunlightProgress: 0.35,
      growthHeights: [8.0, 10.0, 13.0, 16.0, 18.0, 21.0],
      growthMonths: ['Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
    ),
    PlantCareModel(
      plantName: 'Rose',
      waterDays: {0, 3, 5},
      fertiliserDays: {2},
      waterFrequency: 'Moderate – every 2–3 days',
      waterAmount: '300ml',
      soilMoisture: 0.60,
      waterTip: 'Water at the base early morning. Avoid wetting petals.',
      fertilisers: [
        FertiliserSuggestion(
          name: 'Rose-Specific Fertiliser',
          detail: 'High-potassium formula for blooming',
          color: Color(0xFFC62828),
        ),
        FertiliserSuggestion(
          name: 'Epsom Salt',
          detail: 'Magnesium boost – dissolve 1 tbsp per litre',
          color: Color(0xFF1565C0),
        ),
      ],
      sunlightLabel: 'Full to Partial Sun',
      sunlightDetail: '4–6 hours of direct sunlight daily',
      sunlightProgress: 0.60,
      growthHeights: [15.0, 22.0, 28.0, 33.0, 38.0, 44.0],
      growthMonths: ['Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
    ),
    PlantCareModel(
      plantName: 'Chilli',
      waterDays: {0, 2, 4},
      fertiliserDays: {1, 5},
      waterFrequency: 'Moderate – every 2 days',
      waterAmount: '200ml',
      soilMoisture: 0.50,
      waterTip: 'Keep soil slightly moist. Avoid waterlogging to prevent root rot.',
      fertilisers: [
        FertiliserSuggestion(
          name: 'Nitrogen-Rich Fertiliser',
          detail: 'Apply to address deficiency every 10 days',
          color: Color(0xFFE65100),
        ),
        FertiliserSuggestion(
          name: 'Compost Tea',
          detail: 'Organic liquid fertiliser – promotes healthy soil',
          color: Color(0xFF558B2F),
        ),
      ],
      sunlightLabel: 'Full Sun',
      sunlightDetail: '6–8 hours of direct sunlight daily',
      sunlightProgress: 0.80,
      growthHeights: [10.0, 16.0, 22.0, 27.0, 31.0, 35.0],
      growthMonths: ['Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
    ),
  ];

  // ── Chat seed conversation ──────────────────────────────────────────────────

  static const List<ChatMessageModel> seedMessages = [
    ChatMessageModel(
      text:
          "Hello! I'm PhytoAI, your plant health assistant. Ask me anything about plant diseases, care, or nutrition!",
      isUser: false,
      time: '9:00 AM',
    ),
    ChatMessageModel(
      text: 'My tomato leaves are turning yellow.',
      isUser: true,
      time: '9:14 AM',
    ),
    ChatMessageModel(
      text:
          'Yellow leaves on tomatoes can indicate several issues:\n\n'
          '• Nitrogen deficiency – older leaves yellow first\n'
          '• Overwatering – roots can\'t absorb nutrients\n'
          '• Early Blight – yellowing with brown spots\n\n'
          'Please upload a photo for an accurate AI diagnosis! 📸',
      isUser: false,
      time: '9:14 AM',
    ),
    ChatMessageModel(
      text: 'How often should I water my tomato plants?',
      isUser: true,
      time: '9:16 AM',
    ),
    ChatMessageModel(
      text:
          'Tomato plants generally need:\n\n'
          '🌱 Seedlings – small amounts daily\n'
          '🌿 Established plants – deeply every 2–3 days\n'
          '🍅 Fruiting stage – consistently to prevent blossom end rot\n\n'
          'Always water at the base and avoid wetting the leaves!',
      isUser: false,
      time: '9:17 AM',
    ),
  ];

  /// Keyword → AI mock response map used by the chat assistant.
  static const Map<String, String> chatResponses = {
    'leaf curl':
        'Leaf curl in plants can be caused by:\n\n'
        '• Viral infection (Tomato Leaf Curl Virus)\n'
        '• Aphid or mite infestation\n'
        '• Excessive heat or drought stress\n'
        '• Herbicide drift\n\n'
        'Scan the affected leaf for an accurate AI diagnosis! 🔬',
    'fertiliser':
        'For roses, I recommend:\n\n'
        '🌹 Spring – High nitrogen (10-5-5) for leafy growth\n'
        '🌸 Pre-bloom – High phosphorus (5-10-5)\n'
        '🍂 Autumn – Low nitrogen to harden before winter\n\n'
        'Organic options: Bone meal + compost work great!',
    'fungal':
        'To treat fungal infections:\n\n'
        '1. Remove infected leaves immediately\n'
        '2. Apply neem oil spray every 7 days\n'
        '3. Use copper-based fungicide for severe cases\n'
        '4. Improve air circulation between plants\n'
        '5. Water at base only – never wet the leaves',
    'overwater':
        'Signs of overwatering include:\n\n'
        '💧 Yellowing lower leaves\n'
        '💧 Wilting despite wet soil\n'
        '💧 Brown, mushy roots (root rot)\n'
        '💧 Mould on soil surface\n'
        '💧 Fungus gnats appearing\n\n'
        'Fix: Let soil dry completely between watering sessions.',
    'blight':
        'Early Blight is caused by Alternaria solani fungus. Treatment:\n\n'
        '1. Remove infected leaves immediately\n'
        '2. Apply copper-based fungicide weekly\n'
        '3. Avoid overhead watering\n'
        '4. Ensure good air circulation\n\n'
        'Catch it early – the AI detected it at 94% confidence in your last scan! 🔬',
    'nitrogen':
        'Nitrogen deficiency symptoms:\n\n'
        '• Pale yellow-green older leaves\n'
        '• Slow or stunted growth\n'
        '• Reduced leaf size\n\n'
        'Fix: Apply nitrogen-rich fertiliser (urea or NPK 20-10-10) every 14 days. Adding compost also helps! 🌱',
    'water':
        'General watering tips:\n\n'
        '💧 Water at the base, not on leaves\n'
        '💧 Best time: early morning\n'
        '💧 Check soil moisture before watering\n'
        '💧 Use well-draining soil to prevent root rot\n\n'
        'Tip: Stick your finger 2 cm into the soil – if it feels dry, it\'s time to water!',
    'pest':
        'Common plant pests and remedies:\n\n'
        '🐛 Aphids – spray diluted soap water\n'
        '🕷️ Spider mites – increase humidity, use neem oil\n'
        '🐌 Slugs – use copper tape or crushed eggshells\n'
        '🦟 Fungus gnats – let soil dry out between watering\n\n'
        'For severe infestations, use systemic insecticide.',
    'sunlight':
        'Sunlight requirements by plant type:\n\n'
        '☀️ Full Sun (6-8h): Tomato, Chilli, Rose\n'
        '⛅ Partial Sun (4-6h): Basil, Chilli\n'
        '🌥️ Low Light (2-4h): Peace Lily, Spider Plant\n\n'
        'Using a south or west-facing window is best for indoor plants!',
  };

  static const String defaultChatResponse =
      "That's a great question! I'd recommend scanning the affected plant for an accurate diagnosis. "
      "Our AI can detect 50+ plant diseases with 90%+ accuracy. 🌿";

  // ── Gallery mock images ─────────────────────────────────────────────────────
  /// Displayed in the mock gallery picker on the Scan screen.
  static const List<GalleryItem> galleryItems = [
    GalleryItem(icon: Icons.local_florist_rounded, label: 'Tomato Leaf', color: Color(0xFF558B2F)),
    GalleryItem(icon: Icons.spa_rounded,           label: 'Peace Lily',  color: Color(0xFF2E7D32)),
    GalleryItem(icon: Icons.eco_rounded,           label: 'Chilli Leaf', color: Color(0xFF388E3C)),
    GalleryItem(icon: Icons.grass_rounded,         label: 'Basil',       color: Color(0xFF43A047)),
    GalleryItem(icon: Icons.park_rounded,          label: 'Mango Leaf',  color: Color(0xFF1B5E20)),
    GalleryItem(icon: Icons.yard_rounded,          label: 'Rose Leaf',   color: Color(0xFFC62828)),
  ];
}

/// Lightweight data class for gallery items used by the Scan screen.
class GalleryItem {
  final IconData icon;
  final String label;
  final Color color;
  const GalleryItem({required this.icon, required this.label, required this.color});
}

