// Web / unsupported-platform stub for ModelManager.
// TFLite is not available on these platforms.

class ModelManager {
  ModelManager._();
  static final ModelManager instance = ModelManager._();

  static const int inputSize  = 224;
  static const int numClasses = 38;

  bool         get isInitialised => false;
  String?      get initError     => 'TFLite is not supported on this platform.';
  List<String> get labels        => const [];

  Future<void> init()    async {}
  void         dispose() {}
}
