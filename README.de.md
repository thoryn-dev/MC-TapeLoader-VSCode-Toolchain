[![GitHub License](https://img.shields.io/badge/License-MIT_License-blue.svg)](LICENSE)

🇬🇧[English Version of Readme](README.md)

# Retro-Mikrocomputer VS Code Toolchain

Eine moderne, **portable („Zero-Install“) Entwicklungsumgebung** für klassische 8-Bit-Mikrocomputer in **Visual Studio Code**. 

Dieses Template bringt den Assembler und das Audio-Transfer-Tool direkt im Projektordner mit. Du kannst deinen Code (8085, Z80, 6502 u. v. m.) komfortabel mit Syntax-Highlighting in VS Code schreiben, per Klick in eine Intel-HEX-Datei übersetzen und mithilfe von [MC-TapeLoader](https://github.com/thoryn-dev/MC-TapeLoader) direkt über die Soundkarte in dein Ziel-Board laden.

Zum **schnellen Starten** kannst du die simple [**Einrichtung in 2 Schritten**](#einrichtung-in-2-schritten) nutzen. Damit solltest du sofort loslegen können. Ich habe die ausführliche Projektkonfiguration trotzdem weiter unten beschrieben, falls du dein Setup anpassen möchtest.

## ✨ Features

* **Komfortabler Editor:** Syntax-Highlighting und Autovervollständigung für Intel 8080/8085 Assembler in VS Code.
* **Zero-Install & Plattformunabhängig:** Alle benötigten Werkzeuge (`asl`, `p2hex`, `TapeLoader`) liegen vorkompiliert im `tools/`-Ordner – keine systemweite Installation und kein Anpassen der `PATH`-Variablen nötig (läuft unter **Linux x86_64** und **Windows**).
* **Direkter Audio-Transfer:** Integrierte Anbindung an `MC-TapeLoader` zur Übertragung ohne Kassettenrekorder.
* **Ein-Klick-Workflow (PlatformIO-Stil):** Direkte Buttons in der VS-Code-Statusleiste für **Build** (`✓ Build`) und **Upload** (`➔ Upload`).
* **Multi-Board-Unterstützung:** Unterstützt von Haus aus alle Plattformen von `MC-TapeLoader` (auswählbar über `settings.json`):
  * **Profi-5E / 50E** (Intel 8085)
  * **MPF-1** (Zilog Z80)
  * **KIM-1** (MOS 6502)
  * **LC-80** (Z80 / U880)

---

## 📂 Projektstruktur

```text
.
├── .vscode/
│   ├── extensions.json                    # Empfohlene VS-Code-Erweiterungen
│   ├── settings.json                      # Konfiguration der Statusleisten-Buttons
│   └── tasks.json                         # Build- und Upload-Automatisierung (Linux & Windows)
├── build/                                 # Build-Dateien (.lst .p .hex .wav)
│   └── ...
├── include/                               # Ordner für Assembler Inkludierungen 
│   └── ...
├── tools/
│   ├── licenses
│   │   ├── GPL-2.0.txt                    # Lizenztext für Macroassembler AS
│   │   └── GPL-3.0.txt                    # Lizenztext für MC-TapeLoader
│   ├── sources
│   │   └── asl-1.42 Beta [Bld 319].tar.gz # Verwendeter Quellcode für Macroassembler AS
│   ├── asl / asl.exe                      # Macroassembler AS (Linux & Windows)
│   ├── p2hex / p2hex.exe                  # Konverter zu Intel-HEX (Linux & Windows)
│   ├── TapeLoader / TapeLoader.exe        # Audio-Transfer-Tool (Linux & Windows)
│   └── *.msg                              # Meldungsdateien für asl & p2hex
├── .gitignore                             # Ignoriert temporäre Build-Dateien (.p, .lst, .hex, .wav)
├── LICENSE                                # Lizenztext dieses Repositorys
├── profi_5e.asm                           # Beispielprogramm Profi-5E
├── README.de.md                           # Deutsche Anleitung
├── README.md                              # Englische Anleitung
└── THIRD-PARTY-NOTICES.md                 # Copyright Hinweis zu Drittanbieter-Software
```

---

## 🛠️ Einrichtung

### Einrichtung in 2 Schritten

1. **Repository herunterladen / klonen** und den Ordner in Visual Studio Code öffnen (*Datei -> Ordner öffnen*).
2. **Empfohlene Erweiterungen installieren:** VS Code blendet unten rechts automatisch die Frage ein, ob die empfohlenen Erweiterungen installiert werden sollen (klicke auf *Alle installieren*):
   * **Task Buttons** (`spencerwmiles.vscode-task-buttons`) – für die Build- und Upload-Buttons in der Statusleiste
   * **i8080 Macro-Assembler** (`mborik.i8080-macroasm`) – Syntax-Highlighting für 8080/8085

*(Hinweis für Linux-Nutzer: `asl` und `p2hex` sind bereits für Linux vorkompiliert im Ordner `tools` abgelegt. Sie wurden auf Linux Mint 22.3 - Cinnamon 64-bit (Kernel 7.0.0-44-generic) kompiliert und dynamisch gegen die C-Standardbibliothek (glibc) gelinkt. Sollte es Probleme mit dem Assembler geben, ist es ratsam, den `asl` neu für das entsprechende System zu kompilieren und im `tools`-Ordner abzulegen. Er kann auch systemweit installiert werden, dafür muss aber die `.vscode/tasks.json` angepasst werden. Siehe dazu [Ausführliche Einrichtung](#ausführliche-einrichtung) und [Macroassembler AS kompilieren](#macroassembler-as-kompilieren).)*

### Ausführliche Einrichtung

1. **Macroassembler AS (asl)** herunterladen:
   1. Aktuelle [Windows-Version](http://john.ccac.rwth-aachen.de:8000/as/download.html#WIN32) herunterladen, entpacken und im Ordner `tools` ablegen.
   2. Aktuellen [Source Code](http://john.ccac.rwth-aachen.de:8000/as/download.html#CSRC) herunterladen, kompilieren und im Ordner `tools` ablegen. ([siehe Macroassembler AS kompilieren](#macroassembler-as-kompilieren))
2. Aktuelle [MC-TapeLoader-Version](https://github.com/thoryn-dev/MC-TapeLoader/releases) herunterladen
3. `TapeLoader` (Linux) und/oder `TapeLoader.exe` (Windows) im Verzeichnis `tools` ablegen
4. Unter Linux ggf. mit `chmod +x tools/TapeLoader` ausführbar machen
5. Erweiterung **Intel 8080 Macro-Assembler** von mborik aus den VS-Code-Extensions installieren
6. Erweiterung **Task Buttons** von spencerwmiles aus den VS-Code-Extensions installieren
7. Die Build-Automatisierung mit `tasks.json` konfigurieren
8. Die Tasten `✓ Build`, `↓ WAV` und `➔ Upload` mit `settings.json` konfigurieren

Natürlich kannst du auch einen von dir bevorzugten Assembler und eine andere Extension für das Syntax-Highlighting nutzen oder die Build- und Tastenkonfiguration in den Dateien `settings.json` und `tasks.json` an deine Wünsche anpassen. Die mitgelieferten Dateien dienen lediglich als Vorlage.

#### Macroassembler AS kompilieren

Hier habe ich beschrieben, wie der `Macroassembler AS` für Linux kompiliert wird. Der fertige Assembler kann entweder direkt im Ordner `tools` abgelegt oder systemweit bekannt gemacht werden. Abhängig davon, welche Variante genutzt wird, muss die Zeile `"command": "asl"` in der Datei `tasks.json` angepasst werden.

```text
# 1. Compiler-Werkzeuge installieren (falls noch nicht vorhanden)
sudo apt update && sudo apt install -y build-essential wget

# 2. In ein temporäres Verzeichnis wechseln und Quellcode laden
mkdir tmp
cd tmp
wget http://john.ccac.rwth-aachen.de:8000/ftp/as/source/c_version/asl-current.tar.gz

# 3. Archiv entpacken und in den Ordner wechseln
tar -xzf asl-current.tar.gz
cd asl-current

# 4. Standard-Makefile aktivieren und kompilieren
cp Makefile.def-samples/Makefile.def-x86_64-unknown-linux Makefile.def
make -j\$(nproc)

# 5. (Optional systemweit) Nur die ausführbaren Programme (asl, p2hex, etc.) systemweit installieren
sudo cp asl p2hex p2bin plist alink /usr/local/bin/

# 5. (Optional nur Projekt) Nur die ausführbaren Programme (asl, p2hex, etc.) im Projekt ablegen
cp asl p2hex /dein/projektordner/tools/
```

Danach kann mit `asl -version` und `p2hex -version` geprüft werden, ob alles funktioniert hat.

### Mitgelieferte Versionen in diesem Template-Projekt

* **MC-TapeLoader:** v1.3.0-beta
* **Macroassembler AS:** Makroassembler 1.42 Beta [Bld 319]
* **P2HEX:** P2HEX V1.42 Beta [Bld 319]

### Getestete Betriebssysteme

* Linux Mint 22.3 - Cinnamon 64-bit (Kernel 7.0.0-44-generic)
* Windows 11 Pro 64-bit 26H2
* Windows 10 Pro 64-bit 22H2

---

## 🚀 Verwendung

1. **Hardware verbinden:** Verbinde den Audio-Ausgang (Line-Out / Kopfhörerbuchse) deines PCs mit dem Kassetten-Eingang deines Mikrocomputer-Boards.
2. Öffne deine `.asm`-Datei im Editor (z. B. `main.asm`).
3. **CPU im Code festlegen:** Schreibe in die erste Zeile deiner `.asm`-Datei die gewünschte CPU, z. B.:
   * `cpu 8085` (für Profi-5E)
   * `cpu z80` (für MPF-1 oder LC-80)
   * `cpu 6502` (für KIM-1)
4. **Ziel-Board konfigurieren:** Setze dein Ziel-Board und die zu übertragende Programmnummer in der `settings.json` (siehe [Ziel-Board konfigurieren](#ziel-board-konfigurieren)).
5. **Nur kompilieren (`✓ Build`):** Übersetzt die aktuell geöffnete `.asm`-Datei und erzeugt eine `.hex`- sowie eine `.lst`-Datei im `build`-Ordner.
6. **Nur .wav erzeugen (`↓ WAV`):** Übersetzt die aktuell geöffnete `.asm`-Datei und erzeugt sowohl eine `.hex`- als auch eine `.wav`-Datei im `build`-Ordner (falls nur die `.wav`-Datei gebraucht wird, ohne Audioausgabe).
7. **Board empfangsbereit machen:** Starte am Mikrocomputer die Tape-Load-Routine im Monitor.
8. **Auf den Mikrocomputer laden:** Klicke in VS Code unten auf `➔ Upload`. Der Code wird kompiliert und sofort als Audiosignal übertragen.

> ⚠️ **Warnung:** `MC-TapeLoader` gibt das Audiosignal mit voller Lautstärke (Full Scale) aus. Ziehe unbedingt Kopfhörer ab und regle die Systemlautstärke passend für dein Board ein!

## ⚙️ Ziel-Board konfigurieren

Deine `.asm`-Dateien benötigen keinerlei spezielle Header oder Kommentare und können unverändert ins Projekt kopiert werden. Lediglich die passende CPU-Direktive für den Assembler muss angeben werden, z. B. `cpu 8085`, `cpu z80` oder `cpu 6502`. Das verwendete Zielsystem wird zentral in der Datei `.vscode/settings.json` festgelegt:

```json
{
    "retro.targetBoard": "0",
    "retro.programNumber": "1"
}
```

* **`"retro.targetBoard"`** legt die Zielplattform für `MC-TapeLoader` fest:
  * `"0"` = Kammerer Profi-5E / 50E *(Standard)*
  * `"1"` = Multitech MPF-1
  * `"2"` = MOS KIM-1
  * `"3"` = Mikroelektronik LC-80
* **`"retro.programNumber"`** legt die Programmnummer fest, die mit übertragen wird *(relevant für Plattformen wie MPF-1 oder KIM-1; Standard ist `"1"`)*.

---

## ⚖️ Lizenzen & Credits

Dieses Projekt ist unter der MIT-Lizenz lizenziert. Siehe die [LICENSE](LICENSE) Datei für Details.

### Software von Drittanbietern

Diese Toolchain bündelt Softwarekomponenten von Drittanbietern, die jeweils eigenen Lizenzen unterliegen:

- **Macro Assembler AS (ASL):** GNU General Public License v2.0 (GPL-2.0)
- **MC-TapeLoader:** GNU General Public License v3.0 (GPL-3.0)

Die jeweiligen Lizenztexte und der zugehörige Quellcode befinden sich im Verzeichnis `tools/`.

Komponenten von Drittanbietern unterliegen weiterhin ihren ursprünglichen Lizenzen. Die MIT-Lizenz dieses Projekts gilt nicht für diese Komponenten.

Weitere Einzelheiten finden du unter [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

### 🤝 Danksagung

Ein besonderen Dank geht an,
* meinen Kollegen **Dennis Clemen** für das Testen der Toolchain unter Windows
* [**Alfred Arnold**](http://john.ccac.rwth-aachen.de:8000/alf/) für die unermütliche Arbeit an Macroassembler AS
* [**Volker Pohlers**](https://hc-ddr.hucki.net/wiki/doku.php/start) für die Bewahrung des Wissens über historische Computertechnik der DDR
* [**Jens Müller**](http://www.jens-mueller.org/jkcemu/) für die Bereitstellung des grandiosen Emulators [`JKCEMU`]