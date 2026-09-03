# CookMind

[![CI](https://github.com/pamm-bot/cookMind/actions/workflows/ci.yml/badge.svg)](https://github.com/pamm-bot/cookMind/actions/workflows/ci.yml)

[English](README.md) · **Français**

Un assistant de recettes basé sur l'IA : on lui dit ce qu'on a dans sa cuisine
et ses préférences alimentaires, et il propose des recettes réalisables tout de
suite — dans une interface de chat où la réponse s'affiche au fil de l'écriture.

**Démo en ligne :** https://cook-mind-606d5c57cefd.herokuapp.com/

> Projet de fin de bootcamp Le Wagon, réalisé en équipe de trois. Les rôles
> étaient partagés ; j'ai fait l'essentiel du développement (flux de chat,
> intégration de l'IA, profils) aux côtés de
> [@farzana2325](https://github.com/farzana2325) et de Lilian Sejean.

## Captures d'écran

| Page d'accueil | Chat de recettes |
|---|---|
| [![Page d'accueil : ce qu'il y a dans le frigo, et les trois étapes](docs/screenshots/home.png)](docs/screenshots/home.png) | [![Un chat où l'assistant répond avec une recette formatée](docs/screenshots/chat.png)](docs/screenshots/chat.png) |

## Comment ça marche

1. **Inscription** et remplissage du profil — les ingrédients dont on dispose
   (stockés sous forme de liste) et les préférences alimentaires (végétarien,
   sans fruits à coque, …).
2. **Ouverture d'un chat.** L'application construit un prompt à partir du profil
   et demande à un LLM des idées de recettes qui utilisent ce qu'on a vraiment.
3. **La réponse s'affiche en continu** via Turbo Streams — sans rechargement —
   et on peut poursuivre la conversation pour affiner la suggestion.
4. **Enregistrement** des recettes qu'on aime sur son compte.

## Stack

- Ruby on Rails 8.1, PostgreSQL
- [Devise](https://github.com/heartcombo/devise) pour l'authentification
- Hotwire (Turbo + Stimulus) — le chat se met à jour sur place avec Turbo Streams
- Bootstrap 5, simple_form
- [`ruby_llm`](https://github.com/crmne/ruby_llm) qui dialogue avec `gpt-4o-mini`
  via l'endpoint d'inférence GitHub Models
- Déployé sur Heroku

## Installation

```bash
bundle install
rails db:create db:migrate
rails server
```

Les appels à l'IA demandent un token ayant accès à GitHub Models, lu depuis
`ENV["GITHUB_TOKEN"]` (voir `config/initializers/ruby_llm.rb`). Sans lui, le
reste de l'application fonctionne ; seule la génération de recettes est
désactivée.

## Tests

```bash
bin/rails test        # tests des modèles et contrôleurs
bundle exec rubocop   # style
```

Les deux s'exécutent à chaque push et pull request via GitHub Actions. Les
tests de modèles couvrent les associations, les validations de recette et la
limite de 10 messages utilisateur par chat.

## Remarques

C'était un projet de deux semaines en fin de bootcamp : c'est donc un prototype
fonctionnel plutôt qu'un produit fini — l'objectif était de faire tourner et de
déployer, en équipe, une fonctionnalité IA de bout en bout (profil → prompt →
chat en streaming → recette enregistrée).
