#!/bin/bash
# Pasang landing page ebook RHLC di VPS (Ubuntu) dengan Caddy + HTTPS otomatis
set -e
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y git rsync curl gnupg debian-keyring debian-archive-keyring apt-transport-https ufw
curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/gpg.key' | gpg --batch --yes --dearmor -o /usr/share/keyrings/caddy-stable-archive-keyring.gpg
curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/debian.deb.txt' -o /etc/apt/sources.list.d/caddy-stable.list
apt-get update
apt-get install -y caddy
rm -rf /opt/ebook-landing
git clone --depth 1 https://github.com/ronalhutagalung/ebook-landing /opt/ebook-landing
mkdir -p /var/www/ebook
rsync -a --delete /opt/ebook-landing/site/ /var/www/ebook/
cp /opt/ebook-landing/Caddyfile /etc/caddy/Caddyfile
ufw allow 22/tcp; ufw allow 80/tcp; ufw allow 443/tcp; ufw --force enable
systemctl enable caddy
systemctl restart caddy
cat > /etc/cron.d/ebook-landing <<'C'
*/10 * * * * root cd /opt/ebook-landing && git pull -q && rsync -a --delete site/ /var/www/ebook/ && (cmp -s Caddyfile /etc/caddy/Caddyfile || (cp Caddyfile /etc/caddy/Caddyfile && systemctl reload caddy))
C
echo "SELESAI: https://ebook.ronalhutagalung.id/beranibicara/"
