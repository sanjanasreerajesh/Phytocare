// Platform-aware export for AIService and its domain exceptions.
// On Android / iOS / desktop the real TFLite inference implementation is used.
// On Web the no-op stub is used so the Chrome build compiles cleanly.
export 'ai_service_stub.dart'
    if (dart.library.io) 'ai_service_io.dart';
