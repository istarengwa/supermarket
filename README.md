# Supermarket

Boutique Rails mobile-first reconstruite à partir de `docs/maquette.html`.

## Stack

- Rails 8.1
- Devise pour l'authentification
- Stripe Checkout pour le paiement
- PWA via le manifeste et le service worker Rails

## Démarrage

```bash
bundle install
bin/rails db:migrate db:seed
bin/dev
```

## Variables utiles

```bash
APP_HOST=localhost
APP_PORT=3000
APP_PROTOCOL=http
STRIPE_SECRET_KEY=sk_test_xxx
ADMIN_EMAIL=admin@verdant.test
ADMIN_PASSWORD=password123
```

Sans `STRIPE_SECRET_KEY`, le checkout reste visible mais désactivé.

## Données de seed

Les seeds créent :

- le catalogue Verdant Market issu de la maquette
- un administrateur avec `is_admin = true`

## Vérification rapide

```bash
bin/rails test
bin/rails routes | rg 'checkout|cart_items|admin'
```
