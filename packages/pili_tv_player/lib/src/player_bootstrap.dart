import 'package:media_kit/media_kit.dart';

/// Brings up libmpv for the process.
///
/// Must run once before the first [Player] is constructed. Called from
/// [TvPlaybackController] at the moment a detail page first opens a video —
/// deliberately not from `main()`, because the synchronous dlopen of the
/// ~11 MB native library is the most expensive step of a cold launch and most
/// launches never play anything. `MediaKit.ensureInitialized()` is idempotent,
/// so every later call is a no-op.
void ensureTvPlayerInitialized() => MediaKit.ensureInitialized();
