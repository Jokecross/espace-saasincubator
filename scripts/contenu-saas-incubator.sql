-- =====================================================================
--  SaaS Incubator (Thomas) — le contenu de l'espace membre
--  À passer APRÈS l'INSTALLATION.sql du CRM
--  (~/Loseless/Loseless Ilias/CRM/supabase/INSTALLATION.sql) puis
--  scripts/base-saas-incubator.sql.
--  Supabase → SQL Editor → New query → coller → Run. Rejouable.
--
--  ÉTAT AU 28/12/2026 : les 20 modules viennent du site de la formation du
--  client (https://formation-saas-25106f036c.brestho.workers.dev/, lu le
--  28/12) : titres, résumés et durées repris tels quels.
--    1. les formules (mêmes clés que le CRM) : mensuel = modules 1-8,
--       annuel = 1-14, annuel_builder = 1-20 (répartition de la famille,
--       PROVISOIRE [À CONFIRMER]) ;
--    2. et 3. les 20 modules et leur leçon. Le module 4 réunit ses deux
--       vidéos (compte Whop, puis paiements) en un seul fichier. Le
--       module 9 n'a pas encore de vidéo (« en attente » chez le client) ;
--    4. les 8 jours du parcours (0 à 7) : des titres d'attente, AUCUNE
--       vidéo, AUCUN prompt [À FOURNIR : workshop de Thomas] ;
--    5. la carte « accompagnement », éteinte.
--
--  Aucun chiffre de résultat, aucune promesse de gain dans ce fichier.
-- =====================================================================

alter table public.modules add column if not exists jour_parcours int;

-- ---------------------------------------------------------------------
-- 1. Les formules
-- ---------------------------------------------------------------------
alter table public.plans add column if not exists dernier_module int;

-- Les libellés sont ceux du modèle (comme le CRM) [À CONFIRMER]. La
-- répartition 8 / 14 / 20 est celle de la famille, PROVISOIRE : pour en
-- changer, modifier les trois nombres ci-dessous et rejouer ce fichier.
insert into public.plans (code, label, rank, dernier_module) values
  ('mensuel',        'Mensuel Builder', 1,  8),
  ('annuel',         'Annuel Starter',  2, 14),
  ('annuel_builder', 'Annuel Builder',  3, 20)
on conflict (code) do update
  set label = excluded.label, rank = excluded.rank, dernier_module = excluded.dernier_module;

-- ---------------------------------------------------------------------
-- 2 et 3. Les modules et leur vidéo
-- ---------------------------------------------------------------------
-- Une ligne par module :
--   pos    = numéro du module (et du fichier modules/module-NN.mp4) ;
--   titre, resume = ceux du site de la formation ;
--   duree  = durée de la vidéo, en secondes ;
--   jour   = le jour du parcours qui l'ouvre (0 = dès l'arrivée ; null = au
--            jour de déblocage réglé dans le back-office) ;
--   video  = false tant que la vidéo n'est pas fournie (module 9).
-- Rubriques du client, pour mémoire : Les bases (1-5), Acquisition (6-8),
-- Conversion (9), Intégrations et lancement (10-13), Audience,
-- référencement et revenus (14-17), Bonus (18-19), Conclusion (20).
drop table if exists _si_modules;
create temporary table _si_modules (pos int primary key, titre text, resume text, duree int, jour int, video boolean);
insert into _si_modules values
  (1, 'Trouver une idée de SaaS',
      'Lire les revenus de produits existants sur TrustMRR. Comparer les coûts, les clients et les prix avant de choisir une idée.',
      262, 0, true),
  (2, 'Pourquoi payer pour ton SaaS quand ChatGPT existe ?',
      'Si un simple prompt donne le même résultat que ton produit, que reste-t-il à vendre ? Regarde comment les données, les intégrations et les habitudes de travail de tes clients donnent de la valeur à ton SaaS.',
      536, null, true),
  (3, 'Créer une première version avec Base44',
      'Partir du prompt pour construire une application. Choisir une référence visuelle, simplifier la page et personnaliser le logo.',
      178, null, true),
  (4, 'Configurer les paiements avec Whop',
      'Crée ton espace sur Whop, fixe tes tarifs mensuels et annuels, puis vérifie ton lien de paiement. Retrouve ensuite tes ventes et tes clients dans le tableau de bord. Relier Whop au SaaS, corriger la connexion Google et vérifier une transaction de test.',
      392, null, true),
  (5, 'Améliorer la conversion',
      'Travailler le prix, la preuve sociale et le parcours entre l’inscription et le paiement.',
      462, null, true),
  (6, 'Définir sa stratégie UGC',
      'Évaluer le coût des vidéos courtes. Préparer les comptes et suivre le temps de visionnage et les partages.',
      305, null, true),
  (7, 'Créer une vidéo UGC avec l’IA',
      'Préparer une image de départ, générer une vidéo avec Muse Video 2 dans Revana et examiner le résultat.',
      401, null, true),
  (8, 'Comment dépasser les 200 vues ?',
      'Comparer les performances de plusieurs vidéos, vérifier le statut du compte et repérer ce qui donne envie de partager ou d’enregistrer une vidéo.',
      161, null, true),
  (9, 'Transformez tous vos utilisateurs gratuits en clients payants.',
      'Configure un agent IA dans GoHighLevel pour relancer par SMS ou WhatsApp les inscrits qui ont accepté de recevoir tes messages. Identifie ce qui bloque le paiement et propose un rendez-vous. Arrête les relances dès que la personne paie ou refuse.',
      null, null, false),
  (10, 'Connecter n’importe quelle API à ton SaaS',
      'Prends Gmail comme exemple. Crée un projet Google Cloud, configure le client OAuth et renseigne les identifiants dans Base44 pour créer le connecteur.',
      197, null, true),
  (11, 'Rendre ton SaaS utilisable depuis ChatGPT et Claude grâce au MCP',
      'Crée un connecteur MCP, réserve son accès à tes abonnés et suis la connexion dans Claude. La démo s’arrête à la confirmation de connexion.',
      114, null, true),
  (12, 'Comment fixer le prix de ton SaaS',
      'Compare ton offre à celles de tes concurrents, puis teste des prix assez différents pour mesurer leur effet sur ta rentabilité.',
      204, null, true),
  (13, 'Sécuriser ton SaaS avant de le mettre en ligne',
      'Précise qui peut accéder aux données et fixe les limites d’utilisation de l’IA. Relis ensuite le bilan. Une vérification automatisée ne garantit pas la sécurité du produit.',
      73, null, true),
  (14, 'Pourquoi créer une newsletter pour ton SaaS',
      'Propose à tes utilisateurs de s’inscrire à une newsletter dédiée à ta niche. Garde le contact avec les inscrits gratuits et explore le sponsoring.',
      105, null, true),
  (15, 'Obtenir tes premiers liens pour référencer ton SaaS sur Google',
      'Où trouver des sites qui peuvent faire un lien vers ton SaaS ? Je te montre comment repérer des annuaires adaptés à ton produit et à qui demander tes premiers backlinks.',
      181, null, true),
  (16, 'Analyser son trafic et sa conversion',
      'Installer Umami, identifier les sources de trafic et mesurer combien de visiteurs passent d’une étape à la suivante. Vérifier les pages suivies avant d’interpréter un taux de conversion.',
      232, null, true),
  (17, '3 façons de gagner plus par client avec ton SaaS',
      'Vendre des packs de crédits en plus de l’abonnement, toucher une commission en recommandant un partenaire ou négocier une participation dans son entreprise. Deux exemples concrets pour les PME et les expatriés.',
      207, null, true),
  (18, 'Organiser une phone farm pour TikTok et Instagram',
      'Choisir un format UGC, organiser les téléphones et les comptes, puis suivre les résultats de publication.',
      788, null, true),
  (19, 'Créer des vidéos virales avec l’IA',
      'Analyser des vidéos avec Gemini, préparer les accroches, générer les plans et affiner le montage.',
      744, null, true),
  (20, 'Aller plus loin avec ton SaaS',
      'Faire le point sur ton projet, découvrir ce que l’équipe peut t’apporter et réserver un premier appel gratuit.',
      51, null, true);

insert into public.modules (position, title, description, is_intro, is_bonus, jour_parcours)
select pos, titre, resume, false, false, jour
from _si_modules
on conflict (position) do update
  set title = excluded.title, description = excluded.description,
      is_intro = false, is_bonus = false, jour_parcours = excluded.jour_parcours;

-- Une leçon par module, avec sa vidéo (seau privé « videos », déposée par
-- scripts/deposer-videos.mjs). Un lien posé à la main dans le back-office
-- garde la main. Sans vidéo, la leçon affiche « arrive bientôt ».
insert into public.lessons (module_id, position, title, video_path, duration_seconds)
select m.id, 1, v.titre,
       case when v.video then 'modules/module-' || lpad(v.pos::text, 2, '0') || '.mp4' end, v.duree
from _si_modules v
join public.modules m on m.position = v.pos
on conflict (module_id, position) do update
  set title = excluded.title,
      duration_seconds = excluded.duration_seconds,
      video_path = case when public.lessons.vimeo_url is null then excluded.video_path
                        else public.lessons.video_path end;

drop table _si_modules;

-- Les formules, recochées d'un coup selon dernier_module.
select * from public.formules_recalculer();

-- ---------------------------------------------------------------------
-- 4. Le parcours : jour 0 puis 7 jours — tout est [À FOURNIR]
-- ---------------------------------------------------------------------
-- Ni vidéo ni prompt : les colonnes video_url et prompt ne sont pas
-- touchées (vides sur une base neuve). Les prompts des jours 0 à 7 se
-- collent dans le back-office → Parcours 7 jours ; ils n'entrent jamais
-- dans ce dépôt. Un titre déjà corrigé dans le back-office est gardé.
insert into public.workshop_jours (jour, titre, resume) values
  (0, 'Ton introduction',                  '[À FOURNIR : workshop de Thomas]'),
  (1, '[À FOURNIR : workshop de Thomas]',  null),
  (2, '[À FOURNIR : workshop de Thomas]',  null),
  (3, '[À FOURNIR : workshop de Thomas]',  null),
  (4, '[À FOURNIR : workshop de Thomas]',  null),
  (5, '[À FOURNIR : workshop de Thomas]',  null),
  (6, '[À FOURNIR : workshop de Thomas]',  null),
  (7, '[À FOURNIR : workshop de Thomas]',  null)
on conflict (jour) do update
  set titre  = case when public.workshop_jours.titre like '%[À FOURNIR%'
                    then excluded.titre else public.workshop_jours.titre end,
      resume = coalesce(public.workshop_jours.resume, excluded.resume);

-- ---------------------------------------------------------------------
-- 5. La carte « accompagnement », éteinte
-- ---------------------------------------------------------------------
-- Le texte et le lien de l'accompagnement sont [À FOURNIR] : la carte reste
-- éteinte d'ici là.
insert into public.prochaines_etapes (id, actif, eyebrow, titre, texte, cta_libelle, cta_url, note)
values (
  1,
  false,
  'Accompagnement · SaaS Incubator',
  'La suite avec Thomas',
  '[À FOURNIR : ce que contient l''accompagnement, en deux ou trois phrases]',
  'Découvrir l''accompagnement',
  '#',
  null
)
on conflict (id) do update
  set eyebrow = excluded.eyebrow, titre = excluded.titre, texte = excluded.texte,
      cta_libelle = excluded.cta_libelle
  where public.prochaines_etapes.texte like '[À COMPL%' or public.prochaines_etapes.texte like '[À FOURNIR%';

-- ---------------------------------------------------------------------
-- Vérification
-- ---------------------------------------------------------------------
select m.position, m.title, m.jour_parcours,
       (l.video_path is not null or l.vimeo_url is not null) as a_une_video,
       string_agg(distinct pm.plan_code, ', ' order by pm.plan_code) as formules
  from public.modules m
  left join public.lessons l       on l.module_id = m.id
  left join public.plan_modules pm on pm.module_id = m.id
 group by m.position, m.title, m.jour_parcours, l.video_path, l.vimeo_url
 order by m.position;

-- 3 lignes attendues ; 0 module partout tant que rien n'est fourni.
select p.code, p.label, count(pm.module_id) as modules
  from public.plans p
  left join public.plan_modules pm on pm.plan_code = p.code
 group by p.code, p.label, p.rank
 order by p.rank;

select jour, titre, video_url, (prompt is not null) as a_un_prompt from public.workshop_jours order by jour;
