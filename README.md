# Espace membre — SaaS Incubator (Thomas)

Le portail des élèves de Thomas, après le formulaire de la page de vente
(`~/Loseless/Loseless Ilias/Page de vente`) et l'appel avec un sales (CRM :
`~/Loseless/Loseless Ilias/CRM`). L'offre : une formation offerte pour trouver une idée de SaaS,
la développer avec l'IA et décrocher ses premiers clients. L'élève ne
paie que l'abonnement à l'IA (Base44, nommé ici : l'espace est réservé aux élèves connectés).

Même mécanique que nos autres offres : le sales crée l'accès depuis le CRM après l'appel →
l'élève crée son mot de passe (`/bienvenue/<jeton>`) → modules ouverts selon sa formule
(mensuel / annuel / annuel_builder) + parcours jour 0 à 7.

Copie de l'espace d'un client précédent, le 26/12/2026. Vite + React + Tailwind, fonctions
`api/` sur Vercel, base Supabase partagée avec la page et le CRM.

**État : tout est en local.** Aucun projet Supabase, aucune clé, rien en ligne, pas de dépôt
git. Les vidéos et le workshop de Thomas ne sont pas fournis. Le détail : `A-COMPLETER.md`.

## Règles
- Aucun chiffre de résultat, aucun témoignage, aucune promesse de gain. Le seul nombre
  autorisé : les 50 € de l'outil IA.
- Les prompts du workshop n'entrent jamais dans le dépôt : ils se collent dans le back-office.
- La clé `service_role` ne va que dans Vercel, jamais dans un fichier, jamais avec `VITE_`.

## Charte (celle de la page de vente du client, thème clair)
Papier #F1F1F1, cartes blanches, bloc et champs #F8F8F9, lignes #DCDCE0, encre #1D2022,
gris #656668, accent orange #FA651E (texte posé dessus : l'encre ; orange en petit texte
#C2470A), bouton principal sombre #1D2022 à texte blanc, vert #12805C pour ce qui est validé,
erreurs #B3310F. Inter Variable partout, Geist Pixel pour quelques accents (public/fonts).
Les valeurs vivent dans `src/index.css` (:root), nommées dans `tailwind.config.js`.

## La candidature « Rejoindre l'équipe » : éteinte
Fonction héritée du modèle, sans objet chez Thomas. Un seul drapeau :
`CANDIDATURE_ACTIVE = false` dans `src/lib/marque.js`. À `false`, disparaissent : la route
`/equipe` (App.jsx), l'entrée de menu (Coquille.jsx), l'arrêt du tour guidé (TourGuide.jsx),
les liens dans le parcours (BarreJours.jsx, Workshop.jsx, WorkshopJour.jsx) et l'onglet
« Candidatures » du back-office (Admin.jsx). La table `candidatures` et ses fonctions restent
créées par `scripts/base-saas-incubator.sql` : passer le drapeau à `true` suffit à tout rallumer.

## Fichiers
```
src/lib/marque.js              MARQUE, FORMATEUR, OFFRE, OUTIL, CANDIDATURE_ACTIVE, accompagnement
src/lib/programme.js           modules de la formule + ceux des autres offres (fermés)
src/lib/useWorkshop.js         les jours tels que la base les ouvre
src/pages/Modules.jsx          accueil : prochaine action, outils, programme
src/pages/Lesson.jsx           une leçon (sans vidéo : « La vidéo de cette leçon arrive bientôt »)
src/pages/Workshop.jsx         le parcours : jour 0 + 7 jours
src/pages/WorkshopJour.jsx     un jour (sans contenu : un repère [À FOURNIR], puis « J'ai terminé »)
src/pages/Admin.jsx            back-office : invitations, suivi, membres, formules, contenu,
                               parcours, outils, accompagnement
src/pages/Rejoindre.jsx, Candidatures.jsx   la candidature, éteinte (voir plus haut)
api/invite-accept.js           crée le compte depuis une invitation (clé service_role)
api/reset-password.js          un admin pose un nouveau mot de passe
api/video-token.js             URL signée (3 h) de la vidéo, après contrôle du verrou
scripts/base-saas-incubator.sql        modules.jour_parcours, is_module_unlocked, candidatures
scripts/contenu-saas-incubator.sql     20 modules avec leur vidéo, formules, 8 jours sans prompt
scripts/deposer-videos.mjs     enverra videos-modules/ dans le seau « videos » (accord de Martin)
scripts/tests/lancer.sh        test des deux SQL sur un Postgres local jetable
scripts/captures.mjs           captures sur données de démonstration (Playwright)
```

## Le contenu
Les 20 modules de Thomas (dossier Drive « SaaS Incubator - Formation 20 modules », reçu le
23/12/2026), une vidéo par module dans `videos-modules/` (hors dépôt, 249 Mo, 720p) avec son
image d'attente. Les titres 2 à 20 sont ceux affichés à la fin de chaque vidéo ; le titre du
Modules : les 20 du site de la formation du client (scripts/contenu-saas-incubator.sql), vidéos dans
`videos-modules/` (hors dépôt) ; le module 9 n'a pas encore de vidéo.
Formules : mensuel = modules 1-8, annuel = 1-14, annuel_builder = 1-20 (provisoire, à confirmer).
Le module 1 est ouvert dès l'arrivée (`jour_parcours = 0`) ; les autres s'ouvrent au « jour de
déblocage » (3 par défaut, réglable dans le back-office → Parcours 7 jours). Les jours 1 à 7 du
parcours n'ont ni titre, ni vidéo, ni prompt : `[À FOURNIR : workshop de Thomas]`.

## Installer la base
Voir `supabase/LISEZMOI.md`.

## Aperçu local
    npm install
    npm run dev -- --host 127.0.0.1 --port 8265      # besoin d'un .env (voir .env.example)

Sans `.env`, `npm run build` passe mais la page s'arrête au chargement (clés manquantes).
Captures sur données de démonstration, sans base :

    VITE_SUPABASE_URL=https://demo.supabase.co VITE_SUPABASE_ANON_KEY=demo npx vite build --outDir dist-demo
    node scripts/captures.mjs                         # images dans captures/
