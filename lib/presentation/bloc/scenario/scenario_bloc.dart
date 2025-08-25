import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/scenario.dart';

part 'scenario_event.dart';
part 'scenario_state.dart';

class ScenarioBloc extends Bloc<ScenarioEvent, ScenarioState> {
  ScenarioBloc() : super(ScenarioInitial()) {
    on<LoadRecommendedScenarios>(_onLoadRecommendedScenarios);
    on<LoadAllScenarios>(_onLoadAllScenarios);
    on<SearchScenarios>(_onSearchScenarios);
    on<FilterScenarios>(_onFilterScenarios);
  }

  Future<void> _onLoadRecommendedScenarios(
    LoadRecommendedScenarios event,
    Emitter<ScenarioState> emit,
  ) async {
    emit(ScenarioLoading());
    
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock scenarios
    final scenarios = _getMockScenarios().take(3).toList();
    
    emit(ScenarioLoaded(scenarios: scenarios));
  }

  Future<void> _onLoadAllScenarios(
    LoadAllScenarios event,
    Emitter<ScenarioState> emit,
  ) async {
    emit(ScenarioLoading());
    
    await Future.delayed(const Duration(seconds: 1));
    
    final scenarios = _getMockScenarios();
    
    emit(ScenarioLoaded(scenarios: scenarios));
  }

  Future<void> _onSearchScenarios(
    SearchScenarios event,
    Emitter<ScenarioState> emit,
  ) async {
    emit(ScenarioLoading());
    
    await Future.delayed(const Duration(milliseconds: 500));
    
    final allScenarios = _getMockScenarios();
    final filteredScenarios = allScenarios.where((scenario) {
      return scenario.title.toLowerCase().contains(event.query.toLowerCase()) ||
          scenario.description.toLowerCase().contains(event.query.toLowerCase());
    }).toList();
    
    emit(ScenarioLoaded(scenarios: filteredScenarios));
  }

  Future<void> _onFilterScenarios(
    FilterScenarios event,
    Emitter<ScenarioState> emit,
  ) async {
    emit(ScenarioLoading());
    
    await Future.delayed(const Duration(milliseconds: 500));
    
    final allScenarios = _getMockScenarios();
    var filteredScenarios = allScenarios;
    
    if (event.ageCategory != null) {
      filteredScenarios = filteredScenarios
          .where((s) => s.ageCategory == event.ageCategory)
          .toList();
    }
    
    if (event.emotionalIntensity != null) {
      filteredScenarios = filteredScenarios
          .where((s) => s.emotionalIntensity == event.emotionalIntensity)
          .toList();
    }
    
    emit(ScenarioLoaded(scenarios: filteredScenarios));
  }

  List<Scenario> _getMockScenarios() {
    return [
      Scenario(
        id: '1',
        title: 'Anak Mengamuk di Tempat Umum',
        description: 'Skenario langkah demi langkah untuk menenangkan anak yang tantrum di mal atau supermarket.',
        content: 'Panduan lengkap mengatasi tantrum di tempat umum...',
        tags: ['tantrum', 'tempat umum', 'mal'],
        ageCategory: AgeCategory.twoToThree,
        emotionalIntensity: EmotionalIntensity.high,
        quickSolution: 'Tetap tenang, alihkan perhatian, bawa ke tempat sepi',
        detailedSteps: [
          'Tetap tenang dan jangan panik',
          'Bawa anak ke tempat yang lebih sepi',
          'Duduk sejajar dengan anak',
          'Validasi perasaannya',
          'Tawarkan pilihan sederhana',
        ],
        avoidActions: [
          'Memaksa/menyuapi paksa',
          'Mengancam atau menghukum',
          'Menjadikan makanan penutup sebagai imbalan',
        ],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Scenario(
        id: '2',
        title: 'Anak GTM (Gerakan Tutup Mulut)',
        description: 'Cara mengatasi anak yang menolak makan dan selalu menutup mulut saat diberi makan.',
        content: 'Strategi mengatasi GTM pada anak...',
        tags: ['gtm', 'makan', 'nafsu makan'],
        ageCategory: AgeCategory.oneToTwo,
        emotionalIntensity: EmotionalIntensity.low,
        quickSolution: 'Hormati rasa lapar anak, buat suasana makan menyenangkan',
        detailedSteps: [
          'Cek kondisi kesehatan anak',
          'Buat jadwal makan teratur',
          'Sajikan makanan menarik',
          'Makan bersama keluarga',
          'Hindari distraksi saat makan',
        ],
        avoidActions: [
          'Memaksa anak makan',
          'Memberikan gadget saat makan',
          'Mengancam atau menghukum',
        ],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Scenario(
        id: '3',
        title: 'Tantrum Sebelum Tidur',
        description: 'Cara mengatasi anak yang selalu marah dan menangis saat tiba waktunya untuk tidur malam.',
        content: 'Mengatasi drama sebelum tidur...',
        tags: ['tidur', 'tantrum', 'malam'],
        ageCategory: AgeCategory.twoToThree,
        emotionalIntensity: EmotionalIntensity.medium,
        quickSolution: 'Buat rutinitas tidur yang konsisten dan menenangkan',
        detailedSteps: [
          'Mulai rutinitas 30 menit sebelum tidur',
          'Matikan gadget dan TV',
          'Mandi air hangat',
          'Baca buku cerita',
          'Nyanyikan lagu pengantar tidur',
        ],
        avoidActions: [
          'Membiarkan anak bermain aktif sebelum tidur',
          'Memberikan gadget',
          'Tidur tidak teratur',
        ],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Scenario(
        id: '4',
        title: 'Tantrum Karena Gadget',
        description: 'Mengatasi anak yang marah ketika gadget diambil atau waktu bermain gadget habis.',
        content: 'Strategi mengatasi kecanduan gadget...',
        tags: ['gadget', 'screen time', 'teknologi'],
        ageCategory: AgeCategory.fourPlus,
        emotionalIntensity: EmotionalIntensity.high,
        quickSolution: 'Buat aturan screen time yang jelas dan konsisten',
        detailedSteps: [
          'Tetapkan jadwal screen time',
          'Gunakan timer visual',
          'Beri peringatan 5 menit sebelum selesai',
          'Siapkan aktivitas pengganti',
          'Konsisten dengan aturan',
        ],
        avoidActions: [
          'Mengambil gadget tiba-tiba',
          'Tidak konsisten dengan aturan',
          'Menggunakan gadget sebagai hadiah/hukuman',
        ],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    ];
  }
}