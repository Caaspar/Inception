# Inception

**Inception** est un projet du cursus 42.
L'objectif est de mettre en place une **infrastructure web complète** dans une **machine virtuelle (VM)**, en utilisant **Docker et Docker Compose**.

---

## Objectifs du projet

* Créer une **infrastructure multi-conteneurs** interconnectée via un réseau Docker dédié.
* Déployer les services suivants chacun dans un conteneur isolé :

  * **NGINX** avec TLSv1.2 ou TLSv1.3 uniquement (point d’entrée principal)
  * **WordPress** avec **php-fpm** (sans NGINX)
  * **MariaDB** (sans NGINX)
* Utiliser uniquement les images **Alpine ou Debian stables** pour construire les conteneurs.
* Écrire ses **Dockerfiles** personnels pour chaque service, sans utiliser d’images toutes faites (hors Alpine/Debian).
* Assurer la **persistance des données** via des volumes pour la base de données et les fichiers WordPress.
* Mettre en place des **utilisateurs sécurisés** dans la base WordPress (un admin dont le nom ne contient pas “admin”).
* Configurer un **domaine local** pointant vers la VM (`login.42.fr`).
* Respecter les bonnes pratiques Docker : **pas de hack pour garder un conteneur actif**, redémarrage automatique des conteneurs, usage d’**environment variables** et Docker secrets pour les mots de passe.

---

## Installation et compilation

1. Cloner le dépôt dans la VM :

```bash
git clone <URL_DU_REPO>
cd inception
```

2. Construire et lancer les conteneurs via le **Makefile** :

```bash
make
```

3. Accéder à votre infrastructure :

* **NGINX** (HTTPS uniquement) : `https://login.42.fr`
* **phpMyAdmin** pour la base : port configuré dans Docker

---

## Contenu technique

* **Dockerfiles personnalisés** pour chaque service (NGINX, WordPress, MariaDB).
* **Volumes persistants** pour la base de données et les fichiers WordPress.
* **Réseau Docker dédié** pour assurer la communication interne entre les conteneurs.
* Conteneurs configurés pour **redémarrer automatiquement** en cas de crash.
* Gestion des **variables d’environnement** pour sécuriser les informations sensibles.

---

## Compétences acquises

* Maîtrise de **Docker et Docker Compose** dans un environnement VM.
* Gestion de la **sécurité** (TLS, utilisateurs, mots de passe via .env).
* Configuration d’un **serveur web complet** avec WordPress et NGINX.
* Expérience en **infrastructure multi-conteneurs et orchestration**.
* Compréhension des concepts avancés de **virtualisation et réseau Docker**.
* Respect strict des **meilleures pratiques Docker** et règles de sécurité.
