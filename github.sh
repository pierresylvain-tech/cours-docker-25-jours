cat << 'EOF' > init-repo.sh
#!/usr/bin/env bash
set -e

REPO="cours-docker-25-jours"
mkdir -p "$REPO"
cd "$REPO"

# Fichier .gitignore
cat << 'GIT' > .gitignore
.env
node_modules/
*.log
.DS_Store
GIT

# Dossier ressources bonus
mkdir -p resources

# Liste des 25 dossiers
DAYS=(
  "day-01-premiers-conteneurs"
  "day-02-gerer-conteneurs-nginx"
  "day-03-deployer-sur-vps"
  "day-04-fichiers-et-volumes"
  "day-05-domaine-et-https-caddy"
  "day-06-creer-images-dockerfile"
  "day-07-registry-ghcr-dockerhub"
  "day-08-bases-git-github"
  "day-09-deploiement-auto-cicd"
  "day-10-dockerfile-production"
  "day-11-reseau-linux-securite-vps"
  "day-12-projet-fullstack-setup"
  "day-13-projet-fullstack-deploy"
  "day-14-volumes-et-persistance"
  "day-15-reseaux-docker"
  "day-16-docker-compose"
  "day-17-nodejs-caddy-resilient"
  "day-18-wordpress-php-compose"
  "day-19-securite-et-backups"
  "day-20-monitoring-et-logs"
  "day-21-quiz-docker"
  "day-22-intro-kubernetes-local"
  "day-23-kubernetes-sur-vps-k3s"
  "day-24-ingress-et-load-balancer"
  "day-25-projet-final-wordpress-k3s"
)

for day in "${DAYS[@]}"; do
  mkdir -p "$day"
  cat << MD > "$day/README.md"
# $day

Contenu et commandes du module **$day**.
MD
done

# Sous-dossiers spécifiques
mkdir -p day-04-fichiers-et-volumes/html
mkdir -p day-09-deploiement-auto-cicd/.github/workflows
mkdir -p day-12-projet-fullstack-setup/{frontend,backend}
mkdir -p day-25-projet-final-wordpress-k3s/manifests

# Fichiers vides de base prêts à remplir
touch \
  day-02-gerer-conteneurs-nginx/install-docker.sh \
  day-04-fichiers-et-volumes/html/index.html \
  day-05-domaine-et-https-caddy/Caddyfile \
  day-06-creer-images-dockerfile/{Dockerfile,.dockerignore} \
  day-09-deploiement-auto-cicd/.github/workflows/deploy.yml \
  day-10-dockerfile-production/Dockerfile.prod \
  day-13-projet-fullstack-deploy/Caddyfile \
  day-16-docker-compose/{compose.yaml,.env.example} \
  day-17-nodejs-caddy-resilient/{compose.yaml,Caddyfile} \
  day-18-wordpress-php-compose/{compose.yaml,.env.example} \
  day-19-securite-et-backups/backup-volumes.sh \
  day-24-ingress-et-load-balancer/ingress.yaml \
  day-25-projet-final-wordpress-k3s/manifests/{01-namespace.yaml,02-storage-pvc.yaml,03-database.yaml,04-wordpress.yaml,05-ingress.yaml}

# README racine
cat << 'ROOT' > README.md
# 🐳 Cours Docker en 25 Jours — Construire, Publier et Déployer

Dépôt officiel du cours **Maîtriser Docker en 25 jours** par **Pierre Sylvain Tech**.

## 📅 Programme
- **Semaine 1 (Days 1–5)** : Fondations & premiers déploiements *(gratuit sur YouTube)*
- **Semaine 2 (Days 6–10)** : `Dockerfile`, Registry (GHCR), Git & CI/CD
- **Semaine 3 (Days 11–15)** : Réseau Linux, projet fullstack (React/Node/MongoDB) & volumes
- **Semaine 4 (Days 16–20)** : Docker Compose, Caddy, sécurité, backups & monitoring
- **Semaine 5 (Days 21–25)** : Quiz Docker, Kubernetes (`k3s`) & projet final WordPress

## 🔗 Liens utiles
- YouTube : https://www.youtube.com/@pierresylvain-tech
- Soutenir / Accès complet : https://coffee.pierresylvain-tech.fr
ROOT

echo "✅ Structure créée dans ./$REPO"
EOF
