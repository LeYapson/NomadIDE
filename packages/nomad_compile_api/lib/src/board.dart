/// Famille de carte, qui décide de l'artefact à flasher.
enum CompileFamily {
  esp,
  rp2040,

  /// nRF52840 avec le bootloader UF2 d'Adafruit (nice!nano).
  nrf52;

  /// Le fichier à flasher est un UF2 (copié sur le disque du bootloader), pas une image ESP.
  bool get usesUf2 => this != esp;
}

/// Vitesse « magique » des programmes nRF52 compilés par NomadIDE : ouvrir leur port série à cette vitesse
/// les fait redémarrer dans le bootloader UF2 (celui qui présente un disque). Le touch 1200 bauds habituel,
/// lui, mène le bootloader d'Adafruit en DFU série, sans disque. Le service l'installe dans chaque croquis ;
/// l'app l'utilise avant de flasher.
const int nrf52Uf2TouchBaud = 1234;

/// Cartes que le service sait compiler. [id] est la valeur échangée sur le réseau.
enum CompileBoard {
  esp32('esp32', 'ESP32', 'esp32:esp32:esp32', CompileFamily.esp),
  esp32s2('esp32s2', 'ESP32-S2', 'esp32:esp32:esp32s2', CompileFamily.esp),
  esp32s3('esp32s3', 'ESP32-S3', 'esp32:esp32:esp32s3', CompileFamily.esp),
  rp2040('rp2040', 'RP2040 (Pico, Badger 2040)', 'rp2040:rp2040:rpipico', CompileFamily.rp2040),

  /// Même puce et même cœur (`arduino-pico`) que la Pico, mais la puce Wi-Fi CYW43 est activée : sans elle, `WiFi.h`
  /// ne trouve pas de radio et la LED de la carte (reliée à cette puce) ne s'allume pas.
  picow('picow', 'Raspberry Pi Pico W', 'rp2040:rp2040:rpipicow', CompileFamily.rp2040),

  /// nice!nano v2.0. Le cœur d'Adafruit n'a pas de carte nice!nano : on compile pour le kit Nordic nRF52840 DK
  /// (même puce, même SoftDevice S140 6.1.1 que le bootloader de la carte, broches numérotées P0.n = n,
  /// P1.n = 32 + n). Le service corrige ce qui diffère (LED sur P0.15) et convertit le `.hex` en `.uf2`.
  nicenano('nicenano', 'nice!nano v2.0 (nRF52840)', 'adafruit:nrf52:pca10056', CompileFamily.nrf52);

  const CompileBoard(this.id, this.label, this.fqbn, this.family);

  final String id;
  final String label;

  /// Nom complet de carte d'`arduino-cli` : `fabricant:architecture:carte`.
  final String fqbn;
  final CompileFamily family;

  /// Architecture déclarée par les bibliothèques de l'index (`architectures=` de `library.properties`).
  String get architecture => switch (family) {
        CompileFamily.esp => 'esp32',
        CompileFamily.rp2040 => 'rp2040',
        CompileFamily.nrf52 => 'nrf52',
      };

  static CompileBoard? fromId(String? id) {
    for (final board in values) {
      if (board.id == id) return board;
    }
    return null;
  }
}
