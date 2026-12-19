#!/bin/bash
EXTENSION_ZIP_FILENAME="build/plg_content_youtube.zip"
EXTENSION_ELEMENT="youtube"
if [ ! -f "$EXTENSION_ELEMENT.xml" ]; then cd ..; fi
if [ -f "$EXTENSION_ZIP_FILENAME" ]; then rm $EXTENSION_ZIP_FILENAME; fi
zip -r $EXTENSION_ZIP_FILENAME language/ layouts/ media/ services/ src/ "$EXTENSION_ELEMENT.php" "$EXTENSION_ELEMENT.xml" script.php LICENSE.txt --quiet
SHA512=$(sha512sum $EXTENSION_ZIP_FILENAME | awk '{print $1}')
sed -i -e "s/\(<sha512>\).*\(<\/sha512>\)/<sha512>$SHA512<\/sha512>/g" manifest.xml
rm -rf manifest.xml-e
echo 'package and update server ready'
