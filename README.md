# Silent Typing Agent (Clipboard Auto-Typer)

A lightweight Bash script that simulates human-like typing of your clipboard content into any selected window. This tool is designed to paste text character-by-character with randomized delays, mimicking natural typing patterns.

## 🚀 Features

- **Human-like Typing**: Simulates natural typing speed with randomized delays (80ms - 200ms) between keystrokes.
- **Window Selection**: Interactively select the target window using a crosshair cursor.
- **Toggle Mechanism**: Easily start or stop the typing process by running the script again (uses a lock file).
- **Clipboard Integration**: Automatically reads content from your system clipboard.
- **Safe & Simple**: Runs locally with no external network requests.

## 📋 Prerequisites

This script is designed for Linux environments using X11. You will need the following dependencies installed:

- **Bash**: The script runs in the Bash shell.
- **xdotool**: Used for window selection and simulating keystrokes.
- **xclip**: Used for reading the system clipboard.

### Installing Dependencies

**On Debian/Ubuntu-based systems:**
```bash
sudo apt-get update
sudo apt-get install xdotool xclip
```

**On Arch Linux:**
```bash
sudo pacman -S xdotool xclip
```

**On Fedora:**
```bash
sudo dnf install xdotool xclip
```

## 🛠️ Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/pavanganeshpg/Key_logger.git
    cd Key_logger
    ```

2.  **Make the script executable:**
    ```bash
    chmod +x keylogger.sh
    ```

## 💻 Usage

1.  **Copy Text**: Copy the text you want to type to your clipboard (Ctrl+C).
2.  **Run the Script**: Execute the script from your terminal.
    ```bash
    ./keylogger.sh
    ```
    *You can also bind this script to a global keyboard shortcut in your system settings for easier access.*
3.  **Select Target**: Your cursor will turn into a crosshair. Click on the window where you want the text to be typed.
4.  **Watch it Type**: The script will focus the window and start typing the contents of your clipboard.

### Stopping the Script
To stop the typing process immediately, simply run the script again. It detects the running instance and stops it safely.

## ⚙️ Configuration

You can customize the typing speed by modifying the variables at the top of the `keylogger.sh` file:

```bash
MIN_DELAY_MS=80   # Minimum delay between keys in milliseconds
MAX_DELAY_MS=200  # Maximum delay between keys in milliseconds
```

## ⚠️ Disclaimer

This tool is intended for educational purposes and personal productivity (e.g., testing input fields, pasting into legacy applications that block standard paste). Please use this tool responsibly and ethically. The author is not responsible for any misuse.

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).
