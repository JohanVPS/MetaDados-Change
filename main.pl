use strict;
use warnings;
use Archive::Zip qw( :ERROR_CODES :CONSTANTS );
use Image::ExifTool;

# Configurações
my $filename = 'arquivo.docx';
my $dest_file = 'arquivo_alterado.docx';
my $exifTool = new Image::ExifTool;

# 1. VISUALIZAR METADADOS ATUAIS
$exifTool->ExtractInfo($filename);
my $info = $exifTool->GetInfo();

print "--- Metadados Atuais ---\n";
foreach my $tag (sort keys %$info) {
    print "$tag : $$info{$tag}\n";
}

# 1. Definir os novos valores (Conforme seu pedido)
my $val_title    = "Arquivo Alterado";
my $val_creator  = "Johan Santos";
my $val_keywords = "Arquivo, Alterado, 2026";
my $val_desc     = "Descricao completa do arquivo via Perl";
my $val_category = "Administrativo";

# 2. Criar o conteúdo do core.xml do zero
my $core_xml_content = <<"XML";
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" 
                   xmlns:dc="http://purl.org/dc/elements/1.1/" 
                   xmlns:dcterms="http://purl.org/dc/terms/" 
                   xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
   <dc:title>$val_title</dc:title>
   <dc:creator>$val_creator</dc:creator>
   <cp:keywords>$val_keywords</cp:keywords>
   <dc:description>$val_desc</dc:description>
   <cp:category>$val_category</cp:category>
   <cp:revision>1</cp:revision>
</cp:coreProperties>
XML

# 3. Manipular o arquivo ZIP (DOCX)
my $zip = Archive::Zip->new();
unless ($zip->read($filename) == AZ_OK) {
    die "Erro ao ler o arquivo: $!";
}

# 4. Injetar (ou substituir) o arquivo core.xml na pasta docProps
print "Injetando docProps/core.xml...\n";
$zip->addString($core_xml_content, 'docProps/core.xml');

# 5. Salvar o novo arquivo
unless ($zip->writeToFileNamed($dest_file) == AZ_OK) {
    die "Erro ao salvar o arquivo: $!";
}

print "Sucesso! Arquivo '$dest_file' criado com metadados injetados.\n";