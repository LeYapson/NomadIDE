// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'NomadIDE';

  @override
  String get navMonitor => 'Monitor';

  @override
  String get navMicroPython => 'MicroPython';

  @override
  String get navEditor => 'Editor';

  @override
  String get navSettings => 'Settings';

  @override
  String get settingsTitle => 'NomadIDE · Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageSystem => 'System language';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageEnglish => 'English';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonOk => 'OK';

  @override
  String get commonCreate => 'Create';

  @override
  String get commonRename => 'Rename';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonSave => 'Save';

  @override
  String get commonClose => 'Close';

  @override
  String get commonReplace => 'Replace';

  @override
  String bytesB(int count) {
    return '$count B';
  }

  @override
  String bytesKb(String value) {
    return '$value KB';
  }

  @override
  String bytesMb(String value) {
    return '$value MB';
  }

  @override
  String get monTitle => 'NomadIDE · Serial monitor';

  @override
  String get monStatusConnected => 'Connected';

  @override
  String get monStatusConnecting => 'Connecting…';

  @override
  String get monStatusDisconnected => 'Disconnected';

  @override
  String monTransportTooltip(String name) {
    return 'Transport: $name';
  }

  @override
  String get transportDesktop => 'Serial port (libserialport)';

  @override
  String get transportAndroidUsb => 'USB OTG (Android)';

  @override
  String get transportSimulated => 'Simulator';

  @override
  String get transportUnsupported => 'Not supported';

  @override
  String get monBoardLabel => 'Board';

  @override
  String get monNoBoardDetected => 'No board detected';

  @override
  String get monChooseBoard => 'Choose a board';

  @override
  String get monRefreshList => 'Refresh the list';

  @override
  String get monBaudLabel => 'Baud rate';

  @override
  String get monConnect => 'Connect';

  @override
  String get monConnecting => 'Connecting…';

  @override
  String get monDisconnect => 'Disconnect';

  @override
  String get monDtrTooltip => 'Data Terminal Ready';

  @override
  String get monRtsTooltip => 'Request To Send';

  @override
  String get monResetTooltip =>
      'Hardware reset via RTS (ESP32/ESP8266 boards with an auto-reset circuit)';

  @override
  String get monBootloader => 'Bootloader';

  @override
  String get monBootloaderTooltip =>
      'esptool sequence: restarts the ESP32 in download mode';

  @override
  String get monCtrlCTooltip => 'Interrupt the program (MicroPython)';

  @override
  String get monCtrlDTooltip => 'Soft reboot (MicroPython)';

  @override
  String get monHex => 'HEX';

  @override
  String get monHexTooltip => 'Show bytes in hexadecimal';

  @override
  String get monTimestamp => 'Timestamps';

  @override
  String get monClear => 'Clear';

  @override
  String monByteCounters(String rx, String tx) {
    return 'RX $rx · TX $tx';
  }

  @override
  String get monInputHintConnected => 'Command… (Enter to send, ↑/↓ history)';

  @override
  String get monInputHintDisconnected => 'Connect a board';

  @override
  String get monLineEndingTooltip => 'Line ending added when sending';

  @override
  String get monLineEndingNone => 'None';

  @override
  String get monSend => 'Send';

  @override
  String get monEmptyLog =>
      'Connect a board: the serial stream will appear here.';

  @override
  String monLogEnumerationFailed(String error) {
    return 'Could not list the ports: $error';
  }

  @override
  String monLogAttached(String name) {
    return 'Plugged in: $name';
  }

  @override
  String monLogDetached(String name) {
    return 'Unplugged: $name';
  }

  @override
  String monLogConnectedTo(String name, String config) {
    return 'Connected to $name ($config)';
  }

  @override
  String monLogConnectFailed(String error) {
    return 'Could not connect: $error';
  }

  @override
  String get monLogDisconnected => 'Disconnected.';

  @override
  String get monLogDeviceLost => 'The board was unplugged.';

  @override
  String get monLogConnectionError => 'Connection interrupted by an error.';

  @override
  String monLogBaud(String baud) {
    return 'Baud rate: $baud';
  }

  @override
  String get monLogReset => 'Hardware reset (RTS → EN pulse)';

  @override
  String get monLogBootloader =>
      'ESP bootloader sequence sent: the ROM is waiting for esptool';

  @override
  String get mpTitle => 'NomadIDE · MicroPython';

  @override
  String get mpTabConsole => 'Console';

  @override
  String get mpTabFiles => 'Files';

  @override
  String get mpConnectRawRepl => 'Connect (raw REPL)';

  @override
  String mpTransferLine(String arrow, String name, int done, int total) {
    return '$arrow $name · $done / $total B';
  }

  @override
  String get mpParentFolder => 'Parent folder';

  @override
  String get mpRefresh => 'Refresh';

  @override
  String get mpNewFile => 'New file';

  @override
  String get mpNewFolder => 'New folder';

  @override
  String get mpUploadFromProject => 'Send a project file to the board';

  @override
  String get mpSelfTest => 'Transfer test (speed and integrity)';

  @override
  String get mpFolderEmpty => 'Empty folder';

  @override
  String get mpNotConnected => 'Not connected';

  @override
  String get mpRunFile => 'Run this file';

  @override
  String get mpActions => 'Actions';

  @override
  String get mpMenuRename => 'Rename…';

  @override
  String get mpMenuDownload => 'Download to a project…';

  @override
  String get mpMenuDelete => 'Delete…';

  @override
  String get mpRenameOnBoardTitle => 'Rename on the board';

  @override
  String get mpNewName => 'New name';

  @override
  String get mpReplaceFileTitle => 'Replace the file?';

  @override
  String mpReplaceFileMessage(String name, String folder) {
    return '“$name” already exists in $folder on the board. It will be replaced.';
  }

  @override
  String get mpDownloadTitle => 'Download to a project';

  @override
  String get mpDownload => 'Download';

  @override
  String mpBinaryFile(int bytes) {
    return 'Binary file ($bytes bytes): no preview available.';
  }

  @override
  String get mpNameLabel => 'Name';

  @override
  String get mpContentLabel => 'Content';

  @override
  String get mpNewFileSample => 'print(\"test file\")\n';

  @override
  String get mpWriteToBoard => 'Write to the board';

  @override
  String mpDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get mpDeleteWarning => 'This cannot be undone.';

  @override
  String mpImageTitle(String name, int bytes) {
    return '$name ($bytes bytes)';
  }

  @override
  String get mpImageUnreadable => 'Unreadable image or unsupported format.';

  @override
  String get mpConsoleHint => 'MicroPython code (Ctrl+Enter to run)';

  @override
  String get mpStop => 'Stop';

  @override
  String get mpRun => 'Run';

  @override
  String get mpDefaultCode => 'print(\"Hello from NomadIDE\")';

  @override
  String get snippetMemory => 'memory';

  @override
  String get snippetError => 'error';

  @override
  String get snippetLoop => '3 s loop';

  @override
  String get snippetInfinite => 'infinite loop';

  @override
  String get qkTabTooltip => 'Insert an indentation';

  @override
  String qkInsert(String symbol) {
    return 'Insert $symbol';
  }

  @override
  String get qkCtrlCTooltip => 'Interrupt the running program';

  @override
  String get qkCtrlDTooltip => 'Restart the interpreter (soft reset)';

  @override
  String mpLogPortOpened(String name) {
    return 'Port opened: $name';
  }

  @override
  String get mpLogRawActive => 'Raw REPL active.';

  @override
  String get mpLogDone => 'Done.';

  @override
  String get mpLogDoneWithError => 'Done with an error.';

  @override
  String get mpLogSoftResetting => 'Soft reset…';

  @override
  String get mpLogSoftReset => 'Interpreter restarted.';

  @override
  String mpLogSelfTestStart(String kb) {
    return 'Transfer test: $kb KB, CRC32 checked by the board.';
  }

  @override
  String mpLogSelfTestRow(
      String chunk, String write, String read, String verdict) {
    return '· $chunk-byte chunks: write $write, read $read, $verdict';
  }

  @override
  String get mpSelfTestSame => 'readback identical ✓';

  @override
  String get mpSelfTestDiff => 'READBACK DIFFERENT ✗';

  @override
  String mpLogSelfTestFail(String chunk, String error) {
    return '· $chunk-byte chunks: FAILED ✗ $error';
  }

  @override
  String get mpLogSelfTestDone => 'Transfer test finished.';

  @override
  String mpRate(String kbps, String secs) {
    return '$kbps KB/s ($secs s)';
  }

  @override
  String mpLogRead(String path, int bytes) {
    return 'Read $path ($bytes bytes)';
  }

  @override
  String mpLogWritten(String path, int bytes) {
    return 'Written $path ($bytes bytes, CRC32 checked)';
  }

  @override
  String mpLogDeleted(String path) {
    return 'Deleted $path';
  }

  @override
  String mpLogRenamed(String from, String to) {
    return 'Renamed $from to $to';
  }

  @override
  String mpLogLocalReadFailed(String name) {
    return 'Could not read the local file: “$name”';
  }

  @override
  String mpLogDownloadCorrupt(String received, String expected) {
    return 'Corrupted download: $received bytes received, $expected expected.';
  }

  @override
  String mpLogLocalSaveFailed(String name) {
    return 'Could not save locally: “$name”';
  }

  @override
  String mpLogDownloaded(String from, String to, int bytes) {
    return 'Downloaded $from to $to ($bytes bytes, CRC32 checked)';
  }

  @override
  String mpLogFolderCreated(String path) {
    return 'Folder created $path';
  }

  @override
  String get mpLogResync => 'Session out of sync, retrying…';

  @override
  String get mpLogResynced => 'Session restored.';

  @override
  String mpLogResyncFailed(String error) {
    return 'Could not resynchronize: $error';
  }

  @override
  String get edTitle => 'NomadIDE · Editor';

  @override
  String get edDraftsTitle => 'Resume your unsaved work?';

  @override
  String get edDraftsIntro => 'The app closed before these files were saved:';

  @override
  String edDraftItem(String name) {
    return '• $name';
  }

  @override
  String edDraftItemProject(String name, String project) {
    return '• $name  ($project)';
  }

  @override
  String get edDraftsDiscard => 'Discard';

  @override
  String get edDraftsRestore => 'Restore';

  @override
  String edReplaceFileMessage(String path, String project) {
    return '“$path” already exists in the project “$project”. Its content will be replaced.';
  }

  @override
  String get edSendTitle => 'Send to the board';

  @override
  String get edSendPathLabel => 'Path on the board';

  @override
  String get edSendHelper => 'E.g. /main.py (runs when the board starts)';

  @override
  String get edSend => 'Send';

  @override
  String edSentSnack(String path) {
    return 'Sent to the board: $path (CRC32 checked)';
  }

  @override
  String edCloseTitle(String name) {
    return 'Save “$name”?';
  }

  @override
  String get edCloseBody => 'This file has unsaved changes.';

  @override
  String get edDontSave => 'Don’t save';

  @override
  String get edSaveTooltip => 'Save on this device (Ctrl+S)';

  @override
  String get edSendTooltip => 'Send to the board';

  @override
  String get edConnectBoardHint => 'Connect a board (MicroPython tab)';

  @override
  String get edRunTooltip =>
      'Run the selection or the file on the board (without saving)';

  @override
  String get edHideOutput => 'Hide the output';

  @override
  String get edShowOutput => 'Show the output';

  @override
  String get edEmptyTitle => 'No file open.';

  @override
  String get edEmptyBody =>
      'Create a file, open one from your projects (menu at the top left), or tap a file on the board in the MicroPython tab.';

  @override
  String edRunLabelSelection(String name) {
    return 'run $name (selection)';
  }

  @override
  String get prNoProjects => 'No projects.';

  @override
  String get prLoading => 'Loading…';

  @override
  String get prNewProject => 'New project';

  @override
  String get prProjectEmpty => 'Empty project';

  @override
  String get prProjectNameLabel => 'Project name';

  @override
  String get prDefaultProjectName => 'My project';

  @override
  String get prProjects => 'Projects';

  @override
  String get prProjectActions => 'Project actions';

  @override
  String get prMenuNewProject => 'New project…';

  @override
  String get prMenuRenameProject => 'Rename the project…';

  @override
  String get prMenuDeleteProject => 'Delete the project…';

  @override
  String get prRenameProjectTitle => 'Rename the project';

  @override
  String get prDeleteProjectTitle => 'Delete the project?';

  @override
  String prDeleteProjectMessage(String name) {
    return 'The project “$name” and all its files will be deleted from this device. This cannot be undone.';
  }

  @override
  String get prFileNameLabel => 'File name';

  @override
  String get prFolderNameLabel => 'Folder name';

  @override
  String get prMenuUpload => 'Send to the board';

  @override
  String get prMenuUploadDisconnected =>
      'Send to the board (no board connected)';

  @override
  String get prDeleteFolderTitle => 'Delete the folder?';

  @override
  String get prDeleteFileTitle => 'Delete the file?';

  @override
  String prDeleteFolderMessage(String name) {
    return '“$name” and all its content will be deleted from this device.';
  }

  @override
  String prDeleteFileMessage(String name) {
    return '“$name” will be deleted from this device.';
  }

  @override
  String get sdSaveTitle => 'Save on this device';

  @override
  String get sdProject => 'Project';

  @override
  String get sdNewProjectItem => 'New project…';

  @override
  String get sdNewProjectName => 'New project name';

  @override
  String get sdFileLabel => 'File';

  @override
  String get sdFileHelper => 'E.g. main.py or lib/sensor.py';

  @override
  String get pfTitle => 'Choose a file to send';

  @override
  String get pfNoProject => 'No projects';

  @override
  String get pfNothing => 'Nothing here';

  @override
  String get navFlash => 'Flash';

  @override
  String get flashTitle => 'NomadIDE · Flash a program';

  @override
  String get flashUnsupported =>
      'Copying a .uf2 file is not yet possible on this system (Android: planned through the PICOBOOT protocol).';

  @override
  String get flashStepFile => 'Program file';

  @override
  String get flashPickFile => 'Choose a .uf2 file';

  @override
  String get flashNoFile => 'No file chosen';

  @override
  String flashFileInfo(String family, String amount, int blocks) {
    return '$family · $amount · $blocks blocks';
  }

  @override
  String get flashFamilyUnknown => 'family not specified';

  @override
  String get flashStepBoard => 'Board';

  @override
  String get flashBoardHint =>
      'The board restarts into its bootloader by itself. Otherwise: Raspberry Pi Pico, hold the BOOTSEL button while plugging in the USB cable, then release; nice!nano, connect the RST pin to GND twice quickly.';

  @override
  String flashDriveFound(String drive, String board) {
    return 'Bootloader drive found: $drive ($board)';
  }

  @override
  String get flashDriveNone => 'No bootloader drive detected yet.';

  @override
  String get flashStepRun => 'Writing';

  @override
  String get flashRun => 'Flash';

  @override
  String get flashPhaseTouching => 'Restarting the board into its bootloader…';

  @override
  String get flashPhaseWaiting => 'Waiting for the bootloader drive…';

  @override
  String flashPhaseCopying(int percent) {
    return 'Copying to the board… $percent%';
  }

  @override
  String get flashPhaseRebooting => 'Waiting for the board to restart…';

  @override
  String flashDone(String amount) {
    return 'Program written ($amount). The board restarted and is running the new program.';
  }

  @override
  String get flashNoReboot =>
      'The file was copied but the board did not restart: it probably refused the program (wrong chip?). Check that the file is made for this board.';

  @override
  String get flashNoDrive =>
      'No bootloader drive appeared. Raspberry Pi Pico: hold BOOTSEL while plugging in the USB cable, then release. nice!nano: connect RST to GND twice quickly. Then try again.';

  @override
  String flashCopyFailed(int done, int total, String cause) {
    return 'Copy interrupted at $done of $total bytes ($cause). The board may hold an incomplete program: unplug it, hold BOOTSEL while plugging it back in, then try again.';
  }

  @override
  String flashBadFile(String reason) {
    return 'Invalid UF2 file: $reason';
  }

  @override
  String flashWrongFamily(String family) {
    return 'This file is made for a different chip ($family) than the board in bootloader mode.';
  }

  @override
  String flashReadFailed(String cause) {
    return 'Could not read the file: $cause';
  }

  @override
  String get flashTargetRp2 => 'UF2 (RP2040, nRF52840)';

  @override
  String get flashTargetEsp => 'ESP (.bin)';

  @override
  String get espPickFile => 'Choose a .bin file';

  @override
  String espFileInfo(String amount) {
    return '$amount';
  }

  @override
  String get espOffsetLabel => 'Write address (hexadecimal)';

  @override
  String get espOffsetHelper =>
      'Application only: 0x10000. Full image with bootloader: 0x0.';

  @override
  String get espBaudLabel => 'Write speed';

  @override
  String get espBoardHint =>
      'The board is put in download mode through the DTR/RTS lines. If it does not answer: hold BOOT, briefly press EN (RESET), release BOOT, then try again.';

  @override
  String get espNoBoard => 'No serial board detected.';

  @override
  String get espPhaseConnecting => 'Connecting to the chip bootloader…';

  @override
  String espPhaseWriting(int percent) {
    return 'Writing… $percent%';
  }

  @override
  String get espPhaseVerifying => 'Checking the flash (MD5)…';

  @override
  String get espPhaseRestarting => 'Restarting the board…';

  @override
  String espDone(String chip, String amount) {
    return 'Program written to $chip ($amount) and verified. The board restarted.';
  }

  @override
  String espDoneUnverified(String chip, String amount) {
    return 'Program written to $chip ($amount). This chip cannot verify the flash; the board restarted.';
  }

  @override
  String espBadOffset(String value) {
    return 'Invalid address: “$value”. Example: 0x10000.';
  }

  @override
  String espInterrupted(String cause) {
    return '$cause The write was interrupted: the board may hold an incomplete program. Put it back in download mode (BOOT + EN) and try again.';
  }

  @override
  String get errSerialUnsupportedIos =>
      'iOS does not allow access to USB-serial adapters: there is no public USB Host API, only MFi-certified accessories are reachable. Use the simulated mode, and later the BLE or WebREPL transports.';

  @override
  String errSerialUnsupportedPlatform(String platform) {
    return 'Unsupported platform: $platform.';
  }

  @override
  String errDeviceNotFound(String device) {
    return '$device is no longer connected.';
  }

  @override
  String errPortNotFound(String path) {
    return 'Port $path not found.';
  }

  @override
  String get errUsbPermissionDenied =>
      'USB permission denied, or USB-serial chip not supported.';

  @override
  String errPortPermissionDenied(String path, String os) {
    return 'Could not open $path: $os. Add your user to the “dialout” group (Debian/Ubuntu) or “uucp” (Arch), then log in again.';
  }

  @override
  String errOpenFailedPath(String path, String os) {
    return 'Could not open $path: $os. The port may be in use by another application (Arduino IDE, Thonny…).';
  }

  @override
  String errOpenFailedDevice(String device) {
    return 'Could not open $device.';
  }

  @override
  String get errUnknownOsError => 'unknown error';

  @override
  String get errUsbPortCreateFailed => 'Could not create the USB port.';

  @override
  String get errUsbStreamUnavailable => 'USB receive stream unavailable.';

  @override
  String errAlreadyOpen(String device) {
    return '$device is already open.';
  }

  @override
  String get errConnectionClosed => 'The connection is closed.';

  @override
  String get errClosedDuringRead => 'The port was closed while reading.';

  @override
  String get errReadFailed => 'Serial port read error.';

  @override
  String errNoResponse(int timeoutMs) {
    return 'No response from the board after $timeoutMs ms.';
  }

  @override
  String errOperationWrite(String device) {
    return 'Could not write to $device.';
  }

  @override
  String errOperationConfigure(String device) {
    return 'Could not configure $device.';
  }

  @override
  String errOperationDtr(String device) {
    return 'Could not drive DTR on $device.';
  }

  @override
  String errOperationRts(String device) {
    return 'Could not drive RTS on $device.';
  }

  @override
  String get errUnsupportedStopBits =>
      '1.5 stop bits are not supported by libserialport.';

  @override
  String errWriteTimeout(int remaining, int seconds) {
    return 'Write interrupted: $remaining bytes not sent after $seconds s.';
  }

  @override
  String errSerialOther(String message) {
    return 'Serial error: $message';
  }

  @override
  String get errLinkReadFailed => 'Link read error.';

  @override
  String get errLinkClosed =>
      'The board was unplugged or the connection was cut.';

  @override
  String errRawReplNotEntered(int attempts) {
    return 'The board does not enter raw REPL after $attempts attempts. Check that it is a MicroPython board and that the port is not in use elsewhere.';
  }

  @override
  String errProgramTimeout(int timeoutMs) {
    return 'The program exceeded $timeoutMs ms and was interrupted.';
  }

  @override
  String get errBusy => 'A run is already in progress.';

  @override
  String get errNotActive => 'Raw REPL inactive: connect first.';

  @override
  String get errSessionBroken =>
      'Session out of sync: reconnect to restore it.';

  @override
  String errUnexpectedAck(String hex) {
    return 'Unexpected reply instead of “OK”: $hex.';
  }

  @override
  String errUnexpectedCrcReply(String reply) {
    return 'Unexpected reply to the CRC computation: “$reply”.';
  }

  @override
  String errIntegrity(String path, int expectedSize, int actualSize) {
    return 'Corrupted transfer on $path: expected $expectedSize bytes, got $actualSize.';
  }

  @override
  String errProtocolOther(String message) {
    return 'Protocol error: $message';
  }

  @override
  String errStorageInvalidName(String name) {
    return 'Invalid name $name. Avoid the characters / \\ : * ? \" < > | and reserved names (CON, NUL…).';
  }

  @override
  String errStorageAlreadyExists(String name) {
    return '$name already exists.';
  }

  @override
  String errStorageNotFound(String name) {
    return '$name was not found.';
  }

  @override
  String errStorageOutsideProject(String name) {
    return 'Path refused $name: it would leave the project.';
  }

  @override
  String errStorageIo(String name, String cause) {
    return 'Storage error $name: $cause.';
  }

  @override
  String errEspSyncFailed(int attempts) {
    return 'The ESP bootloader does not answer ($attempts attempts). Check the cable, then hold the BOOT button while briefly pressing EN (RESET).';
  }

  @override
  String errEspRom(String command, String error) {
    return 'The ESP bootloader refused command 0x$command (error 0x$error).';
  }

  @override
  String errEspBadPacket(String hex) {
    return 'Unreadable answer from the ESP bootloader: $hex';
  }

  @override
  String errEspVerifyFailed(String expected, String actual) {
    return 'The flash does not match the file that was sent (expected MD5 $expected, read $actual). Try again; if it happens again, check the cable.';
  }

  @override
  String espImageFull(String chip, String offset) {
    return 'Full image for $chip (bootloader included): address set to $offset.';
  }

  @override
  String espImageApp(String chip, String offset) {
    return 'Application for $chip: address set to $offset.';
  }

  @override
  String espWrongOffset(String chip, String expected, String given) {
    return 'This file is a full image for $chip: it must be written at address $expected, not $given. Fix the address.';
  }

  @override
  String espWrongChip(String expected, String actual) {
    return 'This file is made for $expected, but the connected board is a $actual. Nothing was written.';
  }

  @override
  String get fwTitle => 'Official MicroPython firmware';

  @override
  String get fwHint =>
      'To install MicroPython on a blank board or go back to a clean firmware. The file comes straight from the official site and is only written to the board when you press “Flash”.';

  @override
  String get fwBoardLabel => 'Board';

  @override
  String get fwFind => 'Find the latest version';

  @override
  String get fwSearching => 'Looking for the latest version…';

  @override
  String fwFound(String version, String board) {
    return 'MicroPython $version for $board';
  }

  @override
  String fwDate(String date) {
    return 'Released on $date';
  }

  @override
  String fwSource(String host) {
    return 'Will be downloaded from $host:';
  }

  @override
  String get fwDownload => 'Download and use';

  @override
  String fwDownloading(int percent) {
    return 'Downloading… $percent%';
  }

  @override
  String get fwDownloadingUnknown => 'Downloading…';

  @override
  String fwDownloaded(String name, String amount) {
    return '$name downloaded ($amount): it is now the file to write, press “Flash”.';
  }

  @override
  String fwNoNetwork(String host, String cause) {
    return 'Cannot reach $host: check your Internet connection. ($cause)';
  }

  @override
  String fwNotFound(String board, String host) {
    return 'No stable version found for $board on $host.';
  }

  @override
  String fwBadStatus(String host, String status) {
    return 'The server $host answered $status.';
  }

  @override
  String fwTooLarge(String amount) {
    return 'File too large ($amount): download refused.';
  }

  @override
  String fwUntrusted(String host) {
    return 'Address refused: $host is not an official source.';
  }

  @override
  String errPicoboot(String command, String status) {
    return 'The board (BOOTSEL mode) refused command 0x$command (code $status).';
  }

  @override
  String errPicobootBadImage(String address) {
    return 'This file contains data the board cannot receive over USB (address 0x$address). It may not be made for an RP2040.';
  }

  @override
  String errPicobootVerify(String address) {
    return 'The flash read back at address 0x$address does not match the file. Try again; if it happens again, change the cable.';
  }

  @override
  String get flashBootselUsbFound => 'Board in BOOTSEL mode detected over USB.';

  @override
  String get flashPhasePermission =>
      'Allow NomadIDE to access the board in the window that appears…';

  @override
  String flashPhaseErasing(int percent) {
    return 'Erasing the flash… $percent%';
  }

  @override
  String flashPhaseVerifying(int percent) {
    return 'Checking the flash… $percent%';
  }

  @override
  String get flashUsbDenied =>
      'USB access denied. Try again and accept the permission request that appears.';

  @override
  String flashUsbInterrupted(String cause) {
    return '$cause The write was interrupted: the board may hold an incomplete program. Unplug it, hold BOOTSEL while plugging it back in, then try again.';
  }

  @override
  String get qkBarLabel => 'Typing shortcuts';

  @override
  String get qkUndo => 'Undo the last change';

  @override
  String get qkRedo => 'Redo the undone change';

  @override
  String get qkSymColon => 'colon';

  @override
  String get qkSymBraceOpen => 'opening brace';

  @override
  String get qkSymBraceClose => 'closing brace';

  @override
  String get qkSymParenOpen => 'opening parenthesis';

  @override
  String get qkSymParenClose => 'closing parenthesis';

  @override
  String get qkSymBracketOpen => 'opening bracket';

  @override
  String get qkSymBracketClose => 'closing bracket';

  @override
  String get qkSymDoubleQuote => 'double quote';

  @override
  String get qkSymSingleQuote => 'single quote';

  @override
  String get qkSymUnderscore => 'underscore';

  @override
  String get qkSymEquals => 'equals sign';

  @override
  String get qkSymHash => 'hash';

  @override
  String get qkSymComma => 'comma';

  @override
  String get qkSymDot => 'period';

  @override
  String get qkSymSemicolon => 'semicolon';

  @override
  String get qkSymLess => 'less than';

  @override
  String get qkSymGreater => 'greater than';

  @override
  String get qkSymSlash => 'slash';

  @override
  String get qkSymBackslash => 'backslash';

  @override
  String stepA11y(int number, int total, String title) {
    return 'Step $number of $total: $title';
  }

  @override
  String get stepDone => 'done';

  @override
  String get stepTodo => 'to do';

  @override
  String get stepShowDetails => 'Tap to change this step';

  @override
  String get stepHideDetails => 'Tap to collapse this step';

  @override
  String get advancedTitle => 'Advanced options';

  @override
  String espAdvancedSummary(String offset, int baud) {
    return 'Address $offset · $baud baud';
  }

  @override
  String get flashRunBlocked => 'Choose a file first to enable flashing.';

  @override
  String get mpConsoleLabel => 'Python code to run on the board';

  @override
  String edEditorLabel(String name) {
    return 'Code editor: $name';
  }

  @override
  String get navMicroPythonShort => 'Python';

  @override
  String espRoleBootloader(String chip, String offset) {
    return 'Bootloader for $chip: address $offset.';
  }

  @override
  String espRolePartitions(String offset) {
    return 'Partition table: address $offset.';
  }

  @override
  String espRoleOtaData(String offset) {
    return 'OTA boot data: address $offset.';
  }

  @override
  String espRoleAppFromTable(String chip, String offset) {
    return 'Application for $chip: address $offset, from the partition table.';
  }

  @override
  String get espRoleUnknown =>
      'Content not recognised: enter its write address.';

  @override
  String get espAddFile => 'Add a file';

  @override
  String espRemoveFile(String name) {
    return 'Remove $name';
  }

  @override
  String espPartsSummary(int count, String amount) {
    return '$count files · $amount';
  }

  @override
  String espPartOffsetLabel(String name) {
    return 'Address of $name';
  }

  @override
  String get espMultiHint =>
      'Arduino or ESP-IDF project: add the bootloader, the partition table and the application. Each address is worked out from the file; they are written in one go.';

  @override
  String espOverlap(String first, String second) {
    return '$first and $second overlap in flash memory: fix their addresses. Nothing was written.';
  }

  @override
  String espBadOffsetPart(String name, String value) {
    return 'Invalid address for $name: “$value”. Example: 0x10000.';
  }

  @override
  String espPhaseWritingPart(String name, int index, int count, int percent) {
    return 'Writing $name ($index/$count)… $percent%';
  }

  @override
  String espBaudSummary(int baud) {
    return '$baud baud';
  }

  @override
  String mpLibNoSpace(String name, String needed, String free) {
    return 'Not enough space on the board for $name: about $needed KB needed, $free KB left. Nothing was written.';
  }

  @override
  String mpLogLibraryInstalled(String name, int count, String dir) {
    return 'Library $name installed: $count file(s) in $dir.';
  }

  @override
  String get mpTabLibraries => 'Libraries';

  @override
  String get libSearchLabel => 'Search for a library';

  @override
  String get libSearchHint => 'e.g. ssd1306, dht, neopixel';

  @override
  String get libLoading => 'Loading the library list…';

  @override
  String get libOffline => 'Offline: list saved at the last connection.';

  @override
  String get libRetry => 'Try again';

  @override
  String libNoResult(String query) {
    return 'No library matches “$query”. Try a GitHub address below.';
  }

  @override
  String libVersionLicense(String version, String license) {
    return 'Version $version · License: $license';
  }

  @override
  String get libNoLicense => 'not stated';

  @override
  String get libInstall => 'Install';

  @override
  String libInstallTooltip(String name) {
    return 'Install $name on the board';
  }

  @override
  String get libConnectFirst =>
      'Connect a board (raw REPL) to install a library.';

  @override
  String libDownloading(String name) {
    return 'Downloading $name…';
  }

  @override
  String libWriting(int done, int total) {
    return 'Copying to the board: file $done of $total…';
  }

  @override
  String libInstalled(String name, int count, String module) {
    return '$name is installed ($count file(s) in /lib). Try “import $module” in the console.';
  }

  @override
  String get libGithubTitle => 'From GitHub or an address';

  @override
  String get libGithubLabel => 'Library address';

  @override
  String get libGithubHelper =>
      'github:author/repo (with a package.json), or the https address of a .py file';

  @override
  String get libInstalledTitle => 'Installed on the board';

  @override
  String get libInstalledEmpty => 'No library in /lib.';

  @override
  String get libRefreshInstalled => 'Refresh the list of installed libraries';

  @override
  String libRemoveTooltip(String name) {
    return 'Remove $name from the board';
  }

  @override
  String libRemoveConfirmTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String libRemoveConfirmBody(String name) {
    return 'The file or folder /lib/$name will be erased from the board.';
  }

  @override
  String libRemoved(String name) {
    return '$name was removed from the board.';
  }

  @override
  String get libSourceNote =>
      'Source: micropython-lib (micropython.org). Files are downloaded by this device then copied to the board: it needs neither Wi-Fi nor mip.';

  @override
  String libErrNetwork(String target) {
    return '$target: network unreachable. Check this device’s Internet connection.';
  }

  @override
  String libErrNotFound(String target) {
    return '$target: not found (neither in the micropython-lib index nor at this address).';
  }

  @override
  String libErrBadPackage(String target) {
    return '$target: the package description cannot be read.';
  }

  @override
  String libErrInsecure(String target) {
    return '$target: only https addresses are accepted.';
  }

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get themeSystem => 'Same as the system';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsEditor => 'Editor';

  @override
  String settingsFontSize(int size) {
    return 'Code text size: $size';
  }

  @override
  String get settingsWordWrap => 'Automatic line wrapping';

  @override
  String get settingsWordWrapHint => 'Long lines wrap instead of scrolling.';

  @override
  String get settingsMonitor => 'Serial monitor';

  @override
  String get settingsDefaultBaud => 'Default baud rate';

  @override
  String get settingsDefaultLineEnding => 'Default line ending';

  @override
  String get settingsDefaultTimestamps => 'Log timestamps';

  @override
  String get settingsHelp => 'Help';

  @override
  String get settingsDiagnostic => 'Export a diagnostic log';

  @override
  String get settingsDiagnosticHint =>
      'Versions, detected boards and latest errors, to attach to a bug report. Neither your projects nor the serial stream are included.';

  @override
  String settingsDiagnosticDone(String path) {
    return 'Log copied to the clipboard and saved: $path';
  }

  @override
  String settingsDiagnosticFailed(String cause) {
    return 'The log could not be saved: $cause';
  }

  @override
  String get settingsData => 'Data';

  @override
  String get settingsProjectsFolder => 'Projects folder';

  @override
  String get settingsCopyPath => 'Copy the path';

  @override
  String get settingsCopied => 'Copied to the clipboard.';

  @override
  String get settingsClearCache => 'Clear the library cache';

  @override
  String settingsCacheSize(String size) {
    return '$size of downloaded libraries, kept for offline work';
  }

  @override
  String get settingsCacheEmpty => 'No library in the cache';

  @override
  String get settingsCacheCleared => 'Library cache cleared.';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsSource => 'Source code';

  @override
  String get settingsLicenses => 'Open source component licences';

  @override
  String get settingsLicensesHint =>
      'Libraries used by NomadIDE and their licences';

  @override
  String get obSkip => 'Skip';

  @override
  String get obNext => 'Next';

  @override
  String get obBack => 'Back';

  @override
  String obProgress(int number, int total) {
    return 'Step $number of $total';
  }

  @override
  String get obWelcomeTitle => 'Welcome to NomadIDE';

  @override
  String get obPlugTitle => 'Plug in your board';

  @override
  String get tourFinish => 'Finish';

  @override
  String get tourWelcomeBody =>
      'Program your ESP32 and RP2040 boards (Pico, Badger 2040) in MicroPython, from your phone or your computer, with nothing else to install. This tour shows where each tool is; it takes a minute and you can skip it at any time.';

  @override
  String get tourPlugBody =>
      'On a computer, a USB cable is enough. On a phone, use an OTG adapter: Android then asks for access to the board, accept and tick “always”. Detected boards appear in this list; the refresh button reads it again. A charge-only cable carries no data: try another one if the board does not appear.';

  @override
  String get tourMonitorBody =>
      'Read everything the board writes on its serial line here, and send it text. The best way to see what it is doing.';

  @override
  String get tourPythonBody =>
      'The board’s MicroPython console, its files and its libraries. This is where you send a program and run it.';

  @override
  String get tourEditorBody =>
      'Write and save your programs (MicroPython or Arduino C/C++). Your projects stay on your device.';

  @override
  String get tourFlashBody =>
      'Install MicroPython on the board, or a compiled program. Done once per board, or to switch language.';

  @override
  String get tourSettingsBody =>
      'Language, theme, compilation… and “Take the guided tour again” to restart this tour whenever you like.';

  @override
  String get tourFirstBody =>
      'Tap “Connect” to talk to the board, then type print(\"Hello\") in the console and tap “Run”: the board answers in the log. No answer? It may not have MicroPython yet: Flash tab, “Official MicroPython firmware”.';

  @override
  String get tourTapHint => 'Tap the highlighted area to continue.';

  @override
  String get tourTryHint => 'Try it: this element is live.';

  @override
  String get obFirstTitle => 'Your first program';

  @override
  String get settingsTutorial => 'Take the guided tour again';

  @override
  String get settingsTutorialHint => 'The parts of the app, step by step';

  @override
  String get updTitle => 'Updates';

  @override
  String get updChecking => 'Looking for a new version…';

  @override
  String updUpToDate(String version) {
    return 'You have the latest version ($version).';
  }

  @override
  String updAvailable(String version) {
    return 'NomadIDE $version is available: tap to open it on GitHub.';
  }

  @override
  String get updFailed => 'Cannot check right now (no network?).';

  @override
  String get updUnknown => 'Not checked yet.';

  @override
  String get updCheckNow => 'Check now';

  @override
  String get updAuto => 'Check at startup';

  @override
  String get updAutoHint =>
      'A single request, to the public list of versions on GitHub; nothing about you or your device is sent.';

  @override
  String updSnack(String version) {
    return 'NomadIDE $version is available.';
  }

  @override
  String get updSnackAction => 'View';

  @override
  String get linkOpen => 'Open in the browser';

  @override
  String get linkOpenFailed =>
      'Cannot open the link: the address was copied to the clipboard.';

  @override
  String get settingsCompile => 'Cloud compilation';

  @override
  String get settingsCompileHint =>
      'A service compiles your C/C++ code for boards. Nothing is sent until you start a compilation.';

  @override
  String get settingsCompileUrl => 'Service address';

  @override
  String get settingsCompileUrlInvalid =>
      'Invalid address: use https://… (http:// is only accepted on your local network).';

  @override
  String get settingsCompileToken => 'Access token';

  @override
  String get settingsCompileTokenShow => 'Show token';

  @override
  String get settingsCompileTokenHide => 'Hide token';

  @override
  String get settingsCompileTest => 'Test connection';

  @override
  String get settingsCompileTesting => 'Testing…';

  @override
  String settingsCompileTestOk(String version) {
    return 'Connected: service $version, token accepted.';
  }

  @override
  String get edLibrariesTooltip => 'Arduino libraries';

  @override
  String get ccTooltip => 'Compile in the cloud';

  @override
  String get ccTitle => 'Compile project';

  @override
  String ccProject(String name) {
    return 'Project: $name';
  }

  @override
  String get ccBoard => 'Board';

  @override
  String get ccCompile => 'Compile';

  @override
  String get ccCancel => 'Cancel compilation';

  @override
  String get ccNeedSetupTitle => 'Service not set up';

  @override
  String get ccNeedSetupBody =>
      'Enter the compilation service address and your token in the settings.';

  @override
  String get ccOpenSettings => 'Open settings';

  @override
  String get ccModeLocal => 'On this computer';

  @override
  String get ccModeCloud => 'Server';

  @override
  String get ccLocalHost => 'This computer';

  @override
  String get ccLocalNeedTitle => 'Build tools to install';

  @override
  String ccLocalNeedBody(String size) {
    return 'To build on this computer, the app downloads arduino-cli and the ESP32 and RP2040 cores (about $size) and keeps them in its own folder. After that, building works offline and your code is never sent anywhere.';
  }

  @override
  String get ccLocalInstall => 'Install';

  @override
  String get ccLocalStepCli => 'Downloading arduino-cli…';

  @override
  String get ccLocalStepIndex => 'Updating the board index…';

  @override
  String ccLocalStepCore(String core, int done, int total) {
    return 'Installing core $core ($done of $total)…';
  }

  @override
  String ccLocalFailed(String detail) {
    return 'Installation failed: $detail';
  }

  @override
  String get ccLocalUnsupported =>
      'This computer is not supported for local builds: use the server.';

  @override
  String get settingsLocalToolchain => 'Local build tools';

  @override
  String get settingsLocalToolchainReady =>
      'Installed: arduino-cli and the ESP32 and RP2040 cores.';

  @override
  String get settingsLocalToolchainMissing =>
      'Not installed. Install them from the build sheet with “On this computer”.';

  @override
  String get settingsLocalToolchainRemove => 'Uninstall';

  @override
  String get settingsLocalToolchainRemoveTitle =>
      'Uninstall the local build tools?';

  @override
  String settingsLocalToolchainRemoveBody(String size) {
    return 'Frees about $size of disk space. Your projects are not affected, and the tools can be reinstalled from the build sheet.';
  }

  @override
  String get ccPhasePackaging => 'Preparing the project…';

  @override
  String get ccPhaseUploading => 'Sending to the service…';

  @override
  String ccPhaseQueued(int position) {
    return 'Queued: position $position';
  }

  @override
  String get ccPhaseRunning => 'Compiling…';

  @override
  String ccSucceeded(int seconds) {
    return 'Compilation succeeded in $seconds s';
  }

  @override
  String get ccFailed => 'Compilation failed';

  @override
  String get ccCancelled => 'Compilation cancelled';

  @override
  String ccErrorCount(int count) {
    return 'Errors: $count';
  }

  @override
  String ccWarningCount(int count) {
    return 'Warnings: $count';
  }

  @override
  String get ccDiagnostics => 'Errors and warnings';

  @override
  String ccOpenFile(String file, int line) {
    return 'Open $file, line $line';
  }

  @override
  String get ccLog => 'Compiler log';

  @override
  String get ccFlash => 'Send to the Flasher';

  @override
  String get ccFlashWorking => 'Downloading the binary…';

  @override
  String get ccConsentTitle => 'Send this code to the server?';

  @override
  String ccConsentBody(String project, int files, String size, String host) {
    return 'Project “$project” ($files files, $size) will be sent to $host to be compiled. The server does not keep your code after compilation; the binaries stay available for 30 minutes.';
  }

  @override
  String get ccConsentSend => 'Send and compile';

  @override
  String get ccProbNotConfigured => 'No compilation service is set up.';

  @override
  String get ccProbBadUrl =>
      'The service address is invalid: use https://… (http:// is only accepted on your local network).';

  @override
  String get ccProbUnreachable =>
      'The compilation service cannot be reached. Check your connection and the address in the settings.';

  @override
  String get ccProbTimeout => 'The service did not answer in time.';

  @override
  String get ccProbUnauthorized => 'Token refused: check it in the settings.';

  @override
  String ccProbRejected(String detail) {
    return 'The service refused the project: $detail';
  }

  @override
  String ccProbTooLarge(String limit) {
    return 'Project too large for the service (limit: $limit).';
  }

  @override
  String get ccProbQueueFull => 'The service is busy: try again in a moment.';

  @override
  String get ccProbExpired =>
      'This result is no longer available (binaries are only kept for 30 minutes). Compile again.';

  @override
  String get ccProbBadResponse => 'Unexpected answer from the service.';

  @override
  String get ccProbUnsupported =>
      'This compile service does not know this feature: it is probably older than the app. Update it (see the service README).';

  @override
  String get ccProbNoSketch =>
      'This project has no .ino file at its root: the service needs one to compile.';

  @override
  String ccProbSeveralSketches(String files) {
    return 'Several .ino files at the root ($files): keep only one.';
  }

  @override
  String get ccProbSaveFailed =>
      'Could not save your changes before compiling.';

  @override
  String ccProbReadFailed(String name) {
    return 'Could not read the project ($name).';
  }

  @override
  String get ccProbDownloadFailed => 'Could not download the binary.';

  @override
  String get ccProbChecksum =>
      'The downloaded binary is corrupted (different checksum): compile again.';

  @override
  String get prKindLabel => 'Project type';

  @override
  String get prKindMicroPython => 'MicroPython';

  @override
  String get prKindMicroPythonHint =>
      'Python code that runs directly on the board.';

  @override
  String get prKindArduino => 'Arduino C/C++';

  @override
  String get prKindArduinoHint =>
      'An .ino sketch compiled by the cloud compilation service, with a Blink example to start from.';

  @override
  String get prSketchBlinkComment => 'Blink: flashes the board\'s LED.';

  @override
  String get ccProbLibrariesUnavailable =>
      'The service’s library catalogue is not loaded yet: try again in a moment.';

  @override
  String get alButton => 'Libraries';

  @override
  String alButtonCount(int count) {
    return 'Libraries ($count)';
  }

  @override
  String get alTitle => 'Arduino libraries';

  @override
  String get alProjectSection => 'In this project';

  @override
  String get alNoneYet =>
      'No library added. Search below, or scan the project’s #include lines.';

  @override
  String alDependencies(String names) {
    return 'Dependencies: $names';
  }

  @override
  String alRemove(String name) {
    return 'Remove $name';
  }

  @override
  String alVersion(String version) {
    return 'Version $version';
  }

  @override
  String get alChangeVersion => 'Change version';

  @override
  String get alSearchLabel => 'Search for a library';

  @override
  String get alSearchHint => 'Name, sensor, display…';

  @override
  String get alSearching => 'Searching…';

  @override
  String alResultsCount(int shown, int total) {
    return '$shown of $total results';
  }

  @override
  String get alNoResults => 'No library matches.';

  @override
  String get alAdd => 'Add';

  @override
  String alAddLibrary(String name) {
    return 'Add $name';
  }

  @override
  String get alAdded => 'Added';

  @override
  String get alLicenseUnknown => 'License not stated';

  @override
  String alLicense(String license) {
    return 'License: $license';
  }

  @override
  String alAuthor(String author) {
    return 'By $author';
  }

  @override
  String get alVersionPick => 'Version';

  @override
  String alVersionLatest(String version) {
    return '$version (latest)';
  }

  @override
  String get alLoadingVersions => 'Loading versions…';

  @override
  String get alExamplesButton => 'See examples';

  @override
  String alExamplesTitle(String name) {
    return 'Examples from $name';
  }

  @override
  String get alExamplesLoading => 'Loading examples…';

  @override
  String get alExamplesNone => 'This library does not provide any example.';

  @override
  String alExamplesHint(String version) {
    return 'Choosing an example creates a new project: its files, the board selected on the previous screen and this library (version $version).';
  }

  @override
  String alExampleCreate(String name) {
    return 'Create a project from the example $name';
  }

  @override
  String alExampleCreated(String project) {
    return 'Project “$project” created from the example.';
  }

  @override
  String get alScan => 'Scan the project’s #include lines';

  @override
  String get alScanning => 'Scanning the project…';

  @override
  String get alSuggestionsTitle => 'Libraries to add';

  @override
  String alSuggestionBody(String header) {
    return 'The project includes $header, which no added library provides.';
  }

  @override
  String alSuggestionNone(String header) {
    return 'No library found for $header.';
  }

  @override
  String get alConfirmed => 'Contains this header';

  @override
  String get alGuess => 'Suggested from its name';

  @override
  String get alAllProvided =>
      'Every #include of the project is provided, by the board or by a library.';

  @override
  String get alMissingTitle => 'Missing library?';

  @override
  String alMissingBody(String header) {
    return '$header was not found.';
  }

  @override
  String get alAddAndCompile => 'Add and compile';

  @override
  String get settingsAgent => 'AI agent';

  @override
  String get aiHint =>
      'An assistant that helps you write, compile and fix your code, using your own account with an AI provider. Nothing is sent until you turn it on.';

  @override
  String get aiEnable => 'Turn on the AI agent';

  @override
  String get aiEnableHint =>
      'Requests are billed by the provider, on your account.';

  @override
  String get aiConsentTitle => 'Turn on the AI agent?';

  @override
  String aiConsentBody(String host) {
    return 'When you write to the agent, NomadIDE will send $host your messages, the parts of your project files needed for the answer, compile errors and, if you allow it, the serial monitor output. Nothing is sent before your first message. The provider bills requests to your account.';
  }

  @override
  String aiConsentLocal(String host) {
    return 'The model runs on this computer ($host): your messages and code stay on your machine.';
  }

  @override
  String get aiConsentConfirm => 'Turn on';

  @override
  String get aiProvider => 'Provider';

  @override
  String get aiProviderAnthropic => 'Anthropic (Claude)';

  @override
  String get aiProviderOpenai =>
      'OpenAI-compatible (OpenAI, Mistral, OpenRouter…)';

  @override
  String get aiProviderOllama => 'Ollama (local model)';

  @override
  String get aiBaseUrl => 'API address';

  @override
  String get aiKey => 'API key';

  @override
  String get aiKeyShow => 'Show key';

  @override
  String get aiKeyHide => 'Hide key';

  @override
  String get aiKeyStored => 'Key saved in the system vault.';

  @override
  String get aiKeyNotStored =>
      'The system vault refused the key: it only lasts for this session.';

  @override
  String get aiModel => 'Model';

  @override
  String get aiModelHint => 'Test the key to get the list of models.';

  @override
  String get aiEffort => 'Reasoning effort';

  @override
  String get aiEffortHint =>
      'More effort: better answers on hard problems, but more tokens used.';

  @override
  String get aiEffortLow => 'Low';

  @override
  String get aiEffortMedium => 'Medium';

  @override
  String get aiEffortHigh => 'High';

  @override
  String get aiEffortXhigh => 'Very high';

  @override
  String get aiEffortMax => 'Maximum';

  @override
  String get aiTest => 'Test the key';

  @override
  String get aiTesting => 'Testing…';

  @override
  String aiTestOk(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count models available',
      one: '1 model available',
    );
    return 'Key accepted: $_temp0.';
  }

  @override
  String get aiErrUnauthorized => 'The provider refused the key.';

  @override
  String get aiErrNotFound => 'Address or model not found at the provider.';

  @override
  String get aiErrRateLimited =>
      'Too many requests, or no credit left at the provider.';

  @override
  String aiErrBilling(String message) {
    return 'Your account can’t use this model (the provider requires a subscription or credit). Choose another model in the settings. Details: $message';
  }

  @override
  String get aiErrUnavailable =>
      'The provider is overloaded or unavailable. Try again in a moment.';

  @override
  String aiErrBadRequest(String message) {
    return 'The provider refused the request: $message';
  }

  @override
  String get aiErrNetwork =>
      'Can’t reach the provider. Check the connection, or that Ollama is running.';

  @override
  String aiErrProtocol(String detail) {
    return 'Unexpected answer from the provider: $detail';
  }

  @override
  String get agentTitle => 'AI agent';

  @override
  String get agentClose => 'Close the agent';

  @override
  String get agentNew => 'New conversation';

  @override
  String get agentInputHint => 'Ask about your code…';

  @override
  String get agentSend => 'Send';

  @override
  String get agentStop => 'Stop the answer';

  @override
  String get agentEmpty =>
      'Ask about the open file, a compile error or your wiring. The agent gets the open file, the project\'s board and the errors of the last compilation.';

  @override
  String get agentSuggestExplain => 'Explain this code';

  @override
  String get agentSuggestFix => 'Why doesn’t it compile?';

  @override
  String get agentExplainErrorPrompt =>
      'Explain the compile error and how to fix it.';

  @override
  String get agentWithContext => 'Attach the file, board and errors';

  @override
  String agentAttached(String summary) {
    return 'Attached: $summary';
  }

  @override
  String agentErrorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errors',
      one: '1 error',
    );
    return '$_temp0';
  }

  @override
  String get agentDisabledTitle => 'The AI agent is off';

  @override
  String get agentDisabledBody =>
      'Turn it on in the settings and choose your provider. Your key stays on this device.';

  @override
  String get agentNotReadyTitle => 'The AI agent isn’t ready';

  @override
  String get agentNotReadyBody =>
      'Enter the key and the model in the settings.';

  @override
  String get agentOpenSettings => 'Open settings';

  @override
  String get agentThinking => 'The agent is thinking…';

  @override
  String get agentStopped => 'Answer stopped.';

  @override
  String get agentRefused => 'The provider declined to answer this request.';

  @override
  String get agentTruncated =>
      'Answer cut off: it was longer than the maximum length.';

  @override
  String agentTokens(int input, int output) {
    return '$input tokens sent · $output received';
  }

  @override
  String get agentCopy => 'Copy';

  @override
  String get agentCopied => 'Copied.';

  @override
  String get ccAskAgent => 'Explain with the agent';
}
