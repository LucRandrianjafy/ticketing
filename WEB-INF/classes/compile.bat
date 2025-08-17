set DIR=E:\Studies\S6\Framework\Proof of concept\web
set WEBAPPS=C:\xampp\tomcat\webapps

javac -d . -cp "../lib/*" "*.java"

echo Création du dossier Boulangerie dans Tomcat...
mkdir "%WEBAPPS%\Ticketing"

echo Copie des fichiers dans le dossier Boulangerie de Tomcat...
xcopy /e /i "%DIR%" "%WEBAPPS%\Ticketing"

echo Compilation et déploiement terminés avec succès !
pause
