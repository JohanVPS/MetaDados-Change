# MetaDados-Change
A small script to modify and view file metadata.

## Descrição
Este script em Perl permite visualizar e modificar metadados de arquivos, especialmente documentos Office como DOCX. O script manipula o arquivo DOCX (que é um formato ZIP) e injeta novos valores de metadados diretamente no arquivo core.xml.

## Description (English)
This Perl script allows viewing and modifying file metadata, especially Office documents like DOCX files. The script manipulates the DOCX file (which is a ZIP format) and injects new metadata values directly into the core.xml file.

## Installation Requirements

### Perl Dependencies
To run this script, you need to install the following Perl modules:

```
Image::ExifTool
```

### Installation on Windows
1. Install Strawberry Perl or ActivePerl
2. Open command prompt and install dependencies:
   ```
   cpan Image::ExifTool
   ```

### Installation on Linux/Mac
1. Install Perl if not already installed
2. Install dependencies:
   ```
   cpan Image::ExifTool
   ```
   
   Or with package manager (Debian/Ubuntu):
   ```
   sudo apt-get install libimage-exiftool-perl
   ```

## How to Use / Como Usar

1. Place your DOCX file in the same directory as the script
2. Edit the script to set your desired metadata values:
   ```perl
   my $filename = 'YOUR_FILE.docx';          # Input file
   my $dest_file = 'YOUR_FILE_ALTERED.docx'; # Output file
   my $val_title = "Your Title";
   my $val_creator = "Creator Name";
   # Other values...
   ```
3. Run the script:
   ```
   perl main.pl
   ```
4. The script will display the current metadata and create a new file with modified metadata

## Usage Example / Exemplo de Uso
```
perl main.pl
```

The script will show the current metadata and then create a new file with the modified metadata as specified in the script.