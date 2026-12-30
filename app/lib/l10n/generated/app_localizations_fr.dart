// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'NomadIDE';

  @override
  String get navMonitor => 'Moniteur';

  @override
  String get navMicroPython => 'MicroPython';

  @override
  String get navEditor => 'Éditeur';

  @override
  String get navSettings => 'Réglages';

  @override
  String get settingsTitle => 'NomadIDE · Réglages';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageEnglish => 'English';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonOk => 'OK';

  @override
  String get commonCreate => 'Créer';

  @override
  String get commonRename => 'Renommer';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonReplace => 'Remplacer';

  @override
  String bytesB(int count) {
    return '$count o';
  }

  @override
  String bytesKb(String value) {
    return '$value Ko';
  }

  @override
  String bytesMb(String value) {
    return '$value Mo';
  }

  @override
  String get monTitle => 'NomadIDE · Moniteur série';

  @override
  String get monStatusConnected => 'Connecté';

  @override
  String get monStatusConnecting => 'Connexion…';

  @override
  String get monStatusDisconnected => 'Déconnecté';

  @override
  String monTransportTooltip(String name) {
    return 'Transport : $name';
  }

  @override
  String get transportDesktop => 'Port série (libserialport)';

  @override
  String get transportAndroidUsb => 'USB OTG (Android)';

  @override
  String get transportSimulated => 'Simulateur';

  @override
  String get transportUnsupported => 'Non pris en charge';

  @override
  String get monBoardLabel => 'Carte';

  @override
  String get monNoBoardDetected => 'Aucune carte détectée';

  @override
  String get monChooseBoard => 'Choisir une carte';

  @override
  String get monRefreshList => 'Actualiser la liste';

  @override
  String get monBaudLabel => 'Débit (bauds)';

  @override
  String get monConnect => 'Connecter';

  @override
  String get monConnecting => 'Connexion…';

  @override
  String get monDisconnect => 'Déconnecter';

  @override
  String get monDtrTooltip => 'Data Terminal Ready';

  @override
  String get monRtsTooltip => 'Request To Send';

  @override
  String get monResetTooltip =>
      'Reset matériel via RTS (cartes ESP32/ESP8266 à circuit auto-reset)';

  @override
  String get monBootloader => 'Bootloader';

  @override
  String get monBootloaderTooltip =>
      'Séquence esptool : redémarre l’ESP32 en mode téléchargement';

  @override
  String get monCtrlCTooltip => 'Interrompre le programme (MicroPython)';

  @override
  String get monCtrlDTooltip => 'Soft reboot (MicroPython)';

  @override
  String get monHex => 'HEX';

  @override
  String get monHexTooltip => 'Afficher les octets en hexadécimal';

  @override
  String get monTimestamp => 'Horodatage';

  @override
  String get monClear => 'Effacer';

  @override
  String monByteCounters(String rx, String tx) {
    return 'RX $rx · TX $tx';
  }

  @override
  String get monInputHintConnected =>
      'Commande… (Entrée pour envoyer, ↑/↓ historique)';

  @override
  String get monInputHintDisconnected => 'Connectez une carte';

  @override
  String get monLineEndingTooltip => 'Fin de ligne ajoutée à l’envoi';

  @override
  String get monLineEndingNone => 'Aucune';

  @override
  String get monSend => 'Envoyer';

  @override
  String get monEmptyLog =>
      'Connectez une carte : le flux série s’affichera ici.';

  @override
  String monLogEnumerationFailed(String error) {
    return 'Énumération des ports impossible : $error';
  }

  @override
  String monLogAttached(String name) {
    return 'Branché : $name';
  }

  @override
  String monLogDetached(String name) {
    return 'Débranché : $name';
  }

  @override
  String monLogConnectedTo(String name, String config) {
    return 'Connecté à $name ($config)';
  }

  @override
  String monLogConnectFailed(String error) {
    return 'Connexion impossible : $error';
  }

  @override
  String get monLogDisconnected => 'Déconnecté.';

  @override
  String get monLogDeviceLost => 'La carte a été débranchée.';

  @override
  String get monLogConnectionError => 'Connexion interrompue par une erreur.';

  @override
  String monLogBaud(String baud) {
    return 'Débit : $baud bauds';
  }

  @override
  String get monLogReset => 'Reset matériel (impulsion RTS → EN)';

  @override
  String get monLogBootloader =>
      'Séquence bootloader ESP envoyée : la ROM attend esptool';

  @override
  String get mpTitle => 'NomadIDE · MicroPython';

  @override
  String get mpTabConsole => 'Console';

  @override
  String get mpTabFiles => 'Fichiers';

  @override
  String get mpConnectRawRepl => 'Connecter (raw REPL)';

  @override
  String mpTransferLine(String arrow, String name, int done, int total) {
    return '$arrow $name · $done / $total o';
  }

  @override
  String get mpParentFolder => 'Dossier parent';

  @override
  String get mpRefresh => 'Actualiser';

  @override
  String get mpNewFile => 'Nouveau fichier';

  @override
  String get mpNewFolder => 'Nouveau dossier';

  @override
  String get mpUploadFromProject =>
      'Envoyer sur la carte un fichier d’un projet';

  @override
  String get mpSelfTest => 'Test de transfert (débit et intégrité)';

  @override
  String get mpFolderEmpty => 'Dossier vide';

  @override
  String get mpNotConnected => 'Non connecté';

  @override
  String get mpRunFile => 'Exécuter ce fichier';

  @override
  String get mpActions => 'Actions';

  @override
  String get mpMenuRename => 'Renommer…';

  @override
  String get mpMenuDownload => 'Télécharger vers un projet…';

  @override
  String get mpMenuDelete => 'Supprimer…';

  @override
  String get mpRenameOnBoardTitle => 'Renommer sur la carte';

  @override
  String get mpNewName => 'Nouveau nom';

  @override
  String get mpReplaceFileTitle => 'Remplacer le fichier ?';

  @override
  String mpReplaceFileMessage(String name, String folder) {
    return '« $name » existe déjà dans $folder sur la carte. Il sera remplacé.';
  }

  @override
  String get mpDownloadTitle => 'Télécharger vers un projet';

  @override
  String get mpDownload => 'Télécharger';

  @override
  String mpBinaryFile(int bytes) {
    return 'Fichier binaire ($bytes octets) : aucun aperçu disponible.';
  }

  @override
  String get mpNameLabel => 'Nom';

  @override
  String get mpContentLabel => 'Contenu';

  @override
  String get mpNewFileSample => 'print(\"fichier de test\")\n';

  @override
  String get mpWriteToBoard => 'Écrire sur la carte';

  @override
  String mpDeleteTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get mpDeleteWarning => 'Cette action est définitive.';

  @override
  String mpImageTitle(String name, int bytes) {
    return '$name ($bytes octets)';
  }

  @override
  String get mpImageUnreadable =>
      'Image illisible ou format non pris en charge.';

  @override
  String get mpConsoleHint => 'Code MicroPython (Ctrl+Entrée pour exécuter)';

  @override
  String get mpStop => 'Arrêter';

  @override
  String get mpRun => 'Exécuter';

  @override
  String get mpDefaultCode => 'print(\"Bonjour depuis NomadIDE\")';

  @override
  String get snippetMemory => 'mémoire';

  @override
  String get snippetError => 'erreur';

  @override
  String get snippetLoop => 'boucle 3 s';

  @override
  String get snippetInfinite => 'boucle infinie';

  @override
  String get qkTabTooltip => 'Insérer une indentation';

  @override
  String qkInsert(String symbol) {
    return 'Insérer $symbol';
  }

  @override
  String get qkCtrlCTooltip => 'Interrompre le programme en cours';

  @override
  String get qkCtrlDTooltip => 'Redémarrer l’interpréteur (soft reset)';

  @override
  String mpLogPortOpened(String name) {
    return 'Port ouvert : $name';
  }

  @override
  String get mpLogRawActive => 'Raw REPL actif.';

  @override
  String get mpLogDone => 'Terminé.';

  @override
  String get mpLogDoneWithError => 'Terminé avec erreur.';

  @override
  String get mpLogSoftResetting => 'Redémarrage logiciel…';

  @override
  String get mpLogSoftReset => 'Interpréteur redémarré.';

  @override
  String mpLogSelfTestStart(String kb) {
    return 'Test de transfert : $kb Ko, CRC32 vérifié par la carte.';
  }

  @override
  String mpLogSelfTestRow(
      String chunk, String write, String read, String verdict) {
    return '· morceaux de $chunk o : écriture $write, lecture $read, $verdict';
  }

  @override
  String get mpSelfTestSame => 'relecture identique ✓';

  @override
  String get mpSelfTestDiff => 'RELECTURE DIFFÉRENTE ✗';

  @override
  String mpLogSelfTestFail(String chunk, String error) {
    return '· morceaux de $chunk o : ÉCHEC ✗ $error';
  }

  @override
  String get mpLogSelfTestDone => 'Test de transfert terminé.';

  @override
  String mpRate(String kbps, String secs) {
    return '$kbps Ko/s ($secs s)';
  }

  @override
  String mpLogRead(String path, int bytes) {
    return 'Lu $path ($bytes octets)';
  }

  @override
  String mpLogWritten(String path, int bytes) {
    return 'Écrit $path ($bytes octets, CRC32 vérifié)';
  }

  @override
  String mpLogDeleted(String path) {
    return 'Supprimé $path';
  }

  @override
  String mpLogRenamed(String from, String to) {
    return 'Renommé $from en $to';
  }

  @override
  String mpLogLocalReadFailed(String name) {
    return 'Lecture locale impossible : « $name »';
  }

  @override
  String mpLogDownloadCorrupt(String received, String expected) {
    return 'Téléchargement corrompu : $received octets reçus pour $expected attendus.';
  }

  @override
  String mpLogLocalSaveFailed(String name) {
    return 'Enregistrement local impossible : « $name »';
  }

  @override
  String mpLogDownloaded(String from, String to, int bytes) {
    return 'Téléchargé $from vers $to ($bytes octets, CRC32 vérifié)';
  }

  @override
  String mpLogFolderCreated(String path) {
    return 'Dossier créé $path';
  }

  @override
  String get mpLogResync => 'Session désynchronisée, nouvelle tentative…';

  @override
  String get mpLogResynced => 'Session rétablie.';

  @override
  String mpLogResyncFailed(String error) {
    return 'Resynchronisation impossible : $error';
  }

  @override
  String get edTitle => 'NomadIDE · Éditeur';

  @override
  String get edDraftsTitle => 'Reprendre le travail non enregistré ?';

  @override
  String get edDraftsIntro =>
      'L’application s’est fermée avant l’enregistrement de ces fichiers :';

  @override
  String edDraftItem(String name) {
    return '• $name';
  }

  @override
  String edDraftItemProject(String name, String project) {
    return '• $name  ($project)';
  }

  @override
  String get edDraftsDiscard => 'Abandonner';

  @override
  String get edDraftsRestore => 'Restaurer';

  @override
  String edReplaceFileMessage(String path, String project) {
    return '« $path » existe déjà dans le projet « $project ». Son contenu sera remplacé.';
  }

  @override
  String get edSendTitle => 'Envoyer sur la carte';

  @override
  String get edSendPathLabel => 'Chemin sur la carte';

  @override
  String get edSendHelper => 'Ex. /main.py (lancé au démarrage de la carte)';

  @override
  String get edSend => 'Envoyer';

  @override
  String edSentSnack(String path) {
    return 'Envoyé sur la carte : $path (CRC32 vérifié)';
  }

  @override
  String edCloseTitle(String name) {
    return 'Enregistrer « $name » ?';
  }

  @override
  String get edCloseBody => 'Ce fichier a des modifications non enregistrées.';

  @override
  String get edDontSave => 'Ne pas enregistrer';

  @override
  String get edSaveTooltip => 'Enregistrer sur l’appareil (Ctrl+S)';

  @override
  String get edSendTooltip => 'Envoyer sur la carte';

  @override
  String get edConnectBoardHint => 'Connectez une carte (onglet MicroPython)';

  @override
  String get edRunTooltip =>
      'Exécuter la sélection ou le fichier sur la carte (sans enregistrer)';

  @override
  String get edHideOutput => 'Masquer la sortie';

  @override
  String get edShowOutput => 'Afficher la sortie';

  @override
  String get edEmptyTitle => 'Aucun fichier ouvert.';

  @override
  String get edEmptyBody =>
      'Créez un fichier, ouvrez-en un depuis vos projets (menu en haut à gauche), ou touchez un fichier de la carte dans l’onglet MicroPython.';

  @override
  String edRunLabelSelection(String name) {
    return 'run $name (sélection)';
  }

  @override
  String get prNoProjects => 'Aucun projet.';

  @override
  String get prLoading => 'Chargement…';

  @override
  String get prNewProject => 'Nouveau projet';

  @override
  String get prProjectEmpty => 'Projet vide';

  @override
  String get prProjectNameLabel => 'Nom du projet';

  @override
  String get prDefaultProjectName => 'Mon projet';

  @override
  String get prProjects => 'Projets';

  @override
  String get prProjectActions => 'Actions du projet';

  @override
  String get prMenuNewProject => 'Nouveau projet…';

  @override
  String get prMenuRenameProject => 'Renommer le projet…';

  @override
  String get prMenuDeleteProject => 'Supprimer le projet…';

  @override
  String get prRenameProjectTitle => 'Renommer le projet';

  @override
  String get prDeleteProjectTitle => 'Supprimer le projet ?';

  @override
  String prDeleteProjectMessage(String name) {
    return 'Le projet « $name » et tous ses fichiers seront supprimés de cet appareil. Cette action est définitive.';
  }

  @override
  String get prFileNameLabel => 'Nom du fichier';

  @override
  String get prFolderNameLabel => 'Nom du dossier';

  @override
  String get prMenuUpload => 'Envoyer sur la carte';

  @override
  String get prMenuUploadDisconnected =>
      'Envoyer sur la carte (carte non connectée)';

  @override
  String get prDeleteFolderTitle => 'Supprimer le dossier ?';

  @override
  String get prDeleteFileTitle => 'Supprimer le fichier ?';

  @override
  String prDeleteFolderMessage(String name) {
    return '« $name » et tout son contenu seront supprimés de cet appareil.';
  }

  @override
  String prDeleteFileMessage(String name) {
    return '« $name » sera supprimé de cet appareil.';
  }

  @override
  String get sdSaveTitle => 'Enregistrer sur cet appareil';

  @override
  String get sdProject => 'Projet';

  @override
  String get sdNewProjectItem => 'Nouveau projet…';

  @override
  String get sdNewProjectName => 'Nom du nouveau projet';

  @override
  String get sdFileLabel => 'Fichier';

  @override
  String get sdFileHelper => 'Ex. main.py ou lib/capteur.py';

  @override
  String get pfTitle => 'Choisir un fichier à envoyer';

  @override
  String get pfNoProject => 'Aucun projet';

  @override
  String get pfNothing => 'Rien ici';

  @override
  String get navFlash => 'Flasher';

  @override
  String get flashTitle => 'NomadIDE · Flasher un programme';

  @override
  String get flashUnsupported =>
      'La copie d’un fichier .uf2 n’est pas encore possible sur ce système (Android : prévu via le protocole PICOBOOT).';

  @override
  String get flashStepFile => 'Fichier du programme';

  @override
  String get flashPickFile => 'Choisir un fichier .uf2';

  @override
  String get flashNoFile => 'Aucun fichier choisi';

  @override
  String flashFileInfo(String family, String amount, int blocks) {
    return '$family · $amount · $blocks blocs';
  }

  @override
  String get flashFamilyUnknown => 'famille non précisée';

  @override
  String get flashStepBoard => 'Carte';

  @override
  String get flashBoardHint =>
      'La carte redémarre toute seule en bootloader. Sinon : Raspberry Pi Pico, maintenez le bouton BOOTSEL en branchant le câble USB, puis relâchez ; nice!nano, reliez deux fois rapidement la broche RST à GND.';

  @override
  String flashDriveFound(String drive, String board) {
    return 'Disque du bootloader détecté : $drive ($board)';
  }

  @override
  String get flashDriveNone =>
      'Aucun disque de bootloader détecté pour l’instant.';

  @override
  String get flashStepRun => 'Écriture';

  @override
  String get flashRun => 'Flasher';

  @override
  String get flashPhaseTouching => 'Redémarrage de la carte en bootloader…';

  @override
  String get flashPhaseWaiting => 'Attente du disque du bootloader…';

  @override
  String flashPhaseCopying(int percent) {
    return 'Copie vers la carte… $percent %';
  }

  @override
  String get flashPhaseRebooting => 'Attente du redémarrage de la carte…';

  @override
  String flashDone(String amount) {
    return 'Programme écrit ($amount). La carte a redémarré et exécute le nouveau programme.';
  }

  @override
  String get flashNoReboot =>
      'Le fichier a été copié mais la carte n’a pas redémarré : elle a sans doute refusé le programme (mauvaise puce ?). Vérifiez que le fichier est prévu pour cette carte.';

  @override
  String get flashNoDrive =>
      'Aucun disque de bootloader n’est apparu. Raspberry Pi Pico : maintenez BOOTSEL en branchant le câble USB, puis relâchez. nice!nano : reliez deux fois rapidement RST à GND. Puis recommencez.';

  @override
  String flashCopyFailed(int done, int total, String cause) {
    return 'Copie interrompue à $done sur $total octets ($cause). La carte peut contenir un programme incomplet : débranchez-la, maintenez BOOTSEL en la rebranchant, puis recommencez.';
  }

  @override
  String flashBadFile(String reason) {
    return 'Fichier UF2 invalide : $reason';
  }

  @override
  String flashWrongFamily(String family) {
    return 'Ce fichier est prévu pour une autre puce ($family) que la carte en bootloader.';
  }

  @override
  String flashReadFailed(String cause) {
    return 'Lecture du fichier impossible : $cause';
  }

  @override
  String get flashTargetRp2 => 'UF2 (RP2040, nRF52840)';

  @override
  String get flashTargetEsp => 'ESP (.bin)';

  @override
  String get espPickFile => 'Choisir un fichier .bin';

  @override
  String espFileInfo(String amount) {
    return '$amount';
  }

  @override
  String get espOffsetLabel => 'Adresse d’écriture (hexadécimal)';

  @override
  String get espOffsetHelper =>
      'Application seule : 0x10000. Image complète avec bootloader : 0x0.';

  @override
  String get espBaudLabel => 'Débit d’écriture';

  @override
  String get espBoardHint =>
      'La carte est mise en mode téléchargement par les lignes DTR/RTS. Si elle ne répond pas : maintenez BOOT, appuyez brièvement sur EN (RESET), relâchez BOOT, puis recommencez.';

  @override
  String get espNoBoard => 'Aucune carte série détectée.';

  @override
  String get espPhaseConnecting => 'Connexion au bootloader de la puce…';

  @override
  String espPhaseWriting(int percent) {
    return 'Écriture… $percent %';
  }

  @override
  String get espPhaseVerifying => 'Vérification de la flash (MD5)…';

  @override
  String get espPhaseRestarting => 'Redémarrage de la carte…';

  @override
  String espDone(String chip, String amount) {
    return 'Programme écrit sur $chip ($amount) et vérifié. La carte a redémarré.';
  }

  @override
  String espDoneUnverified(String chip, String amount) {
    return 'Programme écrit sur $chip ($amount). Cette puce ne permet pas la vérification ; la carte a redémarré.';
  }

  @override
  String espBadOffset(String value) {
    return 'Adresse invalide : « $value ». Exemple : 0x10000.';
  }

  @override
  String espInterrupted(String cause) {
    return '$cause L’écriture a été interrompue : la carte peut contenir un programme incomplet. Remettez-la en mode téléchargement (BOOT + EN) et recommencez.';
  }

  @override
  String get errSerialUnsupportedIos =>
      'iOS n’autorise pas l’accès aux adaptateurs USB-série : pas d’API USB Host publique, seuls les accessoires certifiés MFi sont accessibles. Utilisez le mode simulé, et plus tard les transports BLE ou WebREPL.';

  @override
  String errSerialUnsupportedPlatform(String platform) {
    return 'Plateforme non prise en charge : $platform.';
  }

  @override
  String errDeviceNotFound(String device) {
    return '$device n’est plus connecté.';
  }

  @override
  String errPortNotFound(String path) {
    return 'Port $path introuvable.';
  }

  @override
  String get errUsbPermissionDenied =>
      'Permission USB refusée, ou puce USB-série non prise en charge.';

  @override
  String errPortPermissionDenied(String path, String os) {
    return 'Impossible d’ouvrir $path : $os. Ajoutez votre utilisateur au groupe « dialout » (Debian/Ubuntu) ou « uucp » (Arch), puis rouvrez votre session.';
  }

  @override
  String errOpenFailedPath(String path, String os) {
    return 'Impossible d’ouvrir $path : $os. Le port est peut-être utilisé par une autre application (Arduino IDE, Thonny…).';
  }

  @override
  String errOpenFailedDevice(String device) {
    return 'Ouverture de $device impossible.';
  }

  @override
  String get errUnknownOsError => 'erreur inconnue';

  @override
  String get errUsbPortCreateFailed => 'Création du port USB impossible.';

  @override
  String get errUsbStreamUnavailable => 'Flux de réception USB indisponible.';

  @override
  String errAlreadyOpen(String device) {
    return '$device est déjà ouvert.';
  }

  @override
  String get errConnectionClosed => 'La connexion est fermée.';

  @override
  String get errClosedDuringRead => 'Le port a été fermé pendant la lecture.';

  @override
  String get errReadFailed => 'Erreur de lecture sur le port série.';

  @override
  String errNoResponse(int timeoutMs) {
    return 'Aucune réponse de la carte après $timeoutMs ms.';
  }

  @override
  String errOperationWrite(String device) {
    return 'Écriture impossible sur $device.';
  }

  @override
  String errOperationConfigure(String device) {
    return 'Configuration impossible sur $device.';
  }

  @override
  String errOperationDtr(String device) {
    return 'Pilotage DTR impossible sur $device.';
  }

  @override
  String errOperationRts(String device) {
    return 'Pilotage RTS impossible sur $device.';
  }

  @override
  String get errUnsupportedStopBits =>
      '1,5 bit de stop non pris en charge par libserialport.';

  @override
  String errWriteTimeout(int remaining, int seconds) {
    return 'Écriture interrompue : $remaining octets non envoyés après $seconds s.';
  }

  @override
  String errSerialOther(String message) {
    return 'Erreur série : $message';
  }

  @override
  String get errLinkReadFailed => 'Erreur de lecture sur le lien.';

  @override
  String get errLinkClosed =>
      'La carte a été débranchée ou la connexion a été coupée.';

  @override
  String errRawReplNotEntered(int attempts) {
    return 'La carte ne passe pas en raw REPL après $attempts tentatives. Vérifiez qu’il s’agit bien d’une carte MicroPython et que le port n’est pas utilisé ailleurs.';
  }

  @override
  String errProgramTimeout(int timeoutMs) {
    return 'Le programme a dépassé $timeoutMs ms et a été interrompu.';
  }

  @override
  String get errBusy => 'Une exécution est en cours.';

  @override
  String get errNotActive => 'Raw REPL inactif : connectez-vous d’abord.';

  @override
  String get errSessionBroken =>
      'Session désynchronisée : reconnectez-vous pour la rétablir.';

  @override
  String errUnexpectedAck(String hex) {
    return 'Réponse inattendue au lieu de « OK » : $hex.';
  }

  @override
  String errUnexpectedCrcReply(String reply) {
    return 'Réponse inattendue au calcul du CRC : « $reply ».';
  }

  @override
  String errIntegrity(String path, int expectedSize, int actualSize) {
    return 'Transfert corrompu sur $path : $expectedSize octets attendus, $actualSize reçus.';
  }

  @override
  String errProtocolOther(String message) {
    return 'Erreur de protocole : $message';
  }

  @override
  String errStorageInvalidName(String name) {
    return 'Nom invalide $name. Évitez les caractères / \\ : * ? \" < > | et les noms réservés (CON, NUL…).';
  }

  @override
  String errStorageAlreadyExists(String name) {
    return '$name existe déjà.';
  }

  @override
  String errStorageNotFound(String name) {
    return '$name est introuvable.';
  }

  @override
  String errStorageOutsideProject(String name) {
    return 'Chemin refusé $name : il sortirait du projet.';
  }

  @override
  String errStorageIo(String name, String cause) {
    return 'Erreur de stockage $name: $cause.';
  }

  @override
  String errEspSyncFailed(int attempts) {
    return 'Le bootloader de l’ESP ne répond pas ($attempts essais). Vérifiez le câble, puis maintenez le bouton BOOT en appuyant brièvement sur EN (RESET).';
  }

  @override
  String errEspRom(String command, String error) {
    return 'Le bootloader de l’ESP a refusé la commande 0x$command (erreur 0x$error).';
  }

  @override
  String errEspBadPacket(String hex) {
    return 'Réponse illisible du bootloader de l’ESP : $hex';
  }

  @override
  String errEspVerifyFailed(String expected, String actual) {
    return 'La flash ne correspond pas au fichier envoyé (MD5 attendu $expected, lu $actual). Recommencez ; si cela se reproduit, vérifiez le câble.';
  }

  @override
  String espImageFull(String chip, String offset) {
    return 'Image complète pour $chip (bootloader inclus) : adresse réglée sur $offset.';
  }

  @override
  String espImageApp(String chip, String offset) {
    return 'Application pour $chip : adresse réglée sur $offset.';
  }

  @override
  String espWrongOffset(String chip, String expected, String given) {
    return 'Ce fichier est une image complète pour $chip : il doit être écrit à l’adresse $expected, pas à $given. Corrigez l’adresse.';
  }

  @override
  String espWrongChip(String expected, String actual) {
    return 'Ce fichier est prévu pour $expected, mais la carte connectée est de type $actual. Rien n’a été écrit.';
  }

  @override
  String get fwTitle => 'Firmware MicroPython officiel';

  @override
  String get fwHint =>
      'Pour installer MicroPython sur une carte vierge ou revenir à un firmware propre. Le fichier vient directement du site officiel et n’est écrit sur la carte que lorsque vous cliquez sur « Flasher ».';

  @override
  String get fwBoardLabel => 'Carte';

  @override
  String get fwFind => 'Chercher la dernière version';

  @override
  String get fwSearching => 'Recherche de la dernière version…';

  @override
  String fwFound(String version, String board) {
    return 'MicroPython $version pour $board';
  }

  @override
  String fwDate(String date) {
    return 'Publiée le $date';
  }

  @override
  String fwSource(String host) {
    return 'Sera téléchargé depuis $host :';
  }

  @override
  String get fwDownload => 'Télécharger et utiliser';

  @override
  String fwDownloading(int percent) {
    return 'Téléchargement… $percent %';
  }

  @override
  String get fwDownloadingUnknown => 'Téléchargement…';

  @override
  String fwDownloaded(String name, String amount) {
    return '$name téléchargé ($amount) : il est choisi comme fichier à écrire, cliquez sur « Flasher ».';
  }

  @override
  String fwNoNetwork(String host, String cause) {
    return 'Impossible de joindre $host : vérifiez la connexion Internet. ($cause)';
  }

  @override
  String fwNotFound(String board, String host) {
    return 'Aucune version stable trouvée pour $board sur $host.';
  }

  @override
  String fwBadStatus(String host, String status) {
    return 'Le serveur $host a répondu $status.';
  }

  @override
  String fwTooLarge(String amount) {
    return 'Fichier trop volumineux ($amount) : téléchargement refusé.';
  }

  @override
  String fwUntrusted(String host) {
    return 'Adresse refusée : $host n’est pas une source officielle.';
  }

  @override
  String errPicoboot(String command, String status) {
    return 'La carte (mode BOOTSEL) a refusé la commande 0x$command (code $status).';
  }

  @override
  String errPicobootBadImage(String address) {
    return 'Ce fichier contient des données que la carte ne peut pas recevoir par USB (adresse 0x$address). Il n’est peut-être pas fait pour un RP2040.';
  }

  @override
  String errPicobootVerify(String address) {
    return 'La flash relue à l’adresse 0x$address ne correspond pas au fichier. Recommencez ; si cela se reproduit, changez de câble.';
  }

  @override
  String get flashBootselUsbFound => 'Carte en BOOTSEL détectée par USB.';

  @override
  String get flashPhasePermission =>
      'Autorisez NomadIDE à accéder à la carte dans la fenêtre qui s’affiche…';

  @override
  String flashPhaseErasing(int percent) {
    return 'Effacement de la flash… $percent %';
  }

  @override
  String flashPhaseVerifying(int percent) {
    return 'Vérification de la flash… $percent %';
  }

  @override
  String get flashUsbDenied =>
      'Accès USB refusé. Recommencez et acceptez la demande d’autorisation qui s’affiche.';

  @override
  String flashUsbInterrupted(String cause) {
    return '$cause L’écriture a été interrompue : la carte peut contenir un programme incomplet. Débranchez-la, maintenez BOOTSEL en la rebranchant, puis recommencez.';
  }

  @override
  String get qkBarLabel => 'Raccourcis de saisie';

  @override
  String get qkUndo => 'Annuler la dernière modification';

  @override
  String get qkRedo => 'Rétablir la modification annulée';

  @override
  String get qkSymColon => 'deux-points';

  @override
  String get qkSymBraceOpen => 'accolade ouvrante';

  @override
  String get qkSymBraceClose => 'accolade fermante';

  @override
  String get qkSymParenOpen => 'parenthèse ouvrante';

  @override
  String get qkSymParenClose => 'parenthèse fermante';

  @override
  String get qkSymBracketOpen => 'crochet ouvrant';

  @override
  String get qkSymBracketClose => 'crochet fermant';

  @override
  String get qkSymDoubleQuote => 'guillemet double';

  @override
  String get qkSymSingleQuote => 'apostrophe';

  @override
  String get qkSymUnderscore => 'tiret bas';

  @override
  String get qkSymEquals => 'égal';

  @override
  String get qkSymHash => 'dièse';

  @override
  String get qkSymComma => 'virgule';

  @override
  String get qkSymDot => 'point';

  @override
  String get qkSymSemicolon => 'point-virgule';

  @override
  String get qkSymLess => 'inférieur à';

  @override
  String get qkSymGreater => 'supérieur à';

  @override
  String get qkSymSlash => 'barre oblique';

  @override
  String get qkSymBackslash => 'barre oblique inverse';

  @override
  String stepA11y(int number, int total, String title) {
    return 'Étape $number sur $total : $title';
  }

  @override
  String get stepDone => 'terminée';

  @override
  String get stepTodo => 'à faire';

  @override
  String get stepShowDetails => 'Toucher pour modifier cette étape';

  @override
  String get stepHideDetails => 'Toucher pour replier cette étape';

  @override
  String get advancedTitle => 'Options avancées';

  @override
  String espAdvancedSummary(String offset, int baud) {
    return 'Adresse $offset · $baud bauds';
  }

  @override
  String get flashRunBlocked =>
      'Choisissez d’abord un fichier pour pouvoir flasher.';

  @override
  String get mpConsoleLabel => 'Code Python à exécuter sur la carte';

  @override
  String edEditorLabel(String name) {
    return 'Éditeur de code : $name';
  }

  @override
  String get navMicroPythonShort => 'Python';

  @override
  String espRoleBootloader(String chip, String offset) {
    return 'Bootloader pour $chip : adresse $offset.';
  }

  @override
  String espRolePartitions(String offset) {
    return 'Table de partitions : adresse $offset.';
  }

  @override
  String espRoleOtaData(String offset) {
    return 'Données de démarrage OTA : adresse $offset.';
  }

  @override
  String espRoleAppFromTable(String chip, String offset) {
    return 'Application pour $chip : adresse $offset, d’après la table de partitions.';
  }

  @override
  String get espRoleUnknown =>
      'Contenu non reconnu : indiquez son adresse d’écriture.';

  @override
  String get espAddFile => 'Ajouter un fichier';

  @override
  String espRemoveFile(String name) {
    return 'Retirer $name';
  }

  @override
  String espPartsSummary(int count, String amount) {
    return '$count fichiers · $amount';
  }

  @override
  String espPartOffsetLabel(String name) {
    return 'Adresse de $name';
  }

  @override
  String get espMultiHint =>
      'Projet Arduino ou ESP-IDF : ajoutez le bootloader, la table de partitions et l’application. Chaque adresse est déduite du fichier ; ils sont écrits en une seule fois.';

  @override
  String espOverlap(String first, String second) {
    return '$first et $second se recouvrent en mémoire flash : corrigez leurs adresses. Rien n’a été écrit.';
  }

  @override
  String espBadOffsetPart(String name, String value) {
    return 'Adresse invalide pour $name : « $value ». Exemple : 0x10000.';
  }

  @override
  String espPhaseWritingPart(String name, int index, int count, int percent) {
    return 'Écriture de $name ($index/$count)… $percent %';
  }

  @override
  String espBaudSummary(int baud) {
    return '$baud bauds';
  }

  @override
  String mpLibNoSpace(String name, String needed, String free) {
    return 'Pas assez de place sur la carte pour $name : il faut environ $needed Ko, il en reste $free Ko. Rien n’a été écrit.';
  }

  @override
  String mpLogLibraryInstalled(String name, int count, String dir) {
    return 'Bibliothèque $name installée : $count fichier(s) dans $dir.';
  }

  @override
  String get mpTabLibraries => 'Bibliothèques';

  @override
  String get libSearchLabel => 'Chercher une bibliothèque';

  @override
  String get libSearchHint => 'ex. ssd1306, dht, neopixel';

  @override
  String get libLoading => 'Chargement de la liste des bibliothèques…';

  @override
  String get libOffline =>
      'Hors ligne : liste enregistrée lors de la dernière connexion.';

  @override
  String get libRetry => 'Réessayer';

  @override
  String libNoResult(String query) {
    return 'Aucune bibliothèque ne correspond à « $query ». Essayez une adresse GitHub ci-dessous.';
  }

  @override
  String libVersionLicense(String version, String license) {
    return 'Version $version · licence $license';
  }

  @override
  String get libNoLicense => 'non précisée';

  @override
  String get libInstall => 'Installer';

  @override
  String libInstallTooltip(String name) {
    return 'Installer $name sur la carte';
  }

  @override
  String get libConnectFirst =>
      'Connectez une carte (raw REPL) pour installer une bibliothèque.';

  @override
  String libDownloading(String name) {
    return 'Téléchargement de $name…';
  }

  @override
  String libWriting(int done, int total) {
    return 'Copie sur la carte : fichier $done sur $total…';
  }

  @override
  String libInstalled(String name, int count, String module) {
    return '$name est installée ($count fichier(s) dans /lib). Essayez « import $module » dans la console.';
  }

  @override
  String get libGithubTitle => 'Depuis GitHub ou une adresse';

  @override
  String get libGithubLabel => 'Adresse de la bibliothèque';

  @override
  String get libGithubHelper =>
      'github:auteur/dépôt (avec un package.json), ou l’adresse https d’un fichier .py';

  @override
  String get libInstalledTitle => 'Installées sur la carte';

  @override
  String get libInstalledEmpty => 'Aucune bibliothèque dans /lib.';

  @override
  String get libRefreshInstalled =>
      'Actualiser la liste des bibliothèques installées';

  @override
  String libRemoveTooltip(String name) {
    return 'Supprimer $name de la carte';
  }

  @override
  String libRemoveConfirmTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String libRemoveConfirmBody(String name) {
    return 'Le fichier ou le dossier /lib/$name sera effacé de la carte.';
  }

  @override
  String libRemoved(String name) {
    return '$name a été supprimée de la carte.';
  }

  @override
  String get libSourceNote =>
      'Source : micropython-lib (micropython.org). Les fichiers sont téléchargés par l’appareil puis copiés sur la carte : elle n’a besoin ni de Wi-Fi ni de mip.';

  @override
  String libErrNetwork(String target) {
    return '$target : réseau injoignable. Vérifiez la connexion Internet de l’appareil.';
  }

  @override
  String libErrNotFound(String target) {
    return '$target : introuvable (ni dans l’index micropython-lib, ni à cette adresse).';
  }

  @override
  String libErrBadPackage(String target) {
    return '$target : la description du paquet est illisible.';
  }

  @override
  String libErrInsecure(String target) {
    return '$target : seules les adresses https sont acceptées.';
  }

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get themeSystem => 'Comme le système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get settingsEditor => 'Éditeur';

  @override
  String settingsFontSize(int size) {
    return 'Taille du texte du code : $size';
  }

  @override
  String get settingsWordWrap => 'Retour à la ligne automatique';

  @override
  String get settingsWordWrapHint =>
      'Les longues lignes passent à la ligne au lieu de défiler.';

  @override
  String get settingsMonitor => 'Moniteur série';

  @override
  String get settingsDefaultBaud => 'Débit par défaut';

  @override
  String get settingsDefaultLineEnding => 'Fin de ligne par défaut';

  @override
  String get settingsDefaultTimestamps => 'Horodatage du journal';

  @override
  String get settingsHelp => 'Aide';

  @override
  String get settingsDiagnostic => 'Exporter un journal de diagnostic';

  @override
  String get settingsDiagnosticHint =>
      'Versions, cartes détectées et dernières erreurs, à joindre à un signalement de bug. Ni vos projets ni le flux série n’y figurent.';

  @override
  String settingsDiagnosticDone(String path) {
    return 'Journal copié dans le presse-papiers et enregistré : $path';
  }

  @override
  String settingsDiagnosticFailed(String cause) {
    return 'Le journal n’a pas pu être enregistré : $cause';
  }

  @override
  String get settingsData => 'Données';

  @override
  String get settingsProjectsFolder => 'Dossier des projets';

  @override
  String get settingsCopyPath => 'Copier le chemin';

  @override
  String get settingsCopied => 'Copié dans le presse-papiers.';

  @override
  String get settingsClearCache => 'Vider le cache des bibliothèques';

  @override
  String settingsCacheSize(String size) {
    return '$size de bibliothèques téléchargées, gardées pour le travail hors ligne';
  }

  @override
  String get settingsCacheEmpty => 'Aucune bibliothèque en cache';

  @override
  String get settingsCacheCleared => 'Cache des bibliothèques vidé.';

  @override
  String get settingsAbout => 'À propos';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsSource => 'Code source';

  @override
  String get settingsLicenses => 'Licences des composants open source';

  @override
  String get settingsLicensesHint =>
      'Bibliothèques utilisées par NomadIDE et leurs licences';

  @override
  String get obSkip => 'Passer';

  @override
  String get obNext => 'Suivant';

  @override
  String get obBack => 'Précédent';

  @override
  String obProgress(int number, int total) {
    return 'Étape $number sur $total';
  }

  @override
  String get obWelcomeTitle => 'Bienvenue dans NomadIDE';

  @override
  String get obPlugTitle => 'Branchez votre carte';

  @override
  String get tourFinish => 'Terminer';

  @override
  String get tourWelcomeBody =>
      'Programmez vos cartes ESP32 et RP2040 (Pico, Badger 2040) en MicroPython, depuis votre téléphone ou votre ordinateur, sans rien installer d’autre. Cette visite montre où se trouve chaque outil ; elle dure une minute et vous pouvez la passer à tout moment.';

  @override
  String get tourPlugBody =>
      'Sur ordinateur, un câble USB suffit. Sur téléphone, passez par un adaptateur OTG : Android demande alors l’accès à la carte, acceptez et cochez « toujours ». Les cartes détectées apparaissent dans cette liste ; le bouton d’actualisation la relit. Un câble qui ne fait que charger ne transmet rien : essayez-en un autre si la carte n’apparaît pas.';

  @override
  String get tourMonitorBody =>
      'Lisez ici tout ce que la carte écrit sur sa liaison série, et envoyez-lui du texte. Idéal pour comprendre ce qu’elle fait.';

  @override
  String get tourPythonBody =>
      'La console MicroPython de la carte, ses fichiers et ses bibliothèques. C’est ici qu’on envoie un programme et qu’on l’exécute.';

  @override
  String get tourEditorBody =>
      'Écrivez et enregistrez vos programmes (MicroPython ou Arduino C/C++). Vos projets restent sur votre appareil.';

  @override
  String get tourFlashBody =>
      'Installez MicroPython sur la carte, ou un programme compilé. À faire une fois par carte, ou pour changer de langage.';

  @override
  String get tourSettingsBody =>
      'Langue, thème, compilation… et « Revoir la visite guidée » pour recommencer cette visite quand vous voulez.';

  @override
  String get tourFirstBody =>
      'Touchez « Connecter » pour parler à la carte, puis tapez print(\"Bonjour\") dans la console et touchez « Exécuter » : la carte répond dans le journal. Pas de réponse ? Elle n’a peut-être pas encore MicroPython : onglet Flasher, « Firmware MicroPython officiel ».';

  @override
  String get tourTapHint => 'Touchez la zone éclairée pour continuer.';

  @override
  String get tourTryHint => 'Essayez : cet élément est actif.';

  @override
  String get obFirstTitle => 'Votre premier programme';

  @override
  String get settingsTutorial => 'Revoir la visite guidée';

  @override
  String get settingsTutorialHint => 'Les parties de l’application, pas à pas';

  @override
  String get updTitle => 'Mises à jour';

  @override
  String get updChecking => 'Recherche d’une nouvelle version…';

  @override
  String updUpToDate(String version) {
    return 'Vous avez la dernière version ($version).';
  }

  @override
  String updAvailable(String version) {
    return 'NomadIDE $version est disponible : touchez pour l’ouvrir sur GitHub.';
  }

  @override
  String get updFailed =>
      'Vérification impossible pour l’instant (pas de réseau ?).';

  @override
  String get updUnknown => 'Pas encore vérifié.';

  @override
  String get updCheckNow => 'Vérifier maintenant';

  @override
  String get updAuto => 'Vérifier au démarrage';

  @override
  String get updAutoHint =>
      'Une seule requête, vers la liste publique des versions sur GitHub ; rien n’est envoyé sur vous ni sur votre appareil.';

  @override
  String updSnack(String version) {
    return 'NomadIDE $version est disponible.';
  }

  @override
  String get updSnackAction => 'Voir';

  @override
  String get linkOpen => 'Ouvrir dans le navigateur';

  @override
  String get linkOpenFailed =>
      'Impossible d’ouvrir le lien : l’adresse a été copiée dans le presse-papiers.';

  @override
  String get settingsCompile => 'Compilation cloud';

  @override
  String get settingsCompileHint =>
      'Un service compile votre code C/C++ pour les cartes. Rien n’est envoyé tant que vous ne lancez pas une compilation.';

  @override
  String get settingsCompileUrl => 'Adresse du service';

  @override
  String get settingsCompileUrlInvalid =>
      'Adresse invalide : utilisez https://… (http:// n’est accepté que sur votre réseau local).';

  @override
  String get settingsCompileToken => 'Jeton d’accès';

  @override
  String get settingsCompileTokenShow => 'Afficher le jeton';

  @override
  String get settingsCompileTokenHide => 'Masquer le jeton';

  @override
  String get settingsCompileTest => 'Tester la connexion';

  @override
  String get settingsCompileTesting => 'Test en cours…';

  @override
  String settingsCompileTestOk(String version) {
    return 'Connexion réussie : service $version, jeton accepté.';
  }

  @override
  String get edLibrariesTooltip => 'Bibliothèques Arduino';

  @override
  String get ccTooltip => 'Compiler dans le cloud';

  @override
  String get ccTitle => 'Compiler le projet';

  @override
  String ccProject(String name) {
    return 'Projet : $name';
  }

  @override
  String get ccBoard => 'Carte';

  @override
  String get ccCompile => 'Compiler';

  @override
  String get ccCancel => 'Annuler la compilation';

  @override
  String get ccNeedSetupTitle => 'Service non configuré';

  @override
  String get ccNeedSetupBody =>
      'Indiquez l’adresse du service de compilation et votre jeton dans les réglages.';

  @override
  String get ccOpenSettings => 'Ouvrir les réglages';

  @override
  String get ccModeLocal => 'Sur cet ordinateur';

  @override
  String get ccModeCloud => 'Serveur';

  @override
  String get ccLocalHost => 'Cet ordinateur';

  @override
  String get ccLocalNeedTitle => 'Outils de compilation à installer';

  @override
  String ccLocalNeedBody(String size) {
    return 'Pour compiler sur cet ordinateur, l’app télécharge arduino-cli et les cœurs ESP32 et RP2040 (environ $size), puis les garde dans son dossier. Ensuite, la compilation fonctionne sans réseau et sans envoyer votre code nulle part.';
  }

  @override
  String get ccLocalInstall => 'Installer';

  @override
  String get ccLocalStepCli => 'Téléchargement d’arduino-cli…';

  @override
  String get ccLocalStepIndex => 'Mise à jour de l’index des cartes…';

  @override
  String ccLocalStepCore(String core, int done, int total) {
    return 'Installation du cœur $core ($done sur $total)…';
  }

  @override
  String ccLocalFailed(String detail) {
    return 'L’installation a échoué : $detail';
  }

  @override
  String get ccLocalUnsupported =>
      'Cet ordinateur n’est pas pris en charge pour la compilation locale : utilisez le serveur.';

  @override
  String get settingsLocalToolchain => 'Outils de compilation locale';

  @override
  String get settingsLocalToolchainReady =>
      'Installés : arduino-cli et les cœurs ESP32 et RP2040.';

  @override
  String get settingsLocalToolchainMissing =>
      'Non installés. Ils s’installent depuis la feuille de compilation, avec « Sur cet ordinateur ».';

  @override
  String get settingsLocalToolchainRemove => 'Désinstaller';

  @override
  String get settingsLocalToolchainRemoveTitle =>
      'Désinstaller les outils de compilation locale ?';

  @override
  String settingsLocalToolchainRemoveBody(String size) {
    return 'Libère environ $size sur le disque. Vos projets ne sont pas touchés, et les outils pourront être réinstallés depuis la feuille de compilation.';
  }

  @override
  String get ccPhasePackaging => 'Préparation du projet…';

  @override
  String get ccPhaseUploading => 'Envoi vers le service…';

  @override
  String ccPhaseQueued(int position) {
    return 'En file d’attente : position $position';
  }

  @override
  String get ccPhaseRunning => 'Compilation en cours…';

  @override
  String ccSucceeded(int seconds) {
    return 'Compilation réussie en $seconds s';
  }

  @override
  String get ccFailed => 'La compilation a échoué';

  @override
  String get ccCancelled => 'Compilation annulée';

  @override
  String ccErrorCount(int count) {
    return 'Erreurs : $count';
  }

  @override
  String ccWarningCount(int count) {
    return 'Avertissements : $count';
  }

  @override
  String get ccDiagnostics => 'Erreurs et avertissements';

  @override
  String ccOpenFile(String file, int line) {
    return 'Ouvrir $file, ligne $line';
  }

  @override
  String get ccLog => 'Journal du compilateur';

  @override
  String get ccFlash => 'Envoyer vers le Flasher';

  @override
  String get ccFlashWorking => 'Téléchargement du binaire…';

  @override
  String get ccConsentTitle => 'Envoyer ce code au serveur ?';

  @override
  String ccConsentBody(String project, int files, String size, String host) {
    return 'Le projet « $project » ($files fichiers, $size) sera envoyé à $host pour être compilé. Le serveur ne garde pas votre code après la compilation ; les binaires restent disponibles 30 minutes.';
  }

  @override
  String get ccConsentSend => 'Envoyer et compiler';

  @override
  String get ccProbNotConfigured =>
      'Aucun service de compilation n’est configuré.';

  @override
  String get ccProbBadUrl =>
      'L’adresse du service est invalide : utilisez https://… (http:// n’est accepté que sur votre réseau local).';

  @override
  String get ccProbUnreachable =>
      'Le service de compilation est injoignable. Vérifiez votre connexion et l’adresse dans les réglages.';

  @override
  String get ccProbTimeout => 'Le service n’a pas répondu à temps.';

  @override
  String get ccProbUnauthorized =>
      'Jeton refusé : vérifiez-le dans les réglages.';

  @override
  String ccProbRejected(String detail) {
    return 'Le service a refusé le projet : $detail';
  }

  @override
  String ccProbTooLarge(String limit) {
    return 'Projet trop volumineux pour le service (limite : $limit).';
  }

  @override
  String get ccProbQueueFull =>
      'Le service est très sollicité : réessayez dans un instant.';

  @override
  String get ccProbExpired =>
      'Ce résultat n’est plus disponible (les binaires ne sont gardés que 30 minutes). Relancez la compilation.';

  @override
  String get ccProbBadResponse => 'Réponse inattendue du service.';

  @override
  String get ccProbUnsupported =>
      'Ce service de compilation ne connaît pas cette fonction : il est probablement plus ancien que l’app. Mettez-le à jour (voir le README du service).';

  @override
  String get ccProbNoSketch =>
      'Ce projet n’a pas de fichier .ino à la racine : le service en a besoin pour compiler.';

  @override
  String ccProbSeveralSketches(String files) {
    return 'Plusieurs fichiers .ino à la racine ($files) : gardez-en un seul.';
  }

  @override
  String get ccProbSaveFailed =>
      'Impossible d’enregistrer vos modifications avant la compilation.';

  @override
  String ccProbReadFailed(String name) {
    return 'Impossible de lire le projet ($name).';
  }

  @override
  String get ccProbDownloadFailed => 'Téléchargement du binaire impossible.';

  @override
  String get ccProbChecksum =>
      'Le binaire téléchargé est corrompu (empreinte différente) : relancez la compilation.';

  @override
  String get prKindLabel => 'Type de projet';

  @override
  String get prKindMicroPython => 'MicroPython';

  @override
  String get prKindMicroPythonHint =>
      'Du code Python exécuté directement sur la carte.';

  @override
  String get prKindArduino => 'Arduino C/C++';

  @override
  String get prKindArduinoHint =>
      'Un croquis .ino compilé par le service de compilation cloud, avec un exemple Blink pour démarrer.';

  @override
  String get prSketchBlinkComment =>
      'Blink : fait clignoter la LED de la carte.';

  @override
  String get ccProbLibrariesUnavailable =>
      'Le catalogue de bibliothèques du service n’est pas encore chargé : réessayez dans un instant.';

  @override
  String get alButton => 'Bibliothèques';

  @override
  String alButtonCount(int count) {
    return 'Bibliothèques ($count)';
  }

  @override
  String get alTitle => 'Bibliothèques Arduino';

  @override
  String get alProjectSection => 'Dans ce projet';

  @override
  String get alNoneYet =>
      'Aucune bibliothèque ajoutée. Cherchez-en une ci-dessous, ou analysez les #include du projet.';

  @override
  String alDependencies(String names) {
    return 'Dépendances : $names';
  }

  @override
  String alRemove(String name) {
    return 'Retirer $name';
  }

  @override
  String alVersion(String version) {
    return 'Version $version';
  }

  @override
  String get alChangeVersion => 'Changer de version';

  @override
  String get alSearchLabel => 'Chercher une bibliothèque';

  @override
  String get alSearchHint => 'Nom, capteur, écran…';

  @override
  String get alSearching => 'Recherche…';

  @override
  String alResultsCount(int shown, int total) {
    return '$shown sur $total résultats';
  }

  @override
  String get alNoResults => 'Aucune bibliothèque ne correspond.';

  @override
  String get alAdd => 'Ajouter';

  @override
  String alAddLibrary(String name) {
    return 'Ajouter $name';
  }

  @override
  String get alAdded => 'Ajoutée';

  @override
  String get alLicenseUnknown => 'Licence non précisée';

  @override
  String alLicense(String license) {
    return 'Licence : $license';
  }

  @override
  String alAuthor(String author) {
    return 'Par $author';
  }

  @override
  String get alVersionPick => 'Version';

  @override
  String alVersionLatest(String version) {
    return '$version (dernière)';
  }

  @override
  String get alLoadingVersions => 'Chargement des versions…';

  @override
  String get alExamplesButton => 'Voir les exemples';

  @override
  String alExamplesTitle(String name) {
    return 'Exemples de $name';
  }

  @override
  String get alExamplesLoading => 'Chargement des exemples…';

  @override
  String get alExamplesNone => 'Cette bibliothèque ne fournit pas d’exemple.';

  @override
  String alExamplesHint(String version) {
    return 'Choisir un exemple crée un nouveau projet : ses fichiers, la carte de l’écran précédent et cette bibliothèque (version $version).';
  }

  @override
  String alExampleCreate(String name) {
    return 'Créer un projet à partir de l’exemple $name';
  }

  @override
  String alExampleCreated(String project) {
    return 'Projet « $project » créé à partir de l’exemple.';
  }

  @override
  String get alScan => 'Analyser les #include du projet';

  @override
  String get alScanning => 'Analyse du projet…';

  @override
  String get alSuggestionsTitle => 'Bibliothèques à ajouter';

  @override
  String alSuggestionBody(String header) {
    return 'Le projet inclut $header, qu’aucune bibliothèque ajoutée ne fournit.';
  }

  @override
  String alSuggestionNone(String header) {
    return 'Aucune bibliothèque trouvée pour $header.';
  }

  @override
  String get alConfirmed => 'Contient bien cet en-tête';

  @override
  String get alGuess => 'Suggestion d’après le nom';

  @override
  String get alAllProvided =>
      'Tous les #include du projet sont fournis, par la carte ou par une bibliothèque.';

  @override
  String get alMissingTitle => 'Bibliothèque manquante ?';

  @override
  String alMissingBody(String header) {
    return '$header est introuvable.';
  }

  @override
  String get alAddAndCompile => 'Ajouter et compiler';

  @override
  String get settingsAgent => 'Agent IA';

  @override
  String get aiHint =>
      'Un assistant qui vous aide à écrire, compiler et corriger votre code, avec votre propre compte chez un fournisseur d’IA. Rien n’est envoyé tant que vous ne l’activez pas.';

  @override
  String get aiEnable => 'Activer l’agent IA';

  @override
  String get aiEnableHint =>
      'Les requêtes sont facturées par le fournisseur, sur votre compte.';

  @override
  String get aiConsentTitle => 'Activer l’agent IA ?';

  @override
  String aiConsentBody(String host) {
    return 'Quand vous écrirez à l’agent, NomadIDE enverra à $host vos messages, les extraits de fichiers du projet utiles à la réponse, les erreurs de compilation et, si vous l’autorisez, la sortie du moniteur série. Rien ne part avant votre premier message. Le fournisseur facture les requêtes sur votre compte.';
  }

  @override
  String aiConsentLocal(String host) {
    return 'Le modèle tourne sur cet ordinateur ($host) : vos messages et votre code ne quittent pas votre machine.';
  }

  @override
  String get aiConsentConfirm => 'Activer';

  @override
  String get aiProvider => 'Fournisseur';

  @override
  String get aiProviderAnthropic => 'Anthropic (Claude)';

  @override
  String get aiProviderOpenai =>
      'Compatible OpenAI (OpenAI, Mistral, OpenRouter…)';

  @override
  String get aiProviderOllama => 'Ollama (modèle local)';

  @override
  String get aiBaseUrl => 'Adresse de l’API';

  @override
  String get aiKey => 'Clé d’API';

  @override
  String get aiKeyShow => 'Afficher la clé';

  @override
  String get aiKeyHide => 'Masquer la clé';

  @override
  String get aiKeyStored => 'Clé enregistrée dans le coffre du système.';

  @override
  String get aiKeyNotStored =>
      'Le coffre du système a refusé la clé : elle ne vaut que pour cette session.';

  @override
  String get aiModel => 'Modèle';

  @override
  String get aiModelHint => 'Testez la clé pour obtenir la liste des modèles.';

  @override
  String get aiEffort => 'Effort de raisonnement';

  @override
  String get aiEffortHint =>
      'Plus d’effort : de meilleures réponses aux problèmes difficiles, mais plus de jetons consommés.';

  @override
  String get aiEffortLow => 'Faible';

  @override
  String get aiEffortMedium => 'Moyen';

  @override
  String get aiEffortHigh => 'Élevé';

  @override
  String get aiEffortXhigh => 'Très élevé';

  @override
  String get aiEffortMax => 'Maximal';

  @override
  String get aiTest => 'Tester la clé';

  @override
  String get aiTesting => 'Test en cours…';

  @override
  String aiTestOk(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modèles disponibles',
      one: '1 modèle disponible',
    );
    return 'Clé acceptée : $_temp0.';
  }

  @override
  String get aiErrUnauthorized => 'Clé refusée par le fournisseur.';

  @override
  String get aiErrNotFound =>
      'Adresse ou modèle introuvable chez le fournisseur.';

  @override
  String get aiErrRateLimited =>
      'Trop de requêtes, ou crédit épuisé chez le fournisseur.';

  @override
  String aiErrBilling(String message) {
    return 'Votre compte n’a pas accès à ce modèle (abonnement ou crédit requis chez le fournisseur). Choisissez un autre modèle dans les réglages. Détail : $message';
  }

  @override
  String get aiErrUnavailable =>
      'Le fournisseur est surchargé ou indisponible. Réessayez dans un moment.';

  @override
  String aiErrBadRequest(String message) {
    return 'Requête refusée par le fournisseur : $message';
  }

  @override
  String get aiErrNetwork =>
      'Fournisseur injoignable. Vérifiez la connexion, ou qu’Ollama est lancé.';

  @override
  String aiErrProtocol(String detail) {
    return 'Réponse inattendue du fournisseur : $detail';
  }

  @override
  String get agentTitle => 'Agent IA';

  @override
  String get agentClose => 'Fermer l’agent';

  @override
  String get agentNew => 'Nouvelle conversation';

  @override
  String get agentInputHint => 'Posez une question sur votre code…';

  @override
  String get agentSend => 'Envoyer';

  @override
  String get agentStop => 'Arrêter la réponse';

  @override
  String get agentEmpty =>
      'Posez une question sur le fichier ouvert, une erreur de compilation ou votre montage. L’agent reçoit le fichier ouvert, la carte du projet et les erreurs de la dernière compilation.';

  @override
  String get agentSuggestExplain => 'Explique ce code';

  @override
  String get agentSuggestFix => 'Pourquoi ça ne compile pas ?';

  @override
  String get agentExplainErrorPrompt =>
      'Explique l’erreur de compilation et comment la corriger.';

  @override
  String get agentWithContext => 'Joindre le fichier, la carte et les erreurs';

  @override
  String agentAttached(String summary) {
    return 'Joint : $summary';
  }

  @override
  String agentErrorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erreurs',
      one: '1 erreur',
    );
    return '$_temp0';
  }

  @override
  String get agentDisabledTitle => 'L’agent IA n’est pas activé';

  @override
  String get agentDisabledBody =>
      'Activez-le dans les réglages et choisissez votre fournisseur. Votre clé reste sur cet appareil.';

  @override
  String get agentNotReadyTitle => 'L’agent IA n’est pas prêt';

  @override
  String get agentNotReadyBody =>
      'Renseignez la clé et le modèle dans les réglages.';

  @override
  String get agentOpenSettings => 'Ouvrir les réglages';

  @override
  String get agentThinking => 'L’agent réfléchit…';

  @override
  String get agentStopped => 'Réponse interrompue.';

  @override
  String get agentRefused =>
      'Le fournisseur a refusé de répondre à cette demande.';

  @override
  String get agentTruncated =>
      'Réponse coupée : elle dépassait la longueur maximale.';

  @override
  String agentTokens(int input, int output) {
    return '$input jetons envoyés · $output reçus';
  }

  @override
  String get agentCopy => 'Copier';

  @override
  String get agentCopied => 'Copié.';

  @override
  String get ccAskAgent => 'Expliquer avec l’agent';
}
