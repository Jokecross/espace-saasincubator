# À compléter — espace membre SaaS Incubator (Thomas)

> Fait en local le 26/12/2026 (captures vérifiées le 28/12). Aucun projet Supabase, aucune clé, rien en ligne, pas de dépôt
> git, rien de poussé : accord de Martin requis pour chaque étape.

## À fournir par Thomas
- [x] 28/12 : les 20 modules repris du site de la formation (titres, résumés, durées), vidéos
      compressées en 720p dans `videos-modules/` (à déposer dans le seau « videos » à la mise en ligne)
- [ ] [À FOURNIR] la vidéo du module 9 (« GoHighLevel », en attente chez le client) : la leçon
      affiche « arrive bientôt »
- [ ] [À DÉCIDER] reprendre aussi les chapitres des vidéos, le prompt de sécurité du module 13 et
      le lien de parrainage Whop du module 4 (présents sur son site, pas encore dans l'espace)
- [x] 29/12 : le workshop « Cockpit » est écrit (`../workshop/`, hors dépôt) ; il se charge en base
      avec `../workshop/charger.py` une fois le projet Supabase créé et les prompts testés sur Base44
- [ ] [À FOURNIR] la vidéo d'introduction du jour 0, s'il y en a une (module marqué `is_intro`)
- [ ] [À FOURNIR] le lien Base44 (lien partenaire) et les autres outils → back-office → Outils
- [ ] [À FOURNIR] le lien du Discord privé, le jour et l'heure du live hebdomadaire →
      `LIVES` dans `src/lib/marque.js` et back-office → Accompagnement (éteint par défaut ;
      aucun prix, aucun gain, aucune promesse)

## À décider par Martin
- [ ] [À CONFIRMER] répartition provisoire : mensuel = modules 1-8, annuel = 1-14, annuel_builder = 1-20 (comme la famille)
- [ ] [À DÉCIDER] le rythme d'ouverture : aujourd'hui le module 1 est ouvert dès l'arrivée et
      les autres au jour 3 du parcours (réglage par défaut de la base, modifiable dans le
      back-office → Parcours 7 jours). Tant que le workshop est vide, l'élève n'a que le
      module 1 pendant ces jours-là : soit Thomas fournit le workshop, soit on met le jour de
      déblocage à 0
- [ ] [À VALIDER] `OFFRE = 'Lance ton SaaS avec l’IA'` (sous le logo et à la connexion)
- [ ] [À VALIDER] la candidature « Rejoindre l'équipe » reste éteinte
      (`CANDIDATURE_ACTIVE = false`, `src/lib/marque.js`)
- [ ] [À VALIDER] les noms des formules affichés aux élèves (« Mensuel Builder »,
      « Annuel Starter », « Annuel Builder », repris du modèle)

## Branchements (accord de Martin requis)
- [ ] [À FOURNIR : projet Supabase de Thomas] (le même que le CRM et la page), puis dans l'ordre :
      INSTALLATION.sql du CRM → `scripts/base-saas-incubator.sql` → `scripts/contenu-saas-incubator.sql`
- [ ] URL → `VITE_SUPABASE_URL` et `SUPABASE_URL` ; clé anon → `VITE_SUPABASE_ANON_KEY`
- [ ] Clé service_role → `SUPABASE_SERVICE_ROLE_KEY`, **dans Vercel seulement**, sans `VITE_`
- [ ] Supabase → Authentication : inscriptions libres fermées (entrée par invitation seulement)
- [ ] Premier compte admin (ligne `staff` côté CRM, ou `members.role = 'admin'`)
- [ ] Domaine de l'espace → à donner au CRM (`ESPACE_URL`, liens d'invitation)
- [ ] Dépôt + projet Vercel (`.vercelignore` déjà prêt : videos-modules/, captures/, scripts/,
      dist-demo/, README et A-COMPLETER restent dehors)

## Ce que la base doit contenir (INSTALLATION.sql du CRM + base-saas-incubator.sql)
- Tables : `members`, `plans` (+ `dernier_module`), `plan_modules`, `modules` (+ `is_intro`,
  `is_bonus`, **`jour_parcours`**), `lessons`, `lesson_progress`, `invites`, `tools`,
  `resources`, `prochaines_etapes`, `workshop_reglages`, `workshop_jours` (jour 0 à 7),
  `workshop_prompts`, `workshop_avancement`, **`candidatures`** (vide, éteinte), vue
  `suivi_workshop`, seau privé `videos`
- RPC : `mon_guide`, `guide_avancer`, `guide_termine`, `mon_etat_workshop`,
  `workshop_demarrer(p_fuseau)`, `mon_workshop`, `my_modules`, `plan_matrix`,
  `formules_recalculer`, `is_module_unlocked` (**redéfinie** par base-saas-incubator.sql),
  `candidature_ouverte`, `ma_candidature`, `candidatures_admin` ;
  côté CRM : `creer_acces_espace(p_lead)` (crée l'invitation)
- Si INSTALLATION.sql est rejoué : rejouer base-saas-incubator.sql puis contenu-saas-incubator.sql

## Fait
- [x] Copie du modèle, sans clé ni référence de l'ancien client ; `.env.example` vide
- [x] Charte noir et violet, polices locales, logo et favicon tirés du logo de Thomas
- [x] Textes repris pour l'offre de Thomas ; mention de risque et rappel des clés retirés
- [x] Candidature « Rejoindre l'équipe » éteinte par un drapeau (tables gardées)
- [x] 28/12 : les 20 modules de Thomas (19 vidéos, module 4 = deux vidéos réunies), 3 formules, 8 jours sans vidéo ni prompt
- [x] `npm install` + `npm run build`
- [x] Test SQL local : `bash scripts/tests/lancer.sh` (installation sur l'INSTALLATION.sql du
      CRM de Thomas tel qu'il était le 22/12, rejeu, scénario jour 0 → 7) ; à relancer si le
      CRM change
- [x] Captures 390 et 1440 sur données de démonstration : `captures/`
