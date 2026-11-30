# Sécurité et publication

- Ne jamais publier le dossier `key/`, les fichiers `.pem`, les tokens de licence, les backups ou les données client.
- Le fichier `31-license.js` ne contient aucun token de production. Les licences doivent être distribuées séparément.
- Les données de VoltCore restent locales dans le navigateur ; elles ne doivent pas être considérées comme chiffrées au repos.
- Avant chaque publication, exécuter `git grep -n -I -E "BEGIN .* PRIVATE KEY|api[_-]?key|password|token"` et vérifier les résultats manuellement.
- Si une clé privée ou un token a déjà été publié dans l’historique Git, le révoquer/renouveler puis nettoyer l’historique avec l’équipe du dépôt.
- L’application ne remplace pas les obligations sociales, fiscales ou contractuelles. Les salariés et sous-traitants doivent être déclarés et documentés selon les règles applicables ; consulter un comptable ou la CNSS.
