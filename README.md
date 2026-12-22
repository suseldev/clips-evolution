# Z jakiego gatunku pochodzisz?

## Autorzy

- **Jakub Suski** - nr albumu *164157*
- **Jakub Czarnota** - nr albumu *164114*

## Uruchomienie

### Windows - zbudowana paczka

Gotowy plik `Ewolucja.exe` dla Windowsa można pobrać z ostatniego [release](https://github.com/suseldev/clips-evolution/releases/latest/download/Ewolucja.exe). Jest on możliwy do uruchomienia bez instalacji Pythona.
Plik wykonywalny został zbudowany z wykorzystaniem Pythona 3.14.2, CLIPS 6.4.2 i Tcl/Tk 8.6.15.

### Uruchomienie ze źródeł

Do uruchomienia ze źródeł wymagany jest Python z Tkinterem i instalacja wymaganych bibliotek (`clipspy`, `Pillow`, `pyinstaller` - wymagany jedynie do budowy pliku .exe):

#### Windows

```cmd
python -m venv .venv\
.venv\Scripts\activate.bat
python -m pip install -r requirements.txt
python main.py
```

#### Linux / MacOS

```bash
python -m venv .venv/
source .venv/bin/activate
python -m pip install -r requirements.txt
python main.py
```

### Obsługa

Nasz program wspiera mysz, a także skróty klawiszowe (strzałki, cyfry 1-9, Tab/Shift+Tab i Enter).

### Budowa .exe

Konieczne jest najpierw zainstalowanie zależności, zgodnie z instrukcją w sekcji **Uruchomienie ze źródeł**.

Następnym etapem jest uruchomienie komendy tworzącej plik w `dist/Ewolucja.exe`:

```cmd
python -m PyInstaller --onefile --windowed --name Ewolucja --icon NONE --hidden-import _cffi_backend --add-data "knowledge_base.clp:." --add-data "strings.json:." --add-data "bg.jpg:." main.py
```
