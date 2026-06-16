# CBR to CBZ Converter

A batch script that recursively converts comic book RAR archives (`.cbr`) to ZIP archives (`.cbz`) format.

## What It Does

This script:
- **Searches recursively** through the current directory and all subdirectories for `.cbr` files
- **Extracts** each `.cbr` file to a temporary folder
- **Creates** a new `.cbz` archive from the extracted content
- **Cleans up** temporary files automatically
- **Repeats** the process for all `.cbr` files found

## Requirements

- **7-Zip** - Must be installed at `C:\Program Files\7-Zip\7zFM.exe`
  - Download from: https://www.7-zip.org/

## Usage

1. Ensure 7-Zip is installed
2. Place the script in the directory containing your `.cbr` files (or any parent directory)
3. Run: `convert_cbr_to_cbz_recursive.bat`
4. Wait for the conversion to complete
5. Press any key when prompted

## Notes

- The script processes files recursively, so it will find `.cbr` files in all subdirectories
- Original `.cbr` files are preserved; only new `.cbz` files are created
- If 7-Zip is installed in a different location, edit the `ZIP_PATH` variable in the script
- Temporary extraction folders are automatically removed after conversion

## File Structure

```
CBR2CBZ/
├── convert_cbr_to_cbz_recursive.bat    (Main conversion script)
└── README.md                            (This file)
```
