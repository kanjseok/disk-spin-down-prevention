# Disk Spin-Down Prevention Tool

> A set of lightweight scripts for Windows and macOS that prevent USB-attached HDD enclosures from spinning down.

## Why Disk Spin-Down Prevention Tool?

- **Problem**: Repetitive spin-up/down cycles of USB-attached HDD enclosures cause mechanical wear and delays.
- **Solution**: Issues periodic disk I/O to keep the hard disks or external drives from entering sleep mode.
- **Scope**: Supports Windows via a batch script and macOS via a shell script. Features automatic access intervals, real-time logging, and supports read-only drives.

## Quick Start

### Prerequisites
- **Windows**: Windows 10/11
- **macOS**: Standard macOS environment (Bash shell)
- Administrator/root privileges (Recommended for full access)
- Read/write permissions for the target drive (Recommended, though scripts support a read-only fallback)

### Installation
1. Clone or download the repository to your local machine.
2. Navigate to the directory containing the scripts.

### Basic Usage

#### Windows
1. Open `prevent-spin-down-for-windows.bat` in a text editor and update `set DRIVE_LETTER=D` to match your target drive.
2. Double-click the file to run it. (Right-click and "Run as administrator" is recommended).

#### macOS
Make the script executable:
```bash
chmod +x prevent-spin-down-for-macos.sh
```
Run the script providing the target directory/drive path and the access interval (in seconds):
```bash
./prevent-spin-down-for-macos.sh "/Volumes/MyDrive" 60
```

### Stop the Program
- Press `Ctrl + C` in the terminal or window to terminate the script safely.

## Documentation

For further information on customizing the access intervals, managing multiple drives, and troubleshooting common issues, please refer to the files included in this repository.

## Contributing

Please read the [CONTRIBUTING.md](CONTRIBUTING.md) for details on our code of conduct, and the process for submitting pull requests to us. 
Also, review the [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

## License

This project is licensed under the CC BY 4.0 License - see the [LICENSE](LICENSE) file for details. This tool is free to use for educational and personal purposes.

## Author

kanjseok and contributors.
