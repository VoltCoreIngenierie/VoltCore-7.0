# Installation VoltCore 7.0.9 hors ligne

## Préparer le dossier

Copier tout le dossier `VoltCore 7.0` sur l’ordinateur cible, en conservant les dossiers `lib/tesseract`, `lib/pdfjs` et `icons`.

## Démarrer

Sur Windows, lancer `DEMARRER-VOLTCORE.ps1`. Le script démarre un serveur local sur `http://127.0.0.1:8765/index.html` et n’utilise aucun service Internet.

## Vérification

1. Ouvrir l’application en administrateur.
2. Vérifier que le badge OCR indique « moteur local disponible ».
3. Scanner une facture de test.
4. Vérifier l’identification, les lignes, les montants et les alertes de doublon.
5. Ouvrir Outils → Backups automatiques et vérifier la présence d’une sauvegarde.

Les bibliothèques OCR et PDF sont embarquées dans le dossier du logiciel. Aucune donnée de document n’est envoyée vers un serveur distant.
