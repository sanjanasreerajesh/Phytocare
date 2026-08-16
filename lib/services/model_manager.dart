// Platform-aware export for ModelManager.
// On Android / iOS / desktop (dart:io available) the real TFLite
// implementation is used.  On Web the stub is used instead.
export 'model_manager_stub.dart'
    if (dart.library.io) 'model_manager_io.dart';
