/// GitHub Releases driven self-update for PiliTvPlus.
///
/// Public surface is intentionally narrow: the application only reads the
/// controller state, starts the startup check and shows the dialog. Download
/// paths, permission bridging and release parsing stay private.
library;

export 'src/release_info.dart' show TvApkAsset, TvRelease;
export 'src/update_controller.dart'
    show UpdateController, UpdatePhase, UpdateState, updateControllerProvider;
export 'src/update_dialog.dart' show UpdateDialog, showUpdateDialog;
export 'src/version.dart' show AppVersion;
