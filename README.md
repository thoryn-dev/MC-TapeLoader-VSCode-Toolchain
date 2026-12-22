[![GitHub License](https://img.shields.io/badge/License-MIT_License-blue.svg)](LICENSE)

🇩🇪[German Version of Readme](README.de.md)

# Retro Microcomputer VS Code Toolchain

A modern, **portable ("zero-install") development environment** for classic 8-bit microcomputers in **Visual Studio Code**. 

This template bundles the assembler and audio transfer tool directly inside the project folder. You can write your code (8085, Z80, 6502, and more) comfortably with syntax highlighting in VS Code, assemble it into an Intel HEX file with a click, and load it directly into your target board via the sound card using [MC-TapeLoader](https://github.com/thoryn-dev/MC-TapeLoader).

For a **quick start**, you can use the simple [**2-Step Setup**](#2-step-setup). That should get you up and running immediately. I have still documented the detailed project configuration further down in case you want to customize your setup.

## ✨ Features

* **Comfortable Editor:** Syntax highlighting and autocomplete for Intel 8080/8085 assembly in VS Code.
* **Zero-Install & Cross-Platform:** All required tools (`asl`, `p2hex`, `TapeLoader`) come precompiled in the `tools/` folder—no system-wide installation and no `PATH` adjustments required (runs on **Linux x86_64** and **Windows**).
* **Direct Audio Transfer:** Integrated connection to `MC-TapeLoader` for transfers without a cassette recorder.
* **One-Click Workflow (PlatformIO Style):** Direct buttons in the VS Code status bar for **Build** (`✓ Build`) and **Upload** (`➔ Upload`).
* **Multi-Board Support:** Supports all `MC-TapeLoader` platforms out of the box (selectable via `settings.json`):
  * **Profi-5E / 50E** (Intel 8085)
  * **MPF-1** (Zilog Z80)
  * **KIM-1** (MOS 6502)
  * **LC-80** (Z80 / U880)

---

## 📂 Project Structure

```text
.
├── .vscode/
│   ├── extensions.json                    # Recommended VS Code extensions
│   ├── settings.json                      # Status bar button configuration
│   └── tasks.json                         # Build and upload automation (Linux & Windows)
├── build/                                 # Build artifacts (.lst .p .hex .wav)
│   └── ...
├── include/                               # Folder for Assembler Inclusions
│   └── ...
├── tools/
│   ├── licenses
│   │   ├── GPL-2.0.txt                    # License text for Macroassembler AS
│   │   └── GPL-3.0.txt                    # License text for MC-TapeLoader
│   ├── sources
│   │   └── asl-1.42 Beta [Bld 319].tar.gz # Source code used for Macroassembler AS
│   ├── asl / asl.exe                      # Macro Assembler AS (Linux & Windows)
│   ├── p2hex / p2hex.exe                  # Intel HEX converter (Linux & Windows)
│   ├── TapeLoader / TapeLoader.exe        # Audio transfer tool (Linux & Windows)
│   └── *.msg                              # Message files for asl & p2hex
├── .gitignore                             # Ignores temporary build files (.p, .lst, .hex, .wav)
├── LICENSE                                # License text of this repository
├── profi_5e.asm                           # Example program Profi-5E
├── README.de.md                           # German instructions
├── README.md                              # English instructions
└── THIRD-PARTY-NOTICES.md                 # Copyright notice regarding third-party software
```

---

## 🛠️ Setup

### 2-Step Setup

1. **Download / clone the repository** and open the folder in Visual Studio Code (*File -> Open Folder*).
2. **Install recommended extensions:** VS Code automatically prompts you in the bottom-right corner to install the recommended extensions (click *Install All*):
   * **Task Buttons** (`spencerwmiles.vscode-task-buttons`) – for the Build and Upload buttons in the status bar
   * **i8080 Macro-Assembler** (`mborik.i8080-macroasm`) – syntax highlighting for 8080/8085

*(Note for Linux users: `asl` and `p2hex` are already precompiled for Linux in the `tools` folder. They were compiled on Linux Mint 22.3 - Cinnamon 64-bit (Kernel 7.0.0-44-generic) and dynamically linked against the C standard library (glibc). If you run into issues with the assembler, it is advisable to recompile `asl` for your target system and place it in the `tools` folder. It can also be installed system-wide, though you will need to update `.vscode/tasks.json`. See [Detailed Setup](#detailed-setup) and [Compiling Macro Assembler AS](#compiling-macro-assembler-as)).)*

### Detailed Setup

1. Download **Macro Assembler AS (asl)**:
   1. Download the latest [Windows version](http://john.ccac.rwth-aachen.de:8000/as/download.html#WIN32), extract it, and place it in the `tools` folder.
   2. Download the latest [source code](http://john.ccac.rwth-aachen.de:8000/as/download.html#CSRC), compile it, and place it in the `tools` folder. ([see Compiling Macro Assembler AS](#compiling-macro-assembler-as))
2. Download the latest [MC-TapeLoader release](https://github.com/thoryn-dev/MC-TapeLoader/releases)
3. Place `TapeLoader` (Linux) and/or `TapeLoader.exe` (Windows) in the `tools` directory
4. On Linux, make it executable if needed with `chmod +x tools/TapeLoader`
5. Install the **Intel 8080 Macro-Assembler** extension by mborik from the VS Code Marketplace
6. Install the **Task Buttons** extension by spencerwmiles from the VS Code Marketplace
7. Configure build automation with `tasks.json`
8. Configure the `✓ Build`, `↓ WAV`, and `➔ Upload` buttons with `settings.json`

Of course, you can also use your preferred assembler and a different syntax-highlighting extension, or adapt the build and button configuration in `settings.json` and `tasks.json` to your needs. The included files are only meant as a template.

#### Compiling Macro Assembler AS

Here is how to compile `Macro Assembler AS` for Linux. The resulting assembler can either be placed directly in the `tools` folder or made available system-wide. Depending on which option you choose, you need to adjust the `"command": "asl"` line in `tasks.json`.

```text
# 1. Install compiler tools (if not already installed)
sudo apt update && sudo apt install -y build-essential wget

# 2. Switch to a temporary directory and download the source code
mkdir tmp
cd tmp
wget [http://john.ccac.rwth-aachen.de:8000/ftp/as/source/c_version/asl-current.tar.gz](http://john.ccac.rwth-aachen.de:8000/ftp/as/source/c_version/asl-current.tar.gz)

# 3. Extract the archive and enter the directory
tar -xzf asl-current.tar.gz
cd asl-current

# 4. Enable the standard Makefile and compile
cp Makefile.def-samples/Makefile.def-x86_64-unknown-linux Makefile.def
make -j\$(nproc)

# 5. (Optional system-wide) Install only the executables (asl, p2hex, etc.) system-wide
sudo cp asl p2hex p2bin plist alink /usr/local/bin/

# 5. (Optional project-only) Place only the executables (asl, p2hex, etc.) in the project
cp asl p2hex /your/project/folder/tools/
```

Afterward, you can verify that everything works with `asl -version` and `p2hex -version`.

### Bundled Versions in This Template Project

* **MC-TapeLoader:** v1.3.0-beta
* **Macroassembler AS:** Makroassembler 1.42 Beta [Bld 319]
* **P2HEX:** P2HEX V1.42 Beta [Bld 319]

### Tested operating systems

* Linux Mint 22.3 - Cinnamon 64-bit (Kernel 7.0.0-44-generic)
* Windows 11 Pro 64-bit 26H2
* Windows 10 Pro 64-bit 22H2

---

## 🚀 Usage

1. **Connect hardware:** Connect your PC's audio output (line-out / headphone jack) to the cassette input of your microcomputer board.
2. Open your `.asm` file in the editor (e.g., `main.asm`).
3. **Set the CPU in code:** Put the desired CPU directive on the first line of your `.asm` file, e.g.:
   * `cpu 8085` (for Profi-5E)
   * `cpu z80` (for MPF-1 or LC-80)
   * `cpu 6502` (for KIM-1)
4. **Configure target board:** Set your target board and the program number to transfer in `settings.json` (see [Configuring the Target Board](#configuring-the-target-board)).
5. **Compile only (`✓ Build`):** Assembles the currently open `.asm` file and generates a `.hex` and a `.lst` file in the `build` folder.
6. **Generate .wav only (`↓ WAV`):** Assembles the currently open `.asm` file and generates both a `.hex` and a `.wav` file in the `build` folder (if you only need the `.wav` file without audio output).
7. **Prepare the board:** Start the tape-load routine in the monitor on your microcomputer.
8. **Upload to the microcomputer:** Click `➔ Upload` at the bottom of VS Code. The code is compiled and immediately transmitted as an audio signal.

> ⚠️ **Warning:** `MC-TapeLoader` outputs the audio signal at full scale. Be sure to unplug headphones and set your system volume appropriately for your board!

## ⚙️ Configuring the Target Board

Your `.asm` files do not need any special headers or comments and can be copied into the project unchanged. Only the appropriate CPU directive for the assembler must be specified, e.g. `cpu 8085`, `cpu z80`, or `cpu 6502`. The target system is configured centrally in `.vscode/settings.json`:

```json
{
    "retro.targetBoard": "0",
    "retro.programNumber": "1"
}
```

* **`"retro.targetBoard"`** sets the target platform for `MC-TapeLoader`:
  * `"0"` = Kammerer Profi-5E / 50E *(Default)*
  * `"1"` = Multitech MPF-1
  * `"2"` = MOS KIM-1
  * `"3"` = Mikroelektronik LC-80
* **`"retro.programNumber"`** sets the program number transmitted with the payload *(relevant for platforms such as MPF-1 or KIM-1; default is `"1"`)*.

---

## ⚖️ Licenses & Credits

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

### Third-Party Software

This toolchain bundles third-party software components that are subject to their own licenses:

- **Macro Assembler AS (ASL):** GNU General Public License v2.0 (GPL-2.0)
- **MC-TapeLoader:** GNU General Public License v3.0 (GPL-3.0)

The respective license texts and corresponding source code are provided in the `tools/` directory.

Third-party components remain subject to their original licenses. The MIT License of this project does not apply to these components.

For further details, see [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

### 🤝 Acknowledgements

Special thanks go to:
* my colleague **Dennis Clemen** for testing the toolchain under Windows
* [**Alfred Arnold**](http://john.ccac.rwth-aachen.de:8000/alf/) for his tireless work on Macroassembler AS
* [**Volker Pohlers**](https://hc-ddr.hucki.net/wiki/doku.php/start) for preserving knowledge about historical computer technology in the GDR
* [**Jens Müller**](http://www.jens-mueller.org/jkcemu/) for providing the fantastic emulator JKCEMU