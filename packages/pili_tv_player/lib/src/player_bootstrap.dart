import 'package:media_kit/media_kit.dart';

/// Brings up libmpv for the process.
///
/// Must run once before the first [Player] is constructed — i.e. before the
/// detail page builds one. Exposed here so the app entry point does not depend
/// on `media_kit` directly and the requirement stays documented next to the
/// controllers that need it.
void ensureTvPlayerInitialized() => MediaKit.ensureInitialized();
