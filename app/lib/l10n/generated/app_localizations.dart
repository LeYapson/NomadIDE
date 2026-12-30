import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr')
  ];

  /// No description provided for @appTitle.
  ///
  /// In fr, this message translates to:
  /// **'NomadIDE'**
  String get appTitle;

  /// No description provided for @navMonitor.
  ///
  /// In fr, this message translates to:
  /// **'Moniteur'**
  String get navMonitor;

  /// No description provided for @navMicroPython.
  ///
  /// In fr, this message translates to:
  /// **'MicroPython'**
  String get navMicroPython;

  /// No description provided for @navEditor.
  ///
  /// In fr, this message translates to:
  /// **'Éditeur'**
  String get navEditor;

  /// No description provided for @navSettings.
  ///
  /// In fr, this message translates to:
  /// **'Réglages'**
  String get navSettings;

  /// No description provided for @settingsTitle.
  ///
  /// In fr, this message translates to:
  /// **'NomadIDE · Réglages'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get settingsLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In fr, this message translates to:
  /// **'Langue du système'**
  String get languageSystem;

  /// No description provided for @languageFrench.
  ///
  /// In fr, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageEnglish.
  ///
  /// In fr, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @commonCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get commonCancel;

  /// No description provided for @commonOk.
  ///
  /// In fr, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonCreate.
  ///
  /// In fr, this message translates to:
  /// **'Créer'**
  String get commonCreate;

  /// No description provided for @commonRename.
  ///
  /// In fr, this message translates to:
  /// **'Renommer'**
  String get commonRename;

  /// No description provided for @commonDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get commonDelete;

  /// No description provided for @commonSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get commonSave;

  /// No description provided for @commonClose.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get commonClose;

  /// No description provided for @commonReplace.
  ///
  /// In fr, this message translates to:
  /// **'Remplacer'**
  String get commonReplace;

  /// No description provided for @bytesB.
  ///
  /// In fr, this message translates to:
  /// **'{count} o'**
  String bytesB(int count);

  /// No description provided for @bytesKb.
  ///
  /// In fr, this message translates to:
  /// **'{value} Ko'**
  String bytesKb(String value);

  /// No description provided for @bytesMb.
  ///
  /// In fr, this message translates to:
  /// **'{value} Mo'**
  String bytesMb(String value);

  /// No description provided for @monTitle.
  ///
  /// In fr, this message translates to:
  /// **'NomadIDE · Moniteur série'**
  String get monTitle;

  /// No description provided for @monStatusConnected.
  ///
  /// In fr, this message translates to:
  /// **'Connecté'**
  String get monStatusConnected;

  /// No description provided for @monStatusConnecting.
  ///
  /// In fr, this message translates to:
  /// **'Connexion…'**
  String get monStatusConnecting;

  /// No description provided for @monStatusDisconnected.
  ///
  /// In fr, this message translates to:
  /// **'Déconnecté'**
  String get monStatusDisconnected;

  /// No description provided for @monTransportTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Transport : {name}'**
  String monTransportTooltip(String name);

  /// No description provided for @transportDesktop.
  ///
  /// In fr, this message translates to:
  /// **'Port série (libserialport)'**
  String get transportDesktop;

  /// No description provided for @transportAndroidUsb.
  ///
  /// In fr, this message translates to:
  /// **'USB OTG (Android)'**
  String get transportAndroidUsb;

  /// No description provided for @transportSimulated.
  ///
  /// In fr, this message translates to:
  /// **'Simulateur'**
  String get transportSimulated;

  /// No description provided for @transportUnsupported.
  ///
  /// In fr, this message translates to:
  /// **'Non pris en charge'**
  String get transportUnsupported;

  /// No description provided for @monBoardLabel.
  ///
  /// In fr, this message translates to:
  /// **'Carte'**
  String get monBoardLabel;

  /// No description provided for @monNoBoardDetected.
  ///
  /// In fr, this message translates to:
  /// **'Aucune carte détectée'**
  String get monNoBoardDetected;

  /// No description provided for @monChooseBoard.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une carte'**
  String get monChooseBoard;

  /// No description provided for @monRefreshList.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser la liste'**
  String get monRefreshList;

  /// No description provided for @monBaudLabel.
  ///
  /// In fr, this message translates to:
  /// **'Débit (bauds)'**
  String get monBaudLabel;

  /// No description provided for @monConnect.
  ///
  /// In fr, this message translates to:
  /// **'Connecter'**
  String get monConnect;

  /// No description provided for @monConnecting.
  ///
  /// In fr, this message translates to:
  /// **'Connexion…'**
  String get monConnecting;

  /// No description provided for @monDisconnect.
  ///
  /// In fr, this message translates to:
  /// **'Déconnecter'**
  String get monDisconnect;

  /// No description provided for @monDtrTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Data Terminal Ready'**
  String get monDtrTooltip;

  /// No description provided for @monRtsTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Request To Send'**
  String get monRtsTooltip;

  /// No description provided for @monResetTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Reset matériel via RTS (cartes ESP32/ESP8266 à circuit auto-reset)'**
  String get monResetTooltip;

  /// No description provided for @monBootloader.
  ///
  /// In fr, this message translates to:
  /// **'Bootloader'**
  String get monBootloader;

  /// No description provided for @monBootloaderTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Séquence esptool : redémarre l’ESP32 en mode téléchargement'**
  String get monBootloaderTooltip;

  /// No description provided for @monCtrlCTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Interrompre le programme (MicroPython)'**
  String get monCtrlCTooltip;

  /// No description provided for @monCtrlDTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Soft reboot (MicroPython)'**
  String get monCtrlDTooltip;

  /// No description provided for @monHex.
  ///
  /// In fr, this message translates to:
  /// **'HEX'**
  String get monHex;

  /// No description provided for @monHexTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Afficher les octets en hexadécimal'**
  String get monHexTooltip;

  /// No description provided for @monTimestamp.
  ///
  /// In fr, this message translates to:
  /// **'Horodatage'**
  String get monTimestamp;

  /// No description provided for @monClear.
  ///
  /// In fr, this message translates to:
  /// **'Effacer'**
  String get monClear;

  /// No description provided for @monByteCounters.
  ///
  /// In fr, this message translates to:
  /// **'RX {rx} · TX {tx}'**
  String monByteCounters(String rx, String tx);

  /// No description provided for @monInputHintConnected.
  ///
  /// In fr, this message translates to:
  /// **'Commande… (Entrée pour envoyer, ↑/↓ historique)'**
  String get monInputHintConnected;

  /// No description provided for @monInputHintDisconnected.
  ///
  /// In fr, this message translates to:
  /// **'Connectez une carte'**
  String get monInputHintDisconnected;

  /// No description provided for @monLineEndingTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Fin de ligne ajoutée à l’envoi'**
  String get monLineEndingTooltip;

  /// No description provided for @monLineEndingNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune'**
  String get monLineEndingNone;

  /// No description provided for @monSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get monSend;

  /// No description provided for @monEmptyLog.
  ///
  /// In fr, this message translates to:
  /// **'Connectez une carte : le flux série s’affichera ici.'**
  String get monEmptyLog;

  /// No description provided for @monLogEnumerationFailed.
  ///
  /// In fr, this message translates to:
  /// **'Énumération des ports impossible : {error}'**
  String monLogEnumerationFailed(String error);

  /// No description provided for @monLogAttached.
  ///
  /// In fr, this message translates to:
  /// **'Branché : {name}'**
  String monLogAttached(String name);

  /// No description provided for @monLogDetached.
  ///
  /// In fr, this message translates to:
  /// **'Débranché : {name}'**
  String monLogDetached(String name);

  /// No description provided for @monLogConnectedTo.
  ///
  /// In fr, this message translates to:
  /// **'Connecté à {name} ({config})'**
  String monLogConnectedTo(String name, String config);

  /// No description provided for @monLogConnectFailed.
  ///
  /// In fr, this message translates to:
  /// **'Connexion impossible : {error}'**
  String monLogConnectFailed(String error);

  /// No description provided for @monLogDisconnected.
  ///
  /// In fr, this message translates to:
  /// **'Déconnecté.'**
  String get monLogDisconnected;

  /// No description provided for @monLogDeviceLost.
  ///
  /// In fr, this message translates to:
  /// **'La carte a été débranchée.'**
  String get monLogDeviceLost;

  /// No description provided for @monLogConnectionError.
  ///
  /// In fr, this message translates to:
  /// **'Connexion interrompue par une erreur.'**
  String get monLogConnectionError;

  /// No description provided for @monLogBaud.
  ///
  /// In fr, this message translates to:
  /// **'Débit : {baud} bauds'**
  String monLogBaud(String baud);

  /// No description provided for @monLogReset.
  ///
  /// In fr, this message translates to:
  /// **'Reset matériel (impulsion RTS → EN)'**
  String get monLogReset;

  /// No description provided for @monLogBootloader.
  ///
  /// In fr, this message translates to:
  /// **'Séquence bootloader ESP envoyée : la ROM attend esptool'**
  String get monLogBootloader;

  /// No description provided for @mpTitle.
  ///
  /// In fr, this message translates to:
  /// **'NomadIDE · MicroPython'**
  String get mpTitle;

  /// No description provided for @mpTabConsole.
  ///
  /// In fr, this message translates to:
  /// **'Console'**
  String get mpTabConsole;

  /// No description provided for @mpTabFiles.
  ///
  /// In fr, this message translates to:
  /// **'Fichiers'**
  String get mpTabFiles;

  /// No description provided for @mpConnectRawRepl.
  ///
  /// In fr, this message translates to:
  /// **'Connecter (raw REPL)'**
  String get mpConnectRawRepl;

  /// No description provided for @mpTransferLine.
  ///
  /// In fr, this message translates to:
  /// **'{arrow} {name} · {done} / {total} o'**
  String mpTransferLine(String arrow, String name, int done, int total);

  /// No description provided for @mpParentFolder.
  ///
  /// In fr, this message translates to:
  /// **'Dossier parent'**
  String get mpParentFolder;

  /// No description provided for @mpRefresh.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser'**
  String get mpRefresh;

  /// No description provided for @mpNewFile.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau fichier'**
  String get mpNewFile;

  /// No description provided for @mpNewFolder.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau dossier'**
  String get mpNewFolder;

  /// No description provided for @mpUploadFromProject.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer sur la carte un fichier d’un projet'**
  String get mpUploadFromProject;

  /// No description provided for @mpSelfTest.
  ///
  /// In fr, this message translates to:
  /// **'Test de transfert (débit et intégrité)'**
  String get mpSelfTest;

  /// No description provided for @mpFolderEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Dossier vide'**
  String get mpFolderEmpty;

  /// No description provided for @mpNotConnected.
  ///
  /// In fr, this message translates to:
  /// **'Non connecté'**
  String get mpNotConnected;

  /// No description provided for @mpRunFile.
  ///
  /// In fr, this message translates to:
  /// **'Exécuter ce fichier'**
  String get mpRunFile;

  /// No description provided for @mpActions.
  ///
  /// In fr, this message translates to:
  /// **'Actions'**
  String get mpActions;

  /// No description provided for @mpMenuRename.
  ///
  /// In fr, this message translates to:
  /// **'Renommer…'**
  String get mpMenuRename;

  /// No description provided for @mpMenuDownload.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger vers un projet…'**
  String get mpMenuDownload;

  /// No description provided for @mpMenuDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer…'**
  String get mpMenuDelete;

  /// No description provided for @mpRenameOnBoardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Renommer sur la carte'**
  String get mpRenameOnBoardTitle;

  /// No description provided for @mpNewName.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau nom'**
  String get mpNewName;

  /// No description provided for @mpReplaceFileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Remplacer le fichier ?'**
  String get mpReplaceFileTitle;

  /// No description provided for @mpReplaceFileMessage.
  ///
  /// In fr, this message translates to:
  /// **'« {name} » existe déjà dans {folder} sur la carte. Il sera remplacé.'**
  String mpReplaceFileMessage(String name, String folder);

  /// No description provided for @mpDownloadTitle.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger vers un projet'**
  String get mpDownloadTitle;

  /// No description provided for @mpDownload.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger'**
  String get mpDownload;

  /// No description provided for @mpBinaryFile.
  ///
  /// In fr, this message translates to:
  /// **'Fichier binaire ({bytes} octets) : aucun aperçu disponible.'**
  String mpBinaryFile(int bytes);

  /// No description provided for @mpNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get mpNameLabel;

  /// No description provided for @mpContentLabel.
  ///
  /// In fr, this message translates to:
  /// **'Contenu'**
  String get mpContentLabel;

  /// No description provided for @mpNewFileSample.
  ///
  /// In fr, this message translates to:
  /// **'print(\"fichier de test\")\n'**
  String get mpNewFileSample;

  /// No description provided for @mpWriteToBoard.
  ///
  /// In fr, this message translates to:
  /// **'Écrire sur la carte'**
  String get mpWriteToBoard;

  /// No description provided for @mpDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer {name} ?'**
  String mpDeleteTitle(String name);

  /// No description provided for @mpDeleteWarning.
  ///
  /// In fr, this message translates to:
  /// **'Cette action est définitive.'**
  String get mpDeleteWarning;

  /// No description provided for @mpImageTitle.
  ///
  /// In fr, this message translates to:
  /// **'{name} ({bytes} octets)'**
  String mpImageTitle(String name, int bytes);

  /// No description provided for @mpImageUnreadable.
  ///
  /// In fr, this message translates to:
  /// **'Image illisible ou format non pris en charge.'**
  String get mpImageUnreadable;

  /// No description provided for @mpConsoleHint.
  ///
  /// In fr, this message translates to:
  /// **'Code MicroPython (Ctrl+Entrée pour exécuter)'**
  String get mpConsoleHint;

  /// No description provided for @mpStop.
  ///
  /// In fr, this message translates to:
  /// **'Arrêter'**
  String get mpStop;

  /// No description provided for @mpRun.
  ///
  /// In fr, this message translates to:
  /// **'Exécuter'**
  String get mpRun;

  /// No description provided for @mpDefaultCode.
  ///
  /// In fr, this message translates to:
  /// **'print(\"Bonjour depuis NomadIDE\")'**
  String get mpDefaultCode;

  /// No description provided for @snippetMemory.
  ///
  /// In fr, this message translates to:
  /// **'mémoire'**
  String get snippetMemory;

  /// No description provided for @snippetError.
  ///
  /// In fr, this message translates to:
  /// **'erreur'**
  String get snippetError;

  /// No description provided for @snippetLoop.
  ///
  /// In fr, this message translates to:
  /// **'boucle 3 s'**
  String get snippetLoop;

  /// No description provided for @snippetInfinite.
  ///
  /// In fr, this message translates to:
  /// **'boucle infinie'**
  String get snippetInfinite;

  /// No description provided for @qkTabTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Insérer une indentation'**
  String get qkTabTooltip;

  /// No description provided for @qkInsert.
  ///
  /// In fr, this message translates to:
  /// **'Insérer {symbol}'**
  String qkInsert(String symbol);

  /// No description provided for @qkCtrlCTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Interrompre le programme en cours'**
  String get qkCtrlCTooltip;

  /// No description provided for @qkCtrlDTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Redémarrer l’interpréteur (soft reset)'**
  String get qkCtrlDTooltip;

  /// No description provided for @mpLogPortOpened.
  ///
  /// In fr, this message translates to:
  /// **'Port ouvert : {name}'**
  String mpLogPortOpened(String name);

  /// No description provided for @mpLogRawActive.
  ///
  /// In fr, this message translates to:
  /// **'Raw REPL actif.'**
  String get mpLogRawActive;

  /// No description provided for @mpLogDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminé.'**
  String get mpLogDone;

  /// No description provided for @mpLogDoneWithError.
  ///
  /// In fr, this message translates to:
  /// **'Terminé avec erreur.'**
  String get mpLogDoneWithError;

  /// No description provided for @mpLogSoftResetting.
  ///
  /// In fr, this message translates to:
  /// **'Redémarrage logiciel…'**
  String get mpLogSoftResetting;

  /// No description provided for @mpLogSoftReset.
  ///
  /// In fr, this message translates to:
  /// **'Interpréteur redémarré.'**
  String get mpLogSoftReset;

  /// No description provided for @mpLogSelfTestStart.
  ///
  /// In fr, this message translates to:
  /// **'Test de transfert : {kb} Ko, CRC32 vérifié par la carte.'**
  String mpLogSelfTestStart(String kb);

  /// No description provided for @mpLogSelfTestRow.
  ///
  /// In fr, this message translates to:
  /// **'· morceaux de {chunk} o : écriture {write}, lecture {read}, {verdict}'**
  String mpLogSelfTestRow(
      String chunk, String write, String read, String verdict);

  /// No description provided for @mpSelfTestSame.
  ///
  /// In fr, this message translates to:
  /// **'relecture identique ✓'**
  String get mpSelfTestSame;

  /// No description provided for @mpSelfTestDiff.
  ///
  /// In fr, this message translates to:
  /// **'RELECTURE DIFFÉRENTE ✗'**
  String get mpSelfTestDiff;

  /// No description provided for @mpLogSelfTestFail.
  ///
  /// In fr, this message translates to:
  /// **'· morceaux de {chunk} o : ÉCHEC ✗ {error}'**
  String mpLogSelfTestFail(String chunk, String error);

  /// No description provided for @mpLogSelfTestDone.
  ///
  /// In fr, this message translates to:
  /// **'Test de transfert terminé.'**
  String get mpLogSelfTestDone;

  /// No description provided for @mpRate.
  ///
  /// In fr, this message translates to:
  /// **'{kbps} Ko/s ({secs} s)'**
  String mpRate(String kbps, String secs);

  /// No description provided for @mpLogRead.
  ///
  /// In fr, this message translates to:
  /// **'Lu {path} ({bytes} octets)'**
  String mpLogRead(String path, int bytes);

  /// No description provided for @mpLogWritten.
  ///
  /// In fr, this message translates to:
  /// **'Écrit {path} ({bytes} octets, CRC32 vérifié)'**
  String mpLogWritten(String path, int bytes);

  /// No description provided for @mpLogDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Supprimé {path}'**
  String mpLogDeleted(String path);

  /// No description provided for @mpLogRenamed.
  ///
  /// In fr, this message translates to:
  /// **'Renommé {from} en {to}'**
  String mpLogRenamed(String from, String to);

  /// No description provided for @mpLogLocalReadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Lecture locale impossible : « {name} »'**
  String mpLogLocalReadFailed(String name);

  /// No description provided for @mpLogDownloadCorrupt.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement corrompu : {received} octets reçus pour {expected} attendus.'**
  String mpLogDownloadCorrupt(String received, String expected);

  /// No description provided for @mpLogLocalSaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrement local impossible : « {name} »'**
  String mpLogLocalSaveFailed(String name);

  /// No description provided for @mpLogDownloaded.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargé {from} vers {to} ({bytes} octets, CRC32 vérifié)'**
  String mpLogDownloaded(String from, String to, int bytes);

  /// No description provided for @mpLogFolderCreated.
  ///
  /// In fr, this message translates to:
  /// **'Dossier créé {path}'**
  String mpLogFolderCreated(String path);

  /// No description provided for @mpLogResync.
  ///
  /// In fr, this message translates to:
  /// **'Session désynchronisée, nouvelle tentative…'**
  String get mpLogResync;

  /// No description provided for @mpLogResynced.
  ///
  /// In fr, this message translates to:
  /// **'Session rétablie.'**
  String get mpLogResynced;

  /// No description provided for @mpLogResyncFailed.
  ///
  /// In fr, this message translates to:
  /// **'Resynchronisation impossible : {error}'**
  String mpLogResyncFailed(String error);

  /// No description provided for @edTitle.
  ///
  /// In fr, this message translates to:
  /// **'NomadIDE · Éditeur'**
  String get edTitle;

  /// No description provided for @edDraftsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre le travail non enregistré ?'**
  String get edDraftsTitle;

  /// No description provided for @edDraftsIntro.
  ///
  /// In fr, this message translates to:
  /// **'L’application s’est fermée avant l’enregistrement de ces fichiers :'**
  String get edDraftsIntro;

  /// No description provided for @edDraftItem.
  ///
  /// In fr, this message translates to:
  /// **'• {name}'**
  String edDraftItem(String name);

  /// No description provided for @edDraftItemProject.
  ///
  /// In fr, this message translates to:
  /// **'• {name}  ({project})'**
  String edDraftItemProject(String name, String project);

  /// No description provided for @edDraftsDiscard.
  ///
  /// In fr, this message translates to:
  /// **'Abandonner'**
  String get edDraftsDiscard;

  /// No description provided for @edDraftsRestore.
  ///
  /// In fr, this message translates to:
  /// **'Restaurer'**
  String get edDraftsRestore;

  /// No description provided for @edReplaceFileMessage.
  ///
  /// In fr, this message translates to:
  /// **'« {path} » existe déjà dans le projet « {project} ». Son contenu sera remplacé.'**
  String edReplaceFileMessage(String path, String project);

  /// No description provided for @edSendTitle.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer sur la carte'**
  String get edSendTitle;

  /// No description provided for @edSendPathLabel.
  ///
  /// In fr, this message translates to:
  /// **'Chemin sur la carte'**
  String get edSendPathLabel;

  /// No description provided for @edSendHelper.
  ///
  /// In fr, this message translates to:
  /// **'Ex. /main.py (lancé au démarrage de la carte)'**
  String get edSendHelper;

  /// No description provided for @edSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get edSend;

  /// No description provided for @edSentSnack.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé sur la carte : {path} (CRC32 vérifié)'**
  String edSentSnack(String path);

  /// No description provided for @edCloseTitle.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer « {name} » ?'**
  String edCloseTitle(String name);

  /// No description provided for @edCloseBody.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier a des modifications non enregistrées.'**
  String get edCloseBody;

  /// No description provided for @edDontSave.
  ///
  /// In fr, this message translates to:
  /// **'Ne pas enregistrer'**
  String get edDontSave;

  /// No description provided for @edSaveTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer sur l’appareil (Ctrl+S)'**
  String get edSaveTooltip;

  /// No description provided for @edSendTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer sur la carte'**
  String get edSendTooltip;

  /// No description provided for @edConnectBoardHint.
  ///
  /// In fr, this message translates to:
  /// **'Connectez une carte (onglet MicroPython)'**
  String get edConnectBoardHint;

  /// No description provided for @edRunTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Exécuter la sélection ou le fichier sur la carte (sans enregistrer)'**
  String get edRunTooltip;

  /// No description provided for @edHideOutput.
  ///
  /// In fr, this message translates to:
  /// **'Masquer la sortie'**
  String get edHideOutput;

  /// No description provided for @edShowOutput.
  ///
  /// In fr, this message translates to:
  /// **'Afficher la sortie'**
  String get edShowOutput;

  /// No description provided for @edEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun fichier ouvert.'**
  String get edEmptyTitle;

  /// No description provided for @edEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Créez un fichier, ouvrez-en un depuis vos projets (menu en haut à gauche), ou touchez un fichier de la carte dans l’onglet MicroPython.'**
  String get edEmptyBody;

  /// No description provided for @edRunLabelSelection.
  ///
  /// In fr, this message translates to:
  /// **'run {name} (sélection)'**
  String edRunLabelSelection(String name);

  /// No description provided for @prNoProjects.
  ///
  /// In fr, this message translates to:
  /// **'Aucun projet.'**
  String get prNoProjects;

  /// No description provided for @prLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement…'**
  String get prLoading;

  /// No description provided for @prNewProject.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau projet'**
  String get prNewProject;

  /// No description provided for @prProjectEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Projet vide'**
  String get prProjectEmpty;

  /// No description provided for @prProjectNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom du projet'**
  String get prProjectNameLabel;

  /// No description provided for @prDefaultProjectName.
  ///
  /// In fr, this message translates to:
  /// **'Mon projet'**
  String get prDefaultProjectName;

  /// No description provided for @prProjects.
  ///
  /// In fr, this message translates to:
  /// **'Projets'**
  String get prProjects;

  /// No description provided for @prProjectActions.
  ///
  /// In fr, this message translates to:
  /// **'Actions du projet'**
  String get prProjectActions;

  /// No description provided for @prMenuNewProject.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau projet…'**
  String get prMenuNewProject;

  /// No description provided for @prMenuRenameProject.
  ///
  /// In fr, this message translates to:
  /// **'Renommer le projet…'**
  String get prMenuRenameProject;

  /// No description provided for @prMenuDeleteProject.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le projet…'**
  String get prMenuDeleteProject;

  /// No description provided for @prRenameProjectTitle.
  ///
  /// In fr, this message translates to:
  /// **'Renommer le projet'**
  String get prRenameProjectTitle;

  /// No description provided for @prDeleteProjectTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le projet ?'**
  String get prDeleteProjectTitle;

  /// No description provided for @prDeleteProjectMessage.
  ///
  /// In fr, this message translates to:
  /// **'Le projet « {name} » et tous ses fichiers seront supprimés de cet appareil. Cette action est définitive.'**
  String prDeleteProjectMessage(String name);

  /// No description provided for @prFileNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom du fichier'**
  String get prFileNameLabel;

  /// No description provided for @prFolderNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom du dossier'**
  String get prFolderNameLabel;

  /// No description provided for @prMenuUpload.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer sur la carte'**
  String get prMenuUpload;

  /// No description provided for @prMenuUploadDisconnected.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer sur la carte (carte non connectée)'**
  String get prMenuUploadDisconnected;

  /// No description provided for @prDeleteFolderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le dossier ?'**
  String get prDeleteFolderTitle;

  /// No description provided for @prDeleteFileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le fichier ?'**
  String get prDeleteFileTitle;

  /// No description provided for @prDeleteFolderMessage.
  ///
  /// In fr, this message translates to:
  /// **'« {name} » et tout son contenu seront supprimés de cet appareil.'**
  String prDeleteFolderMessage(String name);

  /// No description provided for @prDeleteFileMessage.
  ///
  /// In fr, this message translates to:
  /// **'« {name} » sera supprimé de cet appareil.'**
  String prDeleteFileMessage(String name);

  /// No description provided for @sdSaveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer sur cet appareil'**
  String get sdSaveTitle;

  /// No description provided for @sdProject.
  ///
  /// In fr, this message translates to:
  /// **'Projet'**
  String get sdProject;

  /// No description provided for @sdNewProjectItem.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau projet…'**
  String get sdNewProjectItem;

  /// No description provided for @sdNewProjectName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du nouveau projet'**
  String get sdNewProjectName;

  /// No description provided for @sdFileLabel.
  ///
  /// In fr, this message translates to:
  /// **'Fichier'**
  String get sdFileLabel;

  /// No description provided for @sdFileHelper.
  ///
  /// In fr, this message translates to:
  /// **'Ex. main.py ou lib/capteur.py'**
  String get sdFileHelper;

  /// No description provided for @pfTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un fichier à envoyer'**
  String get pfTitle;

  /// No description provided for @pfNoProject.
  ///
  /// In fr, this message translates to:
  /// **'Aucun projet'**
  String get pfNoProject;

  /// No description provided for @pfNothing.
  ///
  /// In fr, this message translates to:
  /// **'Rien ici'**
  String get pfNothing;

  /// No description provided for @navFlash.
  ///
  /// In fr, this message translates to:
  /// **'Flasher'**
  String get navFlash;

  /// No description provided for @flashTitle.
  ///
  /// In fr, this message translates to:
  /// **'NomadIDE · Flasher un programme'**
  String get flashTitle;

  /// No description provided for @flashUnsupported.
  ///
  /// In fr, this message translates to:
  /// **'La copie d’un fichier .uf2 n’est pas encore possible sur ce système (Android : prévu via le protocole PICOBOOT).'**
  String get flashUnsupported;

  /// No description provided for @flashStepFile.
  ///
  /// In fr, this message translates to:
  /// **'Fichier du programme'**
  String get flashStepFile;

  /// No description provided for @flashPickFile.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un fichier .uf2'**
  String get flashPickFile;

  /// No description provided for @flashNoFile.
  ///
  /// In fr, this message translates to:
  /// **'Aucun fichier choisi'**
  String get flashNoFile;

  /// No description provided for @flashFileInfo.
  ///
  /// In fr, this message translates to:
  /// **'{family} · {amount} · {blocks} blocs'**
  String flashFileInfo(String family, String amount, int blocks);

  /// No description provided for @flashFamilyUnknown.
  ///
  /// In fr, this message translates to:
  /// **'famille non précisée'**
  String get flashFamilyUnknown;

  /// No description provided for @flashStepBoard.
  ///
  /// In fr, this message translates to:
  /// **'Carte'**
  String get flashStepBoard;

  /// No description provided for @flashBoardHint.
  ///
  /// In fr, this message translates to:
  /// **'La carte redémarre toute seule en bootloader. Sinon : Raspberry Pi Pico, maintenez le bouton BOOTSEL en branchant le câble USB, puis relâchez ; nice!nano, reliez deux fois rapidement la broche RST à GND.'**
  String get flashBoardHint;

  /// No description provided for @flashDriveFound.
  ///
  /// In fr, this message translates to:
  /// **'Disque du bootloader détecté : {drive} ({board})'**
  String flashDriveFound(String drive, String board);

  /// No description provided for @flashDriveNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun disque de bootloader détecté pour l’instant.'**
  String get flashDriveNone;

  /// No description provided for @flashStepRun.
  ///
  /// In fr, this message translates to:
  /// **'Écriture'**
  String get flashStepRun;

  /// No description provided for @flashRun.
  ///
  /// In fr, this message translates to:
  /// **'Flasher'**
  String get flashRun;

  /// No description provided for @flashPhaseTouching.
  ///
  /// In fr, this message translates to:
  /// **'Redémarrage de la carte en bootloader…'**
  String get flashPhaseTouching;

  /// No description provided for @flashPhaseWaiting.
  ///
  /// In fr, this message translates to:
  /// **'Attente du disque du bootloader…'**
  String get flashPhaseWaiting;

  /// No description provided for @flashPhaseCopying.
  ///
  /// In fr, this message translates to:
  /// **'Copie vers la carte… {percent} %'**
  String flashPhaseCopying(int percent);

  /// No description provided for @flashPhaseRebooting.
  ///
  /// In fr, this message translates to:
  /// **'Attente du redémarrage de la carte…'**
  String get flashPhaseRebooting;

  /// No description provided for @flashDone.
  ///
  /// In fr, this message translates to:
  /// **'Programme écrit ({amount}). La carte a redémarré et exécute le nouveau programme.'**
  String flashDone(String amount);

  /// No description provided for @flashNoReboot.
  ///
  /// In fr, this message translates to:
  /// **'Le fichier a été copié mais la carte n’a pas redémarré : elle a sans doute refusé le programme (mauvaise puce ?). Vérifiez que le fichier est prévu pour cette carte.'**
  String get flashNoReboot;

  /// No description provided for @flashNoDrive.
  ///
  /// In fr, this message translates to:
  /// **'Aucun disque de bootloader n’est apparu. Raspberry Pi Pico : maintenez BOOTSEL en branchant le câble USB, puis relâchez. nice!nano : reliez deux fois rapidement RST à GND. Puis recommencez.'**
  String get flashNoDrive;

  /// No description provided for @flashCopyFailed.
  ///
  /// In fr, this message translates to:
  /// **'Copie interrompue à {done} sur {total} octets ({cause}). La carte peut contenir un programme incomplet : débranchez-la, maintenez BOOTSEL en la rebranchant, puis recommencez.'**
  String flashCopyFailed(int done, int total, String cause);

  /// No description provided for @flashBadFile.
  ///
  /// In fr, this message translates to:
  /// **'Fichier UF2 invalide : {reason}'**
  String flashBadFile(String reason);

  /// No description provided for @flashWrongFamily.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier est prévu pour une autre puce ({family}) que la carte en bootloader.'**
  String flashWrongFamily(String family);

  /// No description provided for @flashReadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Lecture du fichier impossible : {cause}'**
  String flashReadFailed(String cause);

  /// No description provided for @flashTargetRp2.
  ///
  /// In fr, this message translates to:
  /// **'UF2 (RP2040, nRF52840)'**
  String get flashTargetRp2;

  /// No description provided for @flashTargetEsp.
  ///
  /// In fr, this message translates to:
  /// **'ESP (.bin)'**
  String get flashTargetEsp;

  /// No description provided for @espPickFile.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un fichier .bin'**
  String get espPickFile;

  /// No description provided for @espFileInfo.
  ///
  /// In fr, this message translates to:
  /// **'{amount}'**
  String espFileInfo(String amount);

  /// No description provided for @espOffsetLabel.
  ///
  /// In fr, this message translates to:
  /// **'Adresse d’écriture (hexadécimal)'**
  String get espOffsetLabel;

  /// No description provided for @espOffsetHelper.
  ///
  /// In fr, this message translates to:
  /// **'Application seule : 0x10000. Image complète avec bootloader : 0x0.'**
  String get espOffsetHelper;

  /// No description provided for @espBaudLabel.
  ///
  /// In fr, this message translates to:
  /// **'Débit d’écriture'**
  String get espBaudLabel;

  /// No description provided for @espBoardHint.
  ///
  /// In fr, this message translates to:
  /// **'La carte est mise en mode téléchargement par les lignes DTR/RTS. Si elle ne répond pas : maintenez BOOT, appuyez brièvement sur EN (RESET), relâchez BOOT, puis recommencez.'**
  String get espBoardHint;

  /// No description provided for @espNoBoard.
  ///
  /// In fr, this message translates to:
  /// **'Aucune carte série détectée.'**
  String get espNoBoard;

  /// No description provided for @espPhaseConnecting.
  ///
  /// In fr, this message translates to:
  /// **'Connexion au bootloader de la puce…'**
  String get espPhaseConnecting;

  /// No description provided for @espPhaseWriting.
  ///
  /// In fr, this message translates to:
  /// **'Écriture… {percent} %'**
  String espPhaseWriting(int percent);

  /// No description provided for @espPhaseVerifying.
  ///
  /// In fr, this message translates to:
  /// **'Vérification de la flash (MD5)…'**
  String get espPhaseVerifying;

  /// No description provided for @espPhaseRestarting.
  ///
  /// In fr, this message translates to:
  /// **'Redémarrage de la carte…'**
  String get espPhaseRestarting;

  /// No description provided for @espDone.
  ///
  /// In fr, this message translates to:
  /// **'Programme écrit sur {chip} ({amount}) et vérifié. La carte a redémarré.'**
  String espDone(String chip, String amount);

  /// No description provided for @espDoneUnverified.
  ///
  /// In fr, this message translates to:
  /// **'Programme écrit sur {chip} ({amount}). Cette puce ne permet pas la vérification ; la carte a redémarré.'**
  String espDoneUnverified(String chip, String amount);

  /// No description provided for @espBadOffset.
  ///
  /// In fr, this message translates to:
  /// **'Adresse invalide : « {value} ». Exemple : 0x10000.'**
  String espBadOffset(String value);

  /// No description provided for @espInterrupted.
  ///
  /// In fr, this message translates to:
  /// **'{cause} L’écriture a été interrompue : la carte peut contenir un programme incomplet. Remettez-la en mode téléchargement (BOOT + EN) et recommencez.'**
  String espInterrupted(String cause);

  /// No description provided for @errSerialUnsupportedIos.
  ///
  /// In fr, this message translates to:
  /// **'iOS n’autorise pas l’accès aux adaptateurs USB-série : pas d’API USB Host publique, seuls les accessoires certifiés MFi sont accessibles. Utilisez le mode simulé, et plus tard les transports BLE ou WebREPL.'**
  String get errSerialUnsupportedIos;

  /// No description provided for @errSerialUnsupportedPlatform.
  ///
  /// In fr, this message translates to:
  /// **'Plateforme non prise en charge : {platform}.'**
  String errSerialUnsupportedPlatform(String platform);

  /// No description provided for @errDeviceNotFound.
  ///
  /// In fr, this message translates to:
  /// **'{device} n’est plus connecté.'**
  String errDeviceNotFound(String device);

  /// No description provided for @errPortNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Port {path} introuvable.'**
  String errPortNotFound(String path);

  /// No description provided for @errUsbPermissionDenied.
  ///
  /// In fr, this message translates to:
  /// **'Permission USB refusée, ou puce USB-série non prise en charge.'**
  String get errUsbPermissionDenied;

  /// No description provided for @errPortPermissionDenied.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d’ouvrir {path} : {os}. Ajoutez votre utilisateur au groupe « dialout » (Debian/Ubuntu) ou « uucp » (Arch), puis rouvrez votre session.'**
  String errPortPermissionDenied(String path, String os);

  /// No description provided for @errOpenFailedPath.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d’ouvrir {path} : {os}. Le port est peut-être utilisé par une autre application (Arduino IDE, Thonny…).'**
  String errOpenFailedPath(String path, String os);

  /// No description provided for @errOpenFailedDevice.
  ///
  /// In fr, this message translates to:
  /// **'Ouverture de {device} impossible.'**
  String errOpenFailedDevice(String device);

  /// No description provided for @errUnknownOsError.
  ///
  /// In fr, this message translates to:
  /// **'erreur inconnue'**
  String get errUnknownOsError;

  /// No description provided for @errUsbPortCreateFailed.
  ///
  /// In fr, this message translates to:
  /// **'Création du port USB impossible.'**
  String get errUsbPortCreateFailed;

  /// No description provided for @errUsbStreamUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Flux de réception USB indisponible.'**
  String get errUsbStreamUnavailable;

  /// No description provided for @errAlreadyOpen.
  ///
  /// In fr, this message translates to:
  /// **'{device} est déjà ouvert.'**
  String errAlreadyOpen(String device);

  /// No description provided for @errConnectionClosed.
  ///
  /// In fr, this message translates to:
  /// **'La connexion est fermée.'**
  String get errConnectionClosed;

  /// No description provided for @errClosedDuringRead.
  ///
  /// In fr, this message translates to:
  /// **'Le port a été fermé pendant la lecture.'**
  String get errClosedDuringRead;

  /// No description provided for @errReadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de lecture sur le port série.'**
  String get errReadFailed;

  /// No description provided for @errNoResponse.
  ///
  /// In fr, this message translates to:
  /// **'Aucune réponse de la carte après {timeoutMs} ms.'**
  String errNoResponse(int timeoutMs);

  /// No description provided for @errOperationWrite.
  ///
  /// In fr, this message translates to:
  /// **'Écriture impossible sur {device}.'**
  String errOperationWrite(String device);

  /// No description provided for @errOperationConfigure.
  ///
  /// In fr, this message translates to:
  /// **'Configuration impossible sur {device}.'**
  String errOperationConfigure(String device);

  /// No description provided for @errOperationDtr.
  ///
  /// In fr, this message translates to:
  /// **'Pilotage DTR impossible sur {device}.'**
  String errOperationDtr(String device);

  /// No description provided for @errOperationRts.
  ///
  /// In fr, this message translates to:
  /// **'Pilotage RTS impossible sur {device}.'**
  String errOperationRts(String device);

  /// No description provided for @errUnsupportedStopBits.
  ///
  /// In fr, this message translates to:
  /// **'1,5 bit de stop non pris en charge par libserialport.'**
  String get errUnsupportedStopBits;

  /// No description provided for @errWriteTimeout.
  ///
  /// In fr, this message translates to:
  /// **'Écriture interrompue : {remaining} octets non envoyés après {seconds} s.'**
  String errWriteTimeout(int remaining, int seconds);

  /// No description provided for @errSerialOther.
  ///
  /// In fr, this message translates to:
  /// **'Erreur série : {message}'**
  String errSerialOther(String message);

  /// No description provided for @errLinkReadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de lecture sur le lien.'**
  String get errLinkReadFailed;

  /// No description provided for @errLinkClosed.
  ///
  /// In fr, this message translates to:
  /// **'La carte a été débranchée ou la connexion a été coupée.'**
  String get errLinkClosed;

  /// No description provided for @errRawReplNotEntered.
  ///
  /// In fr, this message translates to:
  /// **'La carte ne passe pas en raw REPL après {attempts} tentatives. Vérifiez qu’il s’agit bien d’une carte MicroPython et que le port n’est pas utilisé ailleurs.'**
  String errRawReplNotEntered(int attempts);

  /// No description provided for @errProgramTimeout.
  ///
  /// In fr, this message translates to:
  /// **'Le programme a dépassé {timeoutMs} ms et a été interrompu.'**
  String errProgramTimeout(int timeoutMs);

  /// No description provided for @errBusy.
  ///
  /// In fr, this message translates to:
  /// **'Une exécution est en cours.'**
  String get errBusy;

  /// No description provided for @errNotActive.
  ///
  /// In fr, this message translates to:
  /// **'Raw REPL inactif : connectez-vous d’abord.'**
  String get errNotActive;

  /// No description provided for @errSessionBroken.
  ///
  /// In fr, this message translates to:
  /// **'Session désynchronisée : reconnectez-vous pour la rétablir.'**
  String get errSessionBroken;

  /// No description provided for @errUnexpectedAck.
  ///
  /// In fr, this message translates to:
  /// **'Réponse inattendue au lieu de « OK » : {hex}.'**
  String errUnexpectedAck(String hex);

  /// No description provided for @errUnexpectedCrcReply.
  ///
  /// In fr, this message translates to:
  /// **'Réponse inattendue au calcul du CRC : « {reply} ».'**
  String errUnexpectedCrcReply(String reply);

  /// No description provided for @errIntegrity.
  ///
  /// In fr, this message translates to:
  /// **'Transfert corrompu sur {path} : {expectedSize} octets attendus, {actualSize} reçus.'**
  String errIntegrity(String path, int expectedSize, int actualSize);

  /// No description provided for @errProtocolOther.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de protocole : {message}'**
  String errProtocolOther(String message);

  /// No description provided for @errStorageInvalidName.
  ///
  /// In fr, this message translates to:
  /// **'Nom invalide {name}. Évitez les caractères / \\ : * ? \" < > | et les noms réservés (CON, NUL…).'**
  String errStorageInvalidName(String name);

  /// No description provided for @errStorageAlreadyExists.
  ///
  /// In fr, this message translates to:
  /// **'{name} existe déjà.'**
  String errStorageAlreadyExists(String name);

  /// No description provided for @errStorageNotFound.
  ///
  /// In fr, this message translates to:
  /// **'{name} est introuvable.'**
  String errStorageNotFound(String name);

  /// No description provided for @errStorageOutsideProject.
  ///
  /// In fr, this message translates to:
  /// **'Chemin refusé {name} : il sortirait du projet.'**
  String errStorageOutsideProject(String name);

  /// No description provided for @errStorageIo.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de stockage {name}: {cause}.'**
  String errStorageIo(String name, String cause);

  /// No description provided for @errEspSyncFailed.
  ///
  /// In fr, this message translates to:
  /// **'Le bootloader de l’ESP ne répond pas ({attempts} essais). Vérifiez le câble, puis maintenez le bouton BOOT en appuyant brièvement sur EN (RESET).'**
  String errEspSyncFailed(int attempts);

  /// No description provided for @errEspRom.
  ///
  /// In fr, this message translates to:
  /// **'Le bootloader de l’ESP a refusé la commande 0x{command} (erreur 0x{error}).'**
  String errEspRom(String command, String error);

  /// No description provided for @errEspBadPacket.
  ///
  /// In fr, this message translates to:
  /// **'Réponse illisible du bootloader de l’ESP : {hex}'**
  String errEspBadPacket(String hex);

  /// No description provided for @errEspVerifyFailed.
  ///
  /// In fr, this message translates to:
  /// **'La flash ne correspond pas au fichier envoyé (MD5 attendu {expected}, lu {actual}). Recommencez ; si cela se reproduit, vérifiez le câble.'**
  String errEspVerifyFailed(String expected, String actual);

  /// No description provided for @espImageFull.
  ///
  /// In fr, this message translates to:
  /// **'Image complète pour {chip} (bootloader inclus) : adresse réglée sur {offset}.'**
  String espImageFull(String chip, String offset);

  /// No description provided for @espImageApp.
  ///
  /// In fr, this message translates to:
  /// **'Application pour {chip} : adresse réglée sur {offset}.'**
  String espImageApp(String chip, String offset);

  /// No description provided for @espWrongOffset.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier est une image complète pour {chip} : il doit être écrit à l’adresse {expected}, pas à {given}. Corrigez l’adresse.'**
  String espWrongOffset(String chip, String expected, String given);

  /// No description provided for @espWrongChip.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier est prévu pour {expected}, mais la carte connectée est de type {actual}. Rien n’a été écrit.'**
  String espWrongChip(String expected, String actual);

  /// No description provided for @fwTitle.
  ///
  /// In fr, this message translates to:
  /// **'Firmware MicroPython officiel'**
  String get fwTitle;

  /// No description provided for @fwHint.
  ///
  /// In fr, this message translates to:
  /// **'Pour installer MicroPython sur une carte vierge ou revenir à un firmware propre. Le fichier vient directement du site officiel et n’est écrit sur la carte que lorsque vous cliquez sur « Flasher ».'**
  String get fwHint;

  /// No description provided for @fwBoardLabel.
  ///
  /// In fr, this message translates to:
  /// **'Carte'**
  String get fwBoardLabel;

  /// No description provided for @fwFind.
  ///
  /// In fr, this message translates to:
  /// **'Chercher la dernière version'**
  String get fwFind;

  /// No description provided for @fwSearching.
  ///
  /// In fr, this message translates to:
  /// **'Recherche de la dernière version…'**
  String get fwSearching;

  /// No description provided for @fwFound.
  ///
  /// In fr, this message translates to:
  /// **'MicroPython {version} pour {board}'**
  String fwFound(String version, String board);

  /// No description provided for @fwDate.
  ///
  /// In fr, this message translates to:
  /// **'Publiée le {date}'**
  String fwDate(String date);

  /// No description provided for @fwSource.
  ///
  /// In fr, this message translates to:
  /// **'Sera téléchargé depuis {host} :'**
  String fwSource(String host);

  /// No description provided for @fwDownload.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger et utiliser'**
  String get fwDownload;

  /// No description provided for @fwDownloading.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement… {percent} %'**
  String fwDownloading(int percent);

  /// No description provided for @fwDownloadingUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement…'**
  String get fwDownloadingUnknown;

  /// No description provided for @fwDownloaded.
  ///
  /// In fr, this message translates to:
  /// **'{name} téléchargé ({amount}) : il est choisi comme fichier à écrire, cliquez sur « Flasher ».'**
  String fwDownloaded(String name, String amount);

  /// No description provided for @fwNoNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de joindre {host} : vérifiez la connexion Internet. ({cause})'**
  String fwNoNetwork(String host, String cause);

  /// No description provided for @fwNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucune version stable trouvée pour {board} sur {host}.'**
  String fwNotFound(String board, String host);

  /// No description provided for @fwBadStatus.
  ///
  /// In fr, this message translates to:
  /// **'Le serveur {host} a répondu {status}.'**
  String fwBadStatus(String host, String status);

  /// No description provided for @fwTooLarge.
  ///
  /// In fr, this message translates to:
  /// **'Fichier trop volumineux ({amount}) : téléchargement refusé.'**
  String fwTooLarge(String amount);

  /// No description provided for @fwUntrusted.
  ///
  /// In fr, this message translates to:
  /// **'Adresse refusée : {host} n’est pas une source officielle.'**
  String fwUntrusted(String host);

  /// No description provided for @errPicoboot.
  ///
  /// In fr, this message translates to:
  /// **'La carte (mode BOOTSEL) a refusé la commande 0x{command} (code {status}).'**
  String errPicoboot(String command, String status);

  /// No description provided for @errPicobootBadImage.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier contient des données que la carte ne peut pas recevoir par USB (adresse 0x{address}). Il n’est peut-être pas fait pour un RP2040.'**
  String errPicobootBadImage(String address);

  /// No description provided for @errPicobootVerify.
  ///
  /// In fr, this message translates to:
  /// **'La flash relue à l’adresse 0x{address} ne correspond pas au fichier. Recommencez ; si cela se reproduit, changez de câble.'**
  String errPicobootVerify(String address);

  /// No description provided for @flashBootselUsbFound.
  ///
  /// In fr, this message translates to:
  /// **'Carte en BOOTSEL détectée par USB.'**
  String get flashBootselUsbFound;

  /// No description provided for @flashPhasePermission.
  ///
  /// In fr, this message translates to:
  /// **'Autorisez NomadIDE à accéder à la carte dans la fenêtre qui s’affiche…'**
  String get flashPhasePermission;

  /// No description provided for @flashPhaseErasing.
  ///
  /// In fr, this message translates to:
  /// **'Effacement de la flash… {percent} %'**
  String flashPhaseErasing(int percent);

  /// No description provided for @flashPhaseVerifying.
  ///
  /// In fr, this message translates to:
  /// **'Vérification de la flash… {percent} %'**
  String flashPhaseVerifying(int percent);

  /// No description provided for @flashUsbDenied.
  ///
  /// In fr, this message translates to:
  /// **'Accès USB refusé. Recommencez et acceptez la demande d’autorisation qui s’affiche.'**
  String get flashUsbDenied;

  /// No description provided for @flashUsbInterrupted.
  ///
  /// In fr, this message translates to:
  /// **'{cause} L’écriture a été interrompue : la carte peut contenir un programme incomplet. Débranchez-la, maintenez BOOTSEL en la rebranchant, puis recommencez.'**
  String flashUsbInterrupted(String cause);

  /// No description provided for @qkBarLabel.
  ///
  /// In fr, this message translates to:
  /// **'Raccourcis de saisie'**
  String get qkBarLabel;

  /// No description provided for @qkUndo.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la dernière modification'**
  String get qkUndo;

  /// No description provided for @qkRedo.
  ///
  /// In fr, this message translates to:
  /// **'Rétablir la modification annulée'**
  String get qkRedo;

  /// No description provided for @qkSymColon.
  ///
  /// In fr, this message translates to:
  /// **'deux-points'**
  String get qkSymColon;

  /// No description provided for @qkSymBraceOpen.
  ///
  /// In fr, this message translates to:
  /// **'accolade ouvrante'**
  String get qkSymBraceOpen;

  /// No description provided for @qkSymBraceClose.
  ///
  /// In fr, this message translates to:
  /// **'accolade fermante'**
  String get qkSymBraceClose;

  /// No description provided for @qkSymParenOpen.
  ///
  /// In fr, this message translates to:
  /// **'parenthèse ouvrante'**
  String get qkSymParenOpen;

  /// No description provided for @qkSymParenClose.
  ///
  /// In fr, this message translates to:
  /// **'parenthèse fermante'**
  String get qkSymParenClose;

  /// No description provided for @qkSymBracketOpen.
  ///
  /// In fr, this message translates to:
  /// **'crochet ouvrant'**
  String get qkSymBracketOpen;

  /// No description provided for @qkSymBracketClose.
  ///
  /// In fr, this message translates to:
  /// **'crochet fermant'**
  String get qkSymBracketClose;

  /// No description provided for @qkSymDoubleQuote.
  ///
  /// In fr, this message translates to:
  /// **'guillemet double'**
  String get qkSymDoubleQuote;

  /// No description provided for @qkSymSingleQuote.
  ///
  /// In fr, this message translates to:
  /// **'apostrophe'**
  String get qkSymSingleQuote;

  /// No description provided for @qkSymUnderscore.
  ///
  /// In fr, this message translates to:
  /// **'tiret bas'**
  String get qkSymUnderscore;

  /// No description provided for @qkSymEquals.
  ///
  /// In fr, this message translates to:
  /// **'égal'**
  String get qkSymEquals;

  /// No description provided for @qkSymHash.
  ///
  /// In fr, this message translates to:
  /// **'dièse'**
  String get qkSymHash;

  /// No description provided for @qkSymComma.
  ///
  /// In fr, this message translates to:
  /// **'virgule'**
  String get qkSymComma;

  /// No description provided for @qkSymDot.
  ///
  /// In fr, this message translates to:
  /// **'point'**
  String get qkSymDot;

  /// No description provided for @qkSymSemicolon.
  ///
  /// In fr, this message translates to:
  /// **'point-virgule'**
  String get qkSymSemicolon;

  /// No description provided for @qkSymLess.
  ///
  /// In fr, this message translates to:
  /// **'inférieur à'**
  String get qkSymLess;

  /// No description provided for @qkSymGreater.
  ///
  /// In fr, this message translates to:
  /// **'supérieur à'**
  String get qkSymGreater;

  /// No description provided for @qkSymSlash.
  ///
  /// In fr, this message translates to:
  /// **'barre oblique'**
  String get qkSymSlash;

  /// No description provided for @qkSymBackslash.
  ///
  /// In fr, this message translates to:
  /// **'barre oblique inverse'**
  String get qkSymBackslash;

  /// No description provided for @stepA11y.
  ///
  /// In fr, this message translates to:
  /// **'Étape {number} sur {total} : {title}'**
  String stepA11y(int number, int total, String title);

  /// No description provided for @stepDone.
  ///
  /// In fr, this message translates to:
  /// **'terminée'**
  String get stepDone;

  /// No description provided for @stepTodo.
  ///
  /// In fr, this message translates to:
  /// **'à faire'**
  String get stepTodo;

  /// No description provided for @stepShowDetails.
  ///
  /// In fr, this message translates to:
  /// **'Toucher pour modifier cette étape'**
  String get stepShowDetails;

  /// No description provided for @stepHideDetails.
  ///
  /// In fr, this message translates to:
  /// **'Toucher pour replier cette étape'**
  String get stepHideDetails;

  /// No description provided for @advancedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Options avancées'**
  String get advancedTitle;

  /// No description provided for @espAdvancedSummary.
  ///
  /// In fr, this message translates to:
  /// **'Adresse {offset} · {baud} bauds'**
  String espAdvancedSummary(String offset, int baud);

  /// No description provided for @flashRunBlocked.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez d’abord un fichier pour pouvoir flasher.'**
  String get flashRunBlocked;

  /// No description provided for @mpConsoleLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code Python à exécuter sur la carte'**
  String get mpConsoleLabel;

  /// No description provided for @edEditorLabel.
  ///
  /// In fr, this message translates to:
  /// **'Éditeur de code : {name}'**
  String edEditorLabel(String name);

  /// No description provided for @navMicroPythonShort.
  ///
  /// In fr, this message translates to:
  /// **'Python'**
  String get navMicroPythonShort;

  /// No description provided for @espRoleBootloader.
  ///
  /// In fr, this message translates to:
  /// **'Bootloader pour {chip} : adresse {offset}.'**
  String espRoleBootloader(String chip, String offset);

  /// No description provided for @espRolePartitions.
  ///
  /// In fr, this message translates to:
  /// **'Table de partitions : adresse {offset}.'**
  String espRolePartitions(String offset);

  /// No description provided for @espRoleOtaData.
  ///
  /// In fr, this message translates to:
  /// **'Données de démarrage OTA : adresse {offset}.'**
  String espRoleOtaData(String offset);

  /// No description provided for @espRoleAppFromTable.
  ///
  /// In fr, this message translates to:
  /// **'Application pour {chip} : adresse {offset}, d’après la table de partitions.'**
  String espRoleAppFromTable(String chip, String offset);

  /// No description provided for @espRoleUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Contenu non reconnu : indiquez son adresse d’écriture.'**
  String get espRoleUnknown;

  /// No description provided for @espAddFile.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un fichier'**
  String get espAddFile;

  /// No description provided for @espRemoveFile.
  ///
  /// In fr, this message translates to:
  /// **'Retirer {name}'**
  String espRemoveFile(String name);

  /// No description provided for @espPartsSummary.
  ///
  /// In fr, this message translates to:
  /// **'{count} fichiers · {amount}'**
  String espPartsSummary(int count, String amount);

  /// No description provided for @espPartOffsetLabel.
  ///
  /// In fr, this message translates to:
  /// **'Adresse de {name}'**
  String espPartOffsetLabel(String name);

  /// No description provided for @espMultiHint.
  ///
  /// In fr, this message translates to:
  /// **'Projet Arduino ou ESP-IDF : ajoutez le bootloader, la table de partitions et l’application. Chaque adresse est déduite du fichier ; ils sont écrits en une seule fois.'**
  String get espMultiHint;

  /// No description provided for @espOverlap.
  ///
  /// In fr, this message translates to:
  /// **'{first} et {second} se recouvrent en mémoire flash : corrigez leurs adresses. Rien n’a été écrit.'**
  String espOverlap(String first, String second);

  /// No description provided for @espBadOffsetPart.
  ///
  /// In fr, this message translates to:
  /// **'Adresse invalide pour {name} : « {value} ». Exemple : 0x10000.'**
  String espBadOffsetPart(String name, String value);

  /// No description provided for @espPhaseWritingPart.
  ///
  /// In fr, this message translates to:
  /// **'Écriture de {name} ({index}/{count})… {percent} %'**
  String espPhaseWritingPart(String name, int index, int count, int percent);

  /// No description provided for @espBaudSummary.
  ///
  /// In fr, this message translates to:
  /// **'{baud} bauds'**
  String espBaudSummary(int baud);

  /// No description provided for @mpLibNoSpace.
  ///
  /// In fr, this message translates to:
  /// **'Pas assez de place sur la carte pour {name} : il faut environ {needed} Ko, il en reste {free} Ko. Rien n’a été écrit.'**
  String mpLibNoSpace(String name, String needed, String free);

  /// No description provided for @mpLogLibraryInstalled.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèque {name} installée : {count} fichier(s) dans {dir}.'**
  String mpLogLibraryInstalled(String name, int count, String dir);

  /// No description provided for @mpTabLibraries.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèques'**
  String get mpTabLibraries;

  /// No description provided for @libSearchLabel.
  ///
  /// In fr, this message translates to:
  /// **'Chercher une bibliothèque'**
  String get libSearchLabel;

  /// No description provided for @libSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'ex. ssd1306, dht, neopixel'**
  String get libSearchHint;

  /// No description provided for @libLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement de la liste des bibliothèques…'**
  String get libLoading;

  /// No description provided for @libOffline.
  ///
  /// In fr, this message translates to:
  /// **'Hors ligne : liste enregistrée lors de la dernière connexion.'**
  String get libOffline;

  /// No description provided for @libRetry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get libRetry;

  /// No description provided for @libNoResult.
  ///
  /// In fr, this message translates to:
  /// **'Aucune bibliothèque ne correspond à « {query} ». Essayez une adresse GitHub ci-dessous.'**
  String libNoResult(String query);

  /// No description provided for @libVersionLicense.
  ///
  /// In fr, this message translates to:
  /// **'Version {version} · licence {license}'**
  String libVersionLicense(String version, String license);

  /// No description provided for @libNoLicense.
  ///
  /// In fr, this message translates to:
  /// **'non précisée'**
  String get libNoLicense;

  /// No description provided for @libInstall.
  ///
  /// In fr, this message translates to:
  /// **'Installer'**
  String get libInstall;

  /// No description provided for @libInstallTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Installer {name} sur la carte'**
  String libInstallTooltip(String name);

  /// No description provided for @libConnectFirst.
  ///
  /// In fr, this message translates to:
  /// **'Connectez une carte (raw REPL) pour installer une bibliothèque.'**
  String get libConnectFirst;

  /// No description provided for @libDownloading.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement de {name}…'**
  String libDownloading(String name);

  /// No description provided for @libWriting.
  ///
  /// In fr, this message translates to:
  /// **'Copie sur la carte : fichier {done} sur {total}…'**
  String libWriting(int done, int total);

  /// No description provided for @libInstalled.
  ///
  /// In fr, this message translates to:
  /// **'{name} est installée ({count} fichier(s) dans /lib). Essayez « import {module} » dans la console.'**
  String libInstalled(String name, int count, String module);

  /// No description provided for @libGithubTitle.
  ///
  /// In fr, this message translates to:
  /// **'Depuis GitHub ou une adresse'**
  String get libGithubTitle;

  /// No description provided for @libGithubLabel.
  ///
  /// In fr, this message translates to:
  /// **'Adresse de la bibliothèque'**
  String get libGithubLabel;

  /// No description provided for @libGithubHelper.
  ///
  /// In fr, this message translates to:
  /// **'github:auteur/dépôt (avec un package.json), ou l’adresse https d’un fichier .py'**
  String get libGithubHelper;

  /// No description provided for @libInstalledTitle.
  ///
  /// In fr, this message translates to:
  /// **'Installées sur la carte'**
  String get libInstalledTitle;

  /// No description provided for @libInstalledEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune bibliothèque dans /lib.'**
  String get libInstalledEmpty;

  /// No description provided for @libRefreshInstalled.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser la liste des bibliothèques installées'**
  String get libRefreshInstalled;

  /// No description provided for @libRemoveTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer {name} de la carte'**
  String libRemoveTooltip(String name);

  /// No description provided for @libRemoveConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer {name} ?'**
  String libRemoveConfirmTitle(String name);

  /// No description provided for @libRemoveConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Le fichier ou le dossier /lib/{name} sera effacé de la carte.'**
  String libRemoveConfirmBody(String name);

  /// No description provided for @libRemoved.
  ///
  /// In fr, this message translates to:
  /// **'{name} a été supprimée de la carte.'**
  String libRemoved(String name);

  /// No description provided for @libSourceNote.
  ///
  /// In fr, this message translates to:
  /// **'Source : micropython-lib (micropython.org). Les fichiers sont téléchargés par l’appareil puis copiés sur la carte : elle n’a besoin ni de Wi-Fi ni de mip.'**
  String get libSourceNote;

  /// No description provided for @libErrNetwork.
  ///
  /// In fr, this message translates to:
  /// **'{target} : réseau injoignable. Vérifiez la connexion Internet de l’appareil.'**
  String libErrNetwork(String target);

  /// No description provided for @libErrNotFound.
  ///
  /// In fr, this message translates to:
  /// **'{target} : introuvable (ni dans l’index micropython-lib, ni à cette adresse).'**
  String libErrNotFound(String target);

  /// No description provided for @libErrBadPackage.
  ///
  /// In fr, this message translates to:
  /// **'{target} : la description du paquet est illisible.'**
  String libErrBadPackage(String target);

  /// No description provided for @libErrInsecure.
  ///
  /// In fr, this message translates to:
  /// **'{target} : seules les adresses https sont acceptées.'**
  String libErrInsecure(String target);

  /// No description provided for @settingsAppearance.
  ///
  /// In fr, this message translates to:
  /// **'Apparence'**
  String get settingsAppearance;

  /// No description provided for @themeSystem.
  ///
  /// In fr, this message translates to:
  /// **'Comme le système'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get themeDark;

  /// No description provided for @settingsEditor.
  ///
  /// In fr, this message translates to:
  /// **'Éditeur'**
  String get settingsEditor;

  /// No description provided for @settingsFontSize.
  ///
  /// In fr, this message translates to:
  /// **'Taille du texte du code : {size}'**
  String settingsFontSize(int size);

  /// No description provided for @settingsWordWrap.
  ///
  /// In fr, this message translates to:
  /// **'Retour à la ligne automatique'**
  String get settingsWordWrap;

  /// No description provided for @settingsWordWrapHint.
  ///
  /// In fr, this message translates to:
  /// **'Les longues lignes passent à la ligne au lieu de défiler.'**
  String get settingsWordWrapHint;

  /// No description provided for @settingsMonitor.
  ///
  /// In fr, this message translates to:
  /// **'Moniteur série'**
  String get settingsMonitor;

  /// No description provided for @settingsDefaultBaud.
  ///
  /// In fr, this message translates to:
  /// **'Débit par défaut'**
  String get settingsDefaultBaud;

  /// No description provided for @settingsDefaultLineEnding.
  ///
  /// In fr, this message translates to:
  /// **'Fin de ligne par défaut'**
  String get settingsDefaultLineEnding;

  /// No description provided for @settingsDefaultTimestamps.
  ///
  /// In fr, this message translates to:
  /// **'Horodatage du journal'**
  String get settingsDefaultTimestamps;

  /// No description provided for @settingsHelp.
  ///
  /// In fr, this message translates to:
  /// **'Aide'**
  String get settingsHelp;

  /// No description provided for @settingsDiagnostic.
  ///
  /// In fr, this message translates to:
  /// **'Exporter un journal de diagnostic'**
  String get settingsDiagnostic;

  /// No description provided for @settingsDiagnosticHint.
  ///
  /// In fr, this message translates to:
  /// **'Versions, cartes détectées et dernières erreurs, à joindre à un signalement de bug. Ni vos projets ni le flux série n’y figurent.'**
  String get settingsDiagnosticHint;

  /// No description provided for @settingsDiagnosticDone.
  ///
  /// In fr, this message translates to:
  /// **'Journal copié dans le presse-papiers et enregistré : {path}'**
  String settingsDiagnosticDone(String path);

  /// No description provided for @settingsDiagnosticFailed.
  ///
  /// In fr, this message translates to:
  /// **'Le journal n’a pas pu être enregistré : {cause}'**
  String settingsDiagnosticFailed(String cause);

  /// No description provided for @settingsData.
  ///
  /// In fr, this message translates to:
  /// **'Données'**
  String get settingsData;

  /// No description provided for @settingsProjectsFolder.
  ///
  /// In fr, this message translates to:
  /// **'Dossier des projets'**
  String get settingsProjectsFolder;

  /// No description provided for @settingsCopyPath.
  ///
  /// In fr, this message translates to:
  /// **'Copier le chemin'**
  String get settingsCopyPath;

  /// No description provided for @settingsCopied.
  ///
  /// In fr, this message translates to:
  /// **'Copié dans le presse-papiers.'**
  String get settingsCopied;

  /// No description provided for @settingsClearCache.
  ///
  /// In fr, this message translates to:
  /// **'Vider le cache des bibliothèques'**
  String get settingsClearCache;

  /// No description provided for @settingsCacheSize.
  ///
  /// In fr, this message translates to:
  /// **'{size} de bibliothèques téléchargées, gardées pour le travail hors ligne'**
  String settingsCacheSize(String size);

  /// No description provided for @settingsCacheEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune bibliothèque en cache'**
  String get settingsCacheEmpty;

  /// No description provided for @settingsCacheCleared.
  ///
  /// In fr, this message translates to:
  /// **'Cache des bibliothèques vidé.'**
  String get settingsCacheCleared;

  /// No description provided for @settingsAbout.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get settingsAbout;

  /// No description provided for @settingsVersion.
  ///
  /// In fr, this message translates to:
  /// **'Version'**
  String get settingsVersion;

  /// No description provided for @settingsSource.
  ///
  /// In fr, this message translates to:
  /// **'Code source'**
  String get settingsSource;

  /// No description provided for @settingsLicenses.
  ///
  /// In fr, this message translates to:
  /// **'Licences des composants open source'**
  String get settingsLicenses;

  /// No description provided for @settingsLicensesHint.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèques utilisées par NomadIDE et leurs licences'**
  String get settingsLicensesHint;

  /// No description provided for @obSkip.
  ///
  /// In fr, this message translates to:
  /// **'Passer'**
  String get obSkip;

  /// No description provided for @obNext.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get obNext;

  /// No description provided for @obBack.
  ///
  /// In fr, this message translates to:
  /// **'Précédent'**
  String get obBack;

  /// No description provided for @obProgress.
  ///
  /// In fr, this message translates to:
  /// **'Étape {number} sur {total}'**
  String obProgress(int number, int total);

  /// No description provided for @obWelcomeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue dans NomadIDE'**
  String get obWelcomeTitle;

  /// No description provided for @obPlugTitle.
  ///
  /// In fr, this message translates to:
  /// **'Branchez votre carte'**
  String get obPlugTitle;

  /// No description provided for @tourFinish.
  ///
  /// In fr, this message translates to:
  /// **'Terminer'**
  String get tourFinish;

  /// No description provided for @tourWelcomeBody.
  ///
  /// In fr, this message translates to:
  /// **'Programmez vos cartes ESP32 et RP2040 (Pico, Badger 2040) en MicroPython, depuis votre téléphone ou votre ordinateur, sans rien installer d’autre. Cette visite montre où se trouve chaque outil ; elle dure une minute et vous pouvez la passer à tout moment.'**
  String get tourWelcomeBody;

  /// No description provided for @tourPlugBody.
  ///
  /// In fr, this message translates to:
  /// **'Sur ordinateur, un câble USB suffit. Sur téléphone, passez par un adaptateur OTG : Android demande alors l’accès à la carte, acceptez et cochez « toujours ». Les cartes détectées apparaissent dans cette liste ; le bouton d’actualisation la relit. Un câble qui ne fait que charger ne transmet rien : essayez-en un autre si la carte n’apparaît pas.'**
  String get tourPlugBody;

  /// No description provided for @tourMonitorBody.
  ///
  /// In fr, this message translates to:
  /// **'Lisez ici tout ce que la carte écrit sur sa liaison série, et envoyez-lui du texte. Idéal pour comprendre ce qu’elle fait.'**
  String get tourMonitorBody;

  /// No description provided for @tourPythonBody.
  ///
  /// In fr, this message translates to:
  /// **'La console MicroPython de la carte, ses fichiers et ses bibliothèques. C’est ici qu’on envoie un programme et qu’on l’exécute.'**
  String get tourPythonBody;

  /// No description provided for @tourEditorBody.
  ///
  /// In fr, this message translates to:
  /// **'Écrivez et enregistrez vos programmes (MicroPython ou Arduino C/C++). Vos projets restent sur votre appareil.'**
  String get tourEditorBody;

  /// No description provided for @tourFlashBody.
  ///
  /// In fr, this message translates to:
  /// **'Installez MicroPython sur la carte, ou un programme compilé. À faire une fois par carte, ou pour changer de langage.'**
  String get tourFlashBody;

  /// No description provided for @tourSettingsBody.
  ///
  /// In fr, this message translates to:
  /// **'Langue, thème, compilation… et « Revoir la visite guidée » pour recommencer cette visite quand vous voulez.'**
  String get tourSettingsBody;

  /// No description provided for @tourFirstBody.
  ///
  /// In fr, this message translates to:
  /// **'Touchez « Connecter » pour parler à la carte, puis tapez print(\"Bonjour\") dans la console et touchez « Exécuter » : la carte répond dans le journal. Pas de réponse ? Elle n’a peut-être pas encore MicroPython : onglet Flasher, « Firmware MicroPython officiel ».'**
  String get tourFirstBody;

  /// No description provided for @tourTapHint.
  ///
  /// In fr, this message translates to:
  /// **'Touchez la zone éclairée pour continuer.'**
  String get tourTapHint;

  /// No description provided for @tourTryHint.
  ///
  /// In fr, this message translates to:
  /// **'Essayez : cet élément est actif.'**
  String get tourTryHint;

  /// No description provided for @obFirstTitle.
  ///
  /// In fr, this message translates to:
  /// **'Votre premier programme'**
  String get obFirstTitle;

  /// No description provided for @settingsTutorial.
  ///
  /// In fr, this message translates to:
  /// **'Revoir la visite guidée'**
  String get settingsTutorial;

  /// No description provided for @settingsTutorialHint.
  ///
  /// In fr, this message translates to:
  /// **'Les parties de l’application, pas à pas'**
  String get settingsTutorialHint;

  /// No description provided for @updTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mises à jour'**
  String get updTitle;

  /// No description provided for @updChecking.
  ///
  /// In fr, this message translates to:
  /// **'Recherche d’une nouvelle version…'**
  String get updChecking;

  /// No description provided for @updUpToDate.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez la dernière version ({version}).'**
  String updUpToDate(String version);

  /// No description provided for @updAvailable.
  ///
  /// In fr, this message translates to:
  /// **'NomadIDE {version} est disponible : touchez pour l’ouvrir sur GitHub.'**
  String updAvailable(String version);

  /// No description provided for @updFailed.
  ///
  /// In fr, this message translates to:
  /// **'Vérification impossible pour l’instant (pas de réseau ?).'**
  String get updFailed;

  /// No description provided for @updUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore vérifié.'**
  String get updUnknown;

  /// No description provided for @updCheckNow.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier maintenant'**
  String get updCheckNow;

  /// No description provided for @updAuto.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier au démarrage'**
  String get updAuto;

  /// No description provided for @updAutoHint.
  ///
  /// In fr, this message translates to:
  /// **'Une seule requête, vers la liste publique des versions sur GitHub ; rien n’est envoyé sur vous ni sur votre appareil.'**
  String get updAutoHint;

  /// No description provided for @updSnack.
  ///
  /// In fr, this message translates to:
  /// **'NomadIDE {version} est disponible.'**
  String updSnack(String version);

  /// No description provided for @updSnackAction.
  ///
  /// In fr, this message translates to:
  /// **'Voir'**
  String get updSnackAction;

  /// No description provided for @linkOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir dans le navigateur'**
  String get linkOpen;

  /// No description provided for @linkOpenFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d’ouvrir le lien : l’adresse a été copiée dans le presse-papiers.'**
  String get linkOpenFailed;

  /// No description provided for @settingsCompile.
  ///
  /// In fr, this message translates to:
  /// **'Compilation cloud'**
  String get settingsCompile;

  /// No description provided for @settingsCompileHint.
  ///
  /// In fr, this message translates to:
  /// **'Un service compile votre code C/C++ pour les cartes. Rien n’est envoyé tant que vous ne lancez pas une compilation.'**
  String get settingsCompileHint;

  /// No description provided for @settingsCompileUrl.
  ///
  /// In fr, this message translates to:
  /// **'Adresse du service'**
  String get settingsCompileUrl;

  /// No description provided for @settingsCompileUrlInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Adresse invalide : utilisez https://… (http:// n’est accepté que sur votre réseau local).'**
  String get settingsCompileUrlInvalid;

  /// No description provided for @settingsCompileToken.
  ///
  /// In fr, this message translates to:
  /// **'Jeton d’accès'**
  String get settingsCompileToken;

  /// No description provided for @settingsCompileTokenShow.
  ///
  /// In fr, this message translates to:
  /// **'Afficher le jeton'**
  String get settingsCompileTokenShow;

  /// No description provided for @settingsCompileTokenHide.
  ///
  /// In fr, this message translates to:
  /// **'Masquer le jeton'**
  String get settingsCompileTokenHide;

  /// No description provided for @settingsCompileTest.
  ///
  /// In fr, this message translates to:
  /// **'Tester la connexion'**
  String get settingsCompileTest;

  /// No description provided for @settingsCompileTesting.
  ///
  /// In fr, this message translates to:
  /// **'Test en cours…'**
  String get settingsCompileTesting;

  /// No description provided for @settingsCompileTestOk.
  ///
  /// In fr, this message translates to:
  /// **'Connexion réussie : service {version}, jeton accepté.'**
  String settingsCompileTestOk(String version);

  /// No description provided for @edLibrariesTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèques Arduino'**
  String get edLibrariesTooltip;

  /// No description provided for @ccTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Compiler dans le cloud'**
  String get ccTooltip;

  /// No description provided for @ccTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compiler le projet'**
  String get ccTitle;

  /// No description provided for @ccProject.
  ///
  /// In fr, this message translates to:
  /// **'Projet : {name}'**
  String ccProject(String name);

  /// No description provided for @ccBoard.
  ///
  /// In fr, this message translates to:
  /// **'Carte'**
  String get ccBoard;

  /// No description provided for @ccCompile.
  ///
  /// In fr, this message translates to:
  /// **'Compiler'**
  String get ccCompile;

  /// No description provided for @ccCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la compilation'**
  String get ccCancel;

  /// No description provided for @ccNeedSetupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Service non configuré'**
  String get ccNeedSetupTitle;

  /// No description provided for @ccNeedSetupBody.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez l’adresse du service de compilation et votre jeton dans les réglages.'**
  String get ccNeedSetupBody;

  /// No description provided for @ccOpenSettings.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir les réglages'**
  String get ccOpenSettings;

  /// No description provided for @ccModeLocal.
  ///
  /// In fr, this message translates to:
  /// **'Sur cet ordinateur'**
  String get ccModeLocal;

  /// No description provided for @ccModeCloud.
  ///
  /// In fr, this message translates to:
  /// **'Serveur'**
  String get ccModeCloud;

  /// No description provided for @ccLocalHost.
  ///
  /// In fr, this message translates to:
  /// **'Cet ordinateur'**
  String get ccLocalHost;

  /// No description provided for @ccLocalNeedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Outils de compilation à installer'**
  String get ccLocalNeedTitle;

  /// No description provided for @ccLocalNeedBody.
  ///
  /// In fr, this message translates to:
  /// **'Pour compiler sur cet ordinateur, l’app télécharge arduino-cli et les cœurs ESP32 et RP2040 (environ {size}), puis les garde dans son dossier. Ensuite, la compilation fonctionne sans réseau et sans envoyer votre code nulle part.'**
  String ccLocalNeedBody(String size);

  /// No description provided for @ccLocalInstall.
  ///
  /// In fr, this message translates to:
  /// **'Installer'**
  String get ccLocalInstall;

  /// No description provided for @ccLocalStepCli.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement d’arduino-cli…'**
  String get ccLocalStepCli;

  /// No description provided for @ccLocalStepIndex.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour de l’index des cartes…'**
  String get ccLocalStepIndex;

  /// No description provided for @ccLocalStepCore.
  ///
  /// In fr, this message translates to:
  /// **'Installation du cœur {core} ({done} sur {total})…'**
  String ccLocalStepCore(String core, int done, int total);

  /// No description provided for @ccLocalFailed.
  ///
  /// In fr, this message translates to:
  /// **'L’installation a échoué : {detail}'**
  String ccLocalFailed(String detail);

  /// No description provided for @ccLocalUnsupported.
  ///
  /// In fr, this message translates to:
  /// **'Cet ordinateur n’est pas pris en charge pour la compilation locale : utilisez le serveur.'**
  String get ccLocalUnsupported;

  /// No description provided for @settingsLocalToolchain.
  ///
  /// In fr, this message translates to:
  /// **'Outils de compilation locale'**
  String get settingsLocalToolchain;

  /// No description provided for @settingsLocalToolchainReady.
  ///
  /// In fr, this message translates to:
  /// **'Installés : arduino-cli et les cœurs ESP32 et RP2040.'**
  String get settingsLocalToolchainReady;

  /// No description provided for @settingsLocalToolchainMissing.
  ///
  /// In fr, this message translates to:
  /// **'Non installés. Ils s’installent depuis la feuille de compilation, avec « Sur cet ordinateur ».'**
  String get settingsLocalToolchainMissing;

  /// No description provided for @settingsLocalToolchainRemove.
  ///
  /// In fr, this message translates to:
  /// **'Désinstaller'**
  String get settingsLocalToolchainRemove;

  /// No description provided for @settingsLocalToolchainRemoveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Désinstaller les outils de compilation locale ?'**
  String get settingsLocalToolchainRemoveTitle;

  /// No description provided for @settingsLocalToolchainRemoveBody.
  ///
  /// In fr, this message translates to:
  /// **'Libère environ {size} sur le disque. Vos projets ne sont pas touchés, et les outils pourront être réinstallés depuis la feuille de compilation.'**
  String settingsLocalToolchainRemoveBody(String size);

  /// No description provided for @ccPhasePackaging.
  ///
  /// In fr, this message translates to:
  /// **'Préparation du projet…'**
  String get ccPhasePackaging;

  /// No description provided for @ccPhaseUploading.
  ///
  /// In fr, this message translates to:
  /// **'Envoi vers le service…'**
  String get ccPhaseUploading;

  /// No description provided for @ccPhaseQueued.
  ///
  /// In fr, this message translates to:
  /// **'En file d’attente : position {position}'**
  String ccPhaseQueued(int position);

  /// No description provided for @ccPhaseRunning.
  ///
  /// In fr, this message translates to:
  /// **'Compilation en cours…'**
  String get ccPhaseRunning;

  /// No description provided for @ccSucceeded.
  ///
  /// In fr, this message translates to:
  /// **'Compilation réussie en {seconds} s'**
  String ccSucceeded(int seconds);

  /// No description provided for @ccFailed.
  ///
  /// In fr, this message translates to:
  /// **'La compilation a échoué'**
  String get ccFailed;

  /// No description provided for @ccCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Compilation annulée'**
  String get ccCancelled;

  /// No description provided for @ccErrorCount.
  ///
  /// In fr, this message translates to:
  /// **'Erreurs : {count}'**
  String ccErrorCount(int count);

  /// No description provided for @ccWarningCount.
  ///
  /// In fr, this message translates to:
  /// **'Avertissements : {count}'**
  String ccWarningCount(int count);

  /// No description provided for @ccDiagnostics.
  ///
  /// In fr, this message translates to:
  /// **'Erreurs et avertissements'**
  String get ccDiagnostics;

  /// No description provided for @ccOpenFile.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir {file}, ligne {line}'**
  String ccOpenFile(String file, int line);

  /// No description provided for @ccLog.
  ///
  /// In fr, this message translates to:
  /// **'Journal du compilateur'**
  String get ccLog;

  /// No description provided for @ccFlash.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer vers le Flasher'**
  String get ccFlash;

  /// No description provided for @ccFlashWorking.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement du binaire…'**
  String get ccFlashWorking;

  /// No description provided for @ccConsentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer ce code au serveur ?'**
  String get ccConsentTitle;

  /// No description provided for @ccConsentBody.
  ///
  /// In fr, this message translates to:
  /// **'Le projet « {project} » ({files} fichiers, {size}) sera envoyé à {host} pour être compilé. Le serveur ne garde pas votre code après la compilation ; les binaires restent disponibles 30 minutes.'**
  String ccConsentBody(String project, int files, String size, String host);

  /// No description provided for @ccConsentSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer et compiler'**
  String get ccConsentSend;

  /// No description provided for @ccProbNotConfigured.
  ///
  /// In fr, this message translates to:
  /// **'Aucun service de compilation n’est configuré.'**
  String get ccProbNotConfigured;

  /// No description provided for @ccProbBadUrl.
  ///
  /// In fr, this message translates to:
  /// **'L’adresse du service est invalide : utilisez https://… (http:// n’est accepté que sur votre réseau local).'**
  String get ccProbBadUrl;

  /// No description provided for @ccProbUnreachable.
  ///
  /// In fr, this message translates to:
  /// **'Le service de compilation est injoignable. Vérifiez votre connexion et l’adresse dans les réglages.'**
  String get ccProbUnreachable;

  /// No description provided for @ccProbTimeout.
  ///
  /// In fr, this message translates to:
  /// **'Le service n’a pas répondu à temps.'**
  String get ccProbTimeout;

  /// No description provided for @ccProbUnauthorized.
  ///
  /// In fr, this message translates to:
  /// **'Jeton refusé : vérifiez-le dans les réglages.'**
  String get ccProbUnauthorized;

  /// No description provided for @ccProbRejected.
  ///
  /// In fr, this message translates to:
  /// **'Le service a refusé le projet : {detail}'**
  String ccProbRejected(String detail);

  /// No description provided for @ccProbTooLarge.
  ///
  /// In fr, this message translates to:
  /// **'Projet trop volumineux pour le service (limite : {limit}).'**
  String ccProbTooLarge(String limit);

  /// No description provided for @ccProbQueueFull.
  ///
  /// In fr, this message translates to:
  /// **'Le service est très sollicité : réessayez dans un instant.'**
  String get ccProbQueueFull;

  /// No description provided for @ccProbExpired.
  ///
  /// In fr, this message translates to:
  /// **'Ce résultat n’est plus disponible (les binaires ne sont gardés que 30 minutes). Relancez la compilation.'**
  String get ccProbExpired;

  /// No description provided for @ccProbBadResponse.
  ///
  /// In fr, this message translates to:
  /// **'Réponse inattendue du service.'**
  String get ccProbBadResponse;

  /// No description provided for @ccProbUnsupported.
  ///
  /// In fr, this message translates to:
  /// **'Ce service de compilation ne connaît pas cette fonction : il est probablement plus ancien que l’app. Mettez-le à jour (voir le README du service).'**
  String get ccProbUnsupported;

  /// No description provided for @ccProbNoSketch.
  ///
  /// In fr, this message translates to:
  /// **'Ce projet n’a pas de fichier .ino à la racine : le service en a besoin pour compiler.'**
  String get ccProbNoSketch;

  /// No description provided for @ccProbSeveralSketches.
  ///
  /// In fr, this message translates to:
  /// **'Plusieurs fichiers .ino à la racine ({files}) : gardez-en un seul.'**
  String ccProbSeveralSketches(String files);

  /// No description provided for @ccProbSaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d’enregistrer vos modifications avant la compilation.'**
  String get ccProbSaveFailed;

  /// No description provided for @ccProbReadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de lire le projet ({name}).'**
  String ccProbReadFailed(String name);

  /// No description provided for @ccProbDownloadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement du binaire impossible.'**
  String get ccProbDownloadFailed;

  /// No description provided for @ccProbChecksum.
  ///
  /// In fr, this message translates to:
  /// **'Le binaire téléchargé est corrompu (empreinte différente) : relancez la compilation.'**
  String get ccProbChecksum;

  /// No description provided for @prKindLabel.
  ///
  /// In fr, this message translates to:
  /// **'Type de projet'**
  String get prKindLabel;

  /// No description provided for @prKindMicroPython.
  ///
  /// In fr, this message translates to:
  /// **'MicroPython'**
  String get prKindMicroPython;

  /// No description provided for @prKindMicroPythonHint.
  ///
  /// In fr, this message translates to:
  /// **'Du code Python exécuté directement sur la carte.'**
  String get prKindMicroPythonHint;

  /// No description provided for @prKindArduino.
  ///
  /// In fr, this message translates to:
  /// **'Arduino C/C++'**
  String get prKindArduino;

  /// No description provided for @prKindArduinoHint.
  ///
  /// In fr, this message translates to:
  /// **'Un croquis .ino compilé par le service de compilation cloud, avec un exemple Blink pour démarrer.'**
  String get prKindArduinoHint;

  /// No description provided for @prSketchBlinkComment.
  ///
  /// In fr, this message translates to:
  /// **'Blink : fait clignoter la LED de la carte.'**
  String get prSketchBlinkComment;

  /// No description provided for @ccProbLibrariesUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Le catalogue de bibliothèques du service n’est pas encore chargé : réessayez dans un instant.'**
  String get ccProbLibrariesUnavailable;

  /// No description provided for @alButton.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèques'**
  String get alButton;

  /// No description provided for @alButtonCount.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèques ({count})'**
  String alButtonCount(int count);

  /// No description provided for @alTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèques Arduino'**
  String get alTitle;

  /// No description provided for @alProjectSection.
  ///
  /// In fr, this message translates to:
  /// **'Dans ce projet'**
  String get alProjectSection;

  /// No description provided for @alNoneYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucune bibliothèque ajoutée. Cherchez-en une ci-dessous, ou analysez les #include du projet.'**
  String get alNoneYet;

  /// No description provided for @alDependencies.
  ///
  /// In fr, this message translates to:
  /// **'Dépendances : {names}'**
  String alDependencies(String names);

  /// No description provided for @alRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer {name}'**
  String alRemove(String name);

  /// No description provided for @alVersion.
  ///
  /// In fr, this message translates to:
  /// **'Version {version}'**
  String alVersion(String version);

  /// No description provided for @alChangeVersion.
  ///
  /// In fr, this message translates to:
  /// **'Changer de version'**
  String get alChangeVersion;

  /// No description provided for @alSearchLabel.
  ///
  /// In fr, this message translates to:
  /// **'Chercher une bibliothèque'**
  String get alSearchLabel;

  /// No description provided for @alSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Nom, capteur, écran…'**
  String get alSearchHint;

  /// No description provided for @alSearching.
  ///
  /// In fr, this message translates to:
  /// **'Recherche…'**
  String get alSearching;

  /// No description provided for @alResultsCount.
  ///
  /// In fr, this message translates to:
  /// **'{shown} sur {total} résultats'**
  String alResultsCount(int shown, int total);

  /// No description provided for @alNoResults.
  ///
  /// In fr, this message translates to:
  /// **'Aucune bibliothèque ne correspond.'**
  String get alNoResults;

  /// No description provided for @alAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get alAdd;

  /// No description provided for @alAddLibrary.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter {name}'**
  String alAddLibrary(String name);

  /// No description provided for @alAdded.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutée'**
  String get alAdded;

  /// No description provided for @alLicenseUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Licence non précisée'**
  String get alLicenseUnknown;

  /// No description provided for @alLicense.
  ///
  /// In fr, this message translates to:
  /// **'Licence : {license}'**
  String alLicense(String license);

  /// No description provided for @alAuthor.
  ///
  /// In fr, this message translates to:
  /// **'Par {author}'**
  String alAuthor(String author);

  /// No description provided for @alVersionPick.
  ///
  /// In fr, this message translates to:
  /// **'Version'**
  String get alVersionPick;

  /// No description provided for @alVersionLatest.
  ///
  /// In fr, this message translates to:
  /// **'{version} (dernière)'**
  String alVersionLatest(String version);

  /// No description provided for @alLoadingVersions.
  ///
  /// In fr, this message translates to:
  /// **'Chargement des versions…'**
  String get alLoadingVersions;

  /// No description provided for @alExamplesButton.
  ///
  /// In fr, this message translates to:
  /// **'Voir les exemples'**
  String get alExamplesButton;

  /// No description provided for @alExamplesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Exemples de {name}'**
  String alExamplesTitle(String name);

  /// No description provided for @alExamplesLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement des exemples…'**
  String get alExamplesLoading;

  /// No description provided for @alExamplesNone.
  ///
  /// In fr, this message translates to:
  /// **'Cette bibliothèque ne fournit pas d’exemple.'**
  String get alExamplesNone;

  /// No description provided for @alExamplesHint.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un exemple crée un nouveau projet : ses fichiers, la carte de l’écran précédent et cette bibliothèque (version {version}).'**
  String alExamplesHint(String version);

  /// No description provided for @alExampleCreate.
  ///
  /// In fr, this message translates to:
  /// **'Créer un projet à partir de l’exemple {name}'**
  String alExampleCreate(String name);

  /// No description provided for @alExampleCreated.
  ///
  /// In fr, this message translates to:
  /// **'Projet « {project} » créé à partir de l’exemple.'**
  String alExampleCreated(String project);

  /// No description provided for @alScan.
  ///
  /// In fr, this message translates to:
  /// **'Analyser les #include du projet'**
  String get alScan;

  /// No description provided for @alScanning.
  ///
  /// In fr, this message translates to:
  /// **'Analyse du projet…'**
  String get alScanning;

  /// No description provided for @alSuggestionsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèques à ajouter'**
  String get alSuggestionsTitle;

  /// No description provided for @alSuggestionBody.
  ///
  /// In fr, this message translates to:
  /// **'Le projet inclut {header}, qu’aucune bibliothèque ajoutée ne fournit.'**
  String alSuggestionBody(String header);

  /// No description provided for @alSuggestionNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune bibliothèque trouvée pour {header}.'**
  String alSuggestionNone(String header);

  /// No description provided for @alConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Contient bien cet en-tête'**
  String get alConfirmed;

  /// No description provided for @alGuess.
  ///
  /// In fr, this message translates to:
  /// **'Suggestion d’après le nom'**
  String get alGuess;

  /// No description provided for @alAllProvided.
  ///
  /// In fr, this message translates to:
  /// **'Tous les #include du projet sont fournis, par la carte ou par une bibliothèque.'**
  String get alAllProvided;

  /// No description provided for @alMissingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèque manquante ?'**
  String get alMissingTitle;

  /// No description provided for @alMissingBody.
  ///
  /// In fr, this message translates to:
  /// **'{header} est introuvable.'**
  String alMissingBody(String header);

  /// No description provided for @alAddAndCompile.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter et compiler'**
  String get alAddAndCompile;

  /// No description provided for @settingsAgent.
  ///
  /// In fr, this message translates to:
  /// **'Agent IA'**
  String get settingsAgent;

  /// No description provided for @aiHint.
  ///
  /// In fr, this message translates to:
  /// **'Un assistant qui vous aide à écrire, compiler et corriger votre code, avec votre propre compte chez un fournisseur d’IA. Rien n’est envoyé tant que vous ne l’activez pas.'**
  String get aiHint;

  /// No description provided for @aiEnable.
  ///
  /// In fr, this message translates to:
  /// **'Activer l’agent IA'**
  String get aiEnable;

  /// No description provided for @aiEnableHint.
  ///
  /// In fr, this message translates to:
  /// **'Les requêtes sont facturées par le fournisseur, sur votre compte.'**
  String get aiEnableHint;

  /// No description provided for @aiConsentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Activer l’agent IA ?'**
  String get aiConsentTitle;

  /// No description provided for @aiConsentBody.
  ///
  /// In fr, this message translates to:
  /// **'Quand vous écrirez à l’agent, NomadIDE enverra à {host} vos messages, les extraits de fichiers du projet utiles à la réponse, les erreurs de compilation et, si vous l’autorisez, la sortie du moniteur série. Rien ne part avant votre premier message. Le fournisseur facture les requêtes sur votre compte.'**
  String aiConsentBody(String host);

  /// No description provided for @aiConsentLocal.
  ///
  /// In fr, this message translates to:
  /// **'Le modèle tourne sur cet ordinateur ({host}) : vos messages et votre code ne quittent pas votre machine.'**
  String aiConsentLocal(String host);

  /// No description provided for @aiConsentConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Activer'**
  String get aiConsentConfirm;

  /// No description provided for @aiProvider.
  ///
  /// In fr, this message translates to:
  /// **'Fournisseur'**
  String get aiProvider;

  /// No description provided for @aiProviderAnthropic.
  ///
  /// In fr, this message translates to:
  /// **'Anthropic (Claude)'**
  String get aiProviderAnthropic;

  /// No description provided for @aiProviderOpenai.
  ///
  /// In fr, this message translates to:
  /// **'Compatible OpenAI (OpenAI, Mistral, OpenRouter…)'**
  String get aiProviderOpenai;

  /// No description provided for @aiProviderOllama.
  ///
  /// In fr, this message translates to:
  /// **'Ollama (modèle local)'**
  String get aiProviderOllama;

  /// No description provided for @aiBaseUrl.
  ///
  /// In fr, this message translates to:
  /// **'Adresse de l’API'**
  String get aiBaseUrl;

  /// No description provided for @aiKey.
  ///
  /// In fr, this message translates to:
  /// **'Clé d’API'**
  String get aiKey;

  /// No description provided for @aiKeyShow.
  ///
  /// In fr, this message translates to:
  /// **'Afficher la clé'**
  String get aiKeyShow;

  /// No description provided for @aiKeyHide.
  ///
  /// In fr, this message translates to:
  /// **'Masquer la clé'**
  String get aiKeyHide;

  /// No description provided for @aiKeyStored.
  ///
  /// In fr, this message translates to:
  /// **'Clé enregistrée dans le coffre du système.'**
  String get aiKeyStored;

  /// No description provided for @aiKeyNotStored.
  ///
  /// In fr, this message translates to:
  /// **'Le coffre du système a refusé la clé : elle ne vaut que pour cette session.'**
  String get aiKeyNotStored;

  /// No description provided for @aiModel.
  ///
  /// In fr, this message translates to:
  /// **'Modèle'**
  String get aiModel;

  /// No description provided for @aiModelHint.
  ///
  /// In fr, this message translates to:
  /// **'Testez la clé pour obtenir la liste des modèles.'**
  String get aiModelHint;

  /// No description provided for @aiEffort.
  ///
  /// In fr, this message translates to:
  /// **'Effort de raisonnement'**
  String get aiEffort;

  /// No description provided for @aiEffortHint.
  ///
  /// In fr, this message translates to:
  /// **'Plus d’effort : de meilleures réponses aux problèmes difficiles, mais plus de jetons consommés.'**
  String get aiEffortHint;

  /// No description provided for @aiEffortLow.
  ///
  /// In fr, this message translates to:
  /// **'Faible'**
  String get aiEffortLow;

  /// No description provided for @aiEffortMedium.
  ///
  /// In fr, this message translates to:
  /// **'Moyen'**
  String get aiEffortMedium;

  /// No description provided for @aiEffortHigh.
  ///
  /// In fr, this message translates to:
  /// **'Élevé'**
  String get aiEffortHigh;

  /// No description provided for @aiEffortXhigh.
  ///
  /// In fr, this message translates to:
  /// **'Très élevé'**
  String get aiEffortXhigh;

  /// No description provided for @aiEffortMax.
  ///
  /// In fr, this message translates to:
  /// **'Maximal'**
  String get aiEffortMax;

  /// No description provided for @aiTest.
  ///
  /// In fr, this message translates to:
  /// **'Tester la clé'**
  String get aiTest;

  /// No description provided for @aiTesting.
  ///
  /// In fr, this message translates to:
  /// **'Test en cours…'**
  String get aiTesting;

  /// No description provided for @aiTestOk.
  ///
  /// In fr, this message translates to:
  /// **'Clé acceptée : {count, plural, =1{1 modèle disponible} other{{count} modèles disponibles}}.'**
  String aiTestOk(int count);

  /// No description provided for @aiErrUnauthorized.
  ///
  /// In fr, this message translates to:
  /// **'Clé refusée par le fournisseur.'**
  String get aiErrUnauthorized;

  /// No description provided for @aiErrNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Adresse ou modèle introuvable chez le fournisseur.'**
  String get aiErrNotFound;

  /// No description provided for @aiErrRateLimited.
  ///
  /// In fr, this message translates to:
  /// **'Trop de requêtes, ou crédit épuisé chez le fournisseur.'**
  String get aiErrRateLimited;

  /// No description provided for @aiErrBilling.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte n’a pas accès à ce modèle (abonnement ou crédit requis chez le fournisseur). Choisissez un autre modèle dans les réglages. Détail : {message}'**
  String aiErrBilling(String message);

  /// No description provided for @aiErrUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Le fournisseur est surchargé ou indisponible. Réessayez dans un moment.'**
  String get aiErrUnavailable;

  /// No description provided for @aiErrBadRequest.
  ///
  /// In fr, this message translates to:
  /// **'Requête refusée par le fournisseur : {message}'**
  String aiErrBadRequest(String message);

  /// No description provided for @aiErrNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Fournisseur injoignable. Vérifiez la connexion, ou qu’Ollama est lancé.'**
  String get aiErrNetwork;

  /// No description provided for @aiErrProtocol.
  ///
  /// In fr, this message translates to:
  /// **'Réponse inattendue du fournisseur : {detail}'**
  String aiErrProtocol(String detail);

  /// No description provided for @agentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Agent IA'**
  String get agentTitle;

  /// No description provided for @agentClose.
  ///
  /// In fr, this message translates to:
  /// **'Fermer l’agent'**
  String get agentClose;

  /// No description provided for @agentNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle conversation'**
  String get agentNew;

  /// No description provided for @agentInputHint.
  ///
  /// In fr, this message translates to:
  /// **'Posez une question sur votre code…'**
  String get agentInputHint;

  /// No description provided for @agentSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get agentSend;

  /// No description provided for @agentStop.
  ///
  /// In fr, this message translates to:
  /// **'Arrêter la réponse'**
  String get agentStop;

  /// No description provided for @agentEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Posez une question sur le fichier ouvert, une erreur de compilation ou votre montage. L’agent reçoit le fichier ouvert, la carte du projet et les erreurs de la dernière compilation.'**
  String get agentEmpty;

  /// No description provided for @agentSuggestExplain.
  ///
  /// In fr, this message translates to:
  /// **'Explique ce code'**
  String get agentSuggestExplain;

  /// No description provided for @agentSuggestFix.
  ///
  /// In fr, this message translates to:
  /// **'Pourquoi ça ne compile pas ?'**
  String get agentSuggestFix;

  /// No description provided for @agentExplainErrorPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Explique l’erreur de compilation et comment la corriger.'**
  String get agentExplainErrorPrompt;

  /// No description provided for @agentWithContext.
  ///
  /// In fr, this message translates to:
  /// **'Joindre le fichier, la carte et les erreurs'**
  String get agentWithContext;

  /// No description provided for @agentAttached.
  ///
  /// In fr, this message translates to:
  /// **'Joint : {summary}'**
  String agentAttached(String summary);

  /// No description provided for @agentErrorCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 erreur} other{{count} erreurs}}'**
  String agentErrorCount(int count);

  /// No description provided for @agentDisabledTitle.
  ///
  /// In fr, this message translates to:
  /// **'L’agent IA n’est pas activé'**
  String get agentDisabledTitle;

  /// No description provided for @agentDisabledBody.
  ///
  /// In fr, this message translates to:
  /// **'Activez-le dans les réglages et choisissez votre fournisseur. Votre clé reste sur cet appareil.'**
  String get agentDisabledBody;

  /// No description provided for @agentNotReadyTitle.
  ///
  /// In fr, this message translates to:
  /// **'L’agent IA n’est pas prêt'**
  String get agentNotReadyTitle;

  /// No description provided for @agentNotReadyBody.
  ///
  /// In fr, this message translates to:
  /// **'Renseignez la clé et le modèle dans les réglages.'**
  String get agentNotReadyBody;

  /// No description provided for @agentOpenSettings.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir les réglages'**
  String get agentOpenSettings;

  /// No description provided for @agentThinking.
  ///
  /// In fr, this message translates to:
  /// **'L’agent réfléchit…'**
  String get agentThinking;

  /// No description provided for @agentStopped.
  ///
  /// In fr, this message translates to:
  /// **'Réponse interrompue.'**
  String get agentStopped;

  /// No description provided for @agentRefused.
  ///
  /// In fr, this message translates to:
  /// **'Le fournisseur a refusé de répondre à cette demande.'**
  String get agentRefused;

  /// No description provided for @agentTruncated.
  ///
  /// In fr, this message translates to:
  /// **'Réponse coupée : elle dépassait la longueur maximale.'**
  String get agentTruncated;

  /// No description provided for @agentTokens.
  ///
  /// In fr, this message translates to:
  /// **'{input} jetons envoyés · {output} reçus'**
  String agentTokens(int input, int output);

  /// No description provided for @agentCopy.
  ///
  /// In fr, this message translates to:
  /// **'Copier'**
  String get agentCopy;

  /// No description provided for @agentCopied.
  ///
  /// In fr, this message translates to:
  /// **'Copié.'**
  String get agentCopied;

  /// No description provided for @ccAskAgent.
  ///
  /// In fr, this message translates to:
  /// **'Expliquer avec l’agent'**
  String get ccAskAgent;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
