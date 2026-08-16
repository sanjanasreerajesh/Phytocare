import 'package:flutter/foundation.dart';

import '../models/prediction_model.dart';
import '../services/ai_service.dart';
import 'scan_history_provider.dart';

enum AIState {
  idle,
  initialising,
  ready,
  analysing,
  done,
  error,
}

class AIProvider extends ChangeNotifier {
  final AIService _aiService = AIService.instance;

  AIState _state = AIState.idle;
  PredictionResult? _result;
  String? _errorMessage;

  AIState get state => _state;
  PredictionResult? get result => _result;
  String? get errorMessage => _errorMessage;

  // DEMO MODE: no real model required
  bool get isModelReady => true;

  Future<void> init() async {
    _setState(AIState.initialising);

    // Fake model loading for demo
    await Future.delayed(const Duration(milliseconds: 500));

    _setState(AIState.ready);
  }

  Future<void> analyse({
    required dynamic imageFile,
    required ScanHistoryProvider history,
  }) async {
    _result = null;
    _errorMessage = null;
    _setState(AIState.analysing);

    try {
      final prediction = await _aiService.predict(imageFile);

      _result = prediction;

      await history.addFromPrediction(prediction);

      _setState(AIState.done);
    } on InferenceException catch (e) {
      _errorMessage = 'AI inference failed: ${e.message}';
      _setState(AIState.error);
    } catch (e) {
      _errorMessage = 'Unexpected error during analysis: $e';
      _setState(AIState.error);
    }
  }

  void reset() {
    _result = null;
    _errorMessage = null;
    _setState(AIState.ready);
  }

  void _setState(AIState state) {
    _state = state;
    notifyListeners();
  }
}