# discord.sh
Automates downloading, updating, and installing the latest Discord client for Linux (.deb) via a single Bash script. Removes old versions, handles errors, and cleans up after install. Ideal for simple, hassle-free Discord updates on Debian/Ubuntu systems.


# Discord Auto-Installer Script (`discord.sh`)

This repository provides a simple Bash script to automatically **download**, **update**, and **install** the latest version of [Discord](https://discord.com/) for Linux systems using a `.deb` package.

## Features

- **Automatic download** of the newest Discord `.deb` package.
- **Removes** any pre-existing Discord installation.
- **Installs** Discord using the downloaded package.
- **Handles errors** during download, removal, and installation.
- **Cleans up** temporary files after installation.

## Usage

### Prerequisites

- **Linux distribution** that supports `.deb` packages (e.g., Ubuntu, Debian).
- `wget` and `sudo` command-line utilities must be available.

### Steps

1. **Download the script**:
   ```bash
   wget https://raw.githubusercontent.com/<your-username>/<your-repo>/main/discord.sh
   ```

2. **Make the script executable**:
   ```bash
   chmod +x discord.sh
   ```

3. **Run the script**:
   ```bash
   ./discord.sh
   ```

> **Note:**  
> You will be prompted for your password to remove/install Discord using `sudo`.

---

## Script Details

- **Safe Updates:** Removes older installation before installing the latest version.
- **Error Handling:** If a step fails, a descriptive message is shown and the script exits safely.
- **Cleanup:** Ensures temporary files are removed after the process finishes.

## Troubleshooting

- If the script fails to download or install, ensure you have a working internet connection and required permissions.
- The script is intended for `.deb`-based systems only.
- For any issues, try running the script with elevated privileges or manually checking the package manager (`apt`).

## License

This project is licensed under the [MIT License](LICENSE).

---

## Contributing

Contributions, suggestions, and improvements are welcome. Feel free to open issues or submit pull requests!

## Disclaimer

This script is **not affiliated with or endorsed by Discord Inc.** Use at your own risk.
