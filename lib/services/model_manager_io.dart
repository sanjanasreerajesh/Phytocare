// Real TFLite implementation of ModelManager.
// Only compiled on platforms where dart:io is available (Android/iOS/desktop).

import 'dart:developer' as dev;
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class ModelManager {
  ModelManager._();
  static final ModelManager instance = ModelManager._();

  static const String _modelAsset  = 'assets/models/plant_disease_model.tflite';
  static const String _labelsAsset = 'assets/models/labels.txt';

  /// Input spatial size expected by the model (224 × 224).
  static const int inputSize  = 224;

  /// Number of output disease classes.
  static const int numClasses = 38;

  Interpreter?  _interpreter;
  List<String>  _labels        = [];
  bool          _isInitialised = false;
  String?       _initError;

  // ── Public API ─────────────────────────────────────────────────────────

  bool         get isInitialised => _isInitialised;
  String?      get initError     => _initError;

  Interpreter get interpreter {
    if (_interpreter == null) {
      throw StateError(
          'ModelManager: interpreter accessed before init() completed.');
    }
    return _interpreter!;
  }

  List<String> get labels {
    if (_labels.isEmpty) {
      throw StateError(
          'ModelManager: labels accessed before init() completed.');
    }
    return _labels;
  }

  /// Loads model + labels from assets.  Idempotent — safe to call multiple times.
  Future<void> init() async {
    if (_isInitialised) return;
    try {
      await _loadLabels();
      await _loadInterpreter();
      _isInitialised = true;
      dev.log('ModelManager: ready — ${_labels.length} classes.', name: 'AI');
    } catch (e, st) {
      _initError = 'Model failed to load: $e';
      dev.log('ModelManager error: $e\n$st', name: 'AI', level: 1000);
      rethrow;
    }
  }

  /// Closes the interpreter and resets state.
  void dispose() {
    _interpreter?.close();
    _interpreter    = null;
    _isInitialised  = false;
  }

  // ── Private helpers ────────────────────────────────────────────────────

  Future<void> _loadLabels() async {
    final raw = await rootBundle.loadString(_labelsAsset);
    _labels = raw
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();
    if (_labels.isEmpty) throw Exception('labels.txt is empty or malformed.');
  }

  Future<void> _loadInterpreter() async {
    final options = InterpreterOptions()..threads = 2;
    _interpreter  = await Interpreter.fromAsset(_modelAsset, options: options);

    final inShape  = _interpreter!.getInputTensor(0).shape;
    final outShape = _interpreter!.getOutputTensor(0).shape;
    dev.log('ModelManager: input=$inShape  output=$outShape', name: 'AI');
  }
}
