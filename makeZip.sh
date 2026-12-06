#!/bin/sh
NAME=freon@UshakovVasilii_Github.yahoo.com
glib-compile-schemas $NAME/schemas
./compileTranslations.sh
cd $NAME
zip -x "*.pot" -x "*.po" -r $NAME.zip *
cd ..
mv $NAME/$NAME.zip .

