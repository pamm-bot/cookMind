# CookMind

[![CI](https://github.com/pamm-bot/cookMind/actions/workflows/ci.yml/badge.svg)](https://github.com/pamm-bot/cookMind/actions/workflows/ci.yml)

**English** · [Français](README.fr.md)

An AI recipe assistant: tell it what's in your kitchen and any dietary
preferences, and it suggests recipes you can cook right now — through a chat
interface that streams the answer in as it's written.

**Live demo:** https://cook-mind-606d5c57cefd.herokuapp.com/

> Le Wagon final group project, built by a team of three. Roles were shared;
> I did most of the build (chat flow, AI integration, profiles) alongside
> [@farzana2325](https://github.com/farzana2325) and Lilian Sejean.

## Screenshots

| Landing page | Recipe chat |
|---|---|
| [![Landing page: what's in your fridge, and the three steps](docs/screenshots/home.png)](docs/screenshots/home.png) | [![A chat where the assistant replies with a formatted recipe](docs/screenshots/chat.png)](docs/screenshots/chat.png) |

## How it works

1. **Sign up** and fill in your profile — the ingredients you have on hand
   (stored as a list) and any dietary preferences (vegetarian, no nuts, …).
2. **Start a chat.** The app builds a prompt from your profile and asks an LLM
   for recipe ideas that use what you actually have.
3. **The reply streams in** via Turbo Streams — no page reload — and you can
   keep the conversation going to refine the suggestion.
4. **Save** the recipes you like to your account.

## Stack

- Ruby on Rails 8.1, PostgreSQL
- [Devise](https://github.com/heartcombo/devise) for authentication
- Hotwire (Turbo + Stimulus) — the chat updates in place with Turbo Streams
- Bootstrap 5, simple_form
- [`ruby_llm`](https://github.com/crmne/ruby_llm) talking to `gpt-4o-mini`
  through the GitHub Models inference endpoint
- Deployed on Heroku

## Setup

```bash
bundle install
rails db:create db:migrate
rails server
```

The AI calls need a token with access to GitHub Models, read from
`ENV["GITHUB_TOKEN"]` (see `config/initializers/ruby_llm.rb`). Without it the
rest of the app still runs; only recipe generation is disabled.

## Tests

```bash
bin/rails test        # model and controller tests
bundle exec rubocop   # style
```

Both run on every push and pull request via GitHub Actions. The model tests
cover the associations, the recipe validations, and the per-chat limit of
10 user messages.

## Notes

This was a two-week project at the end of the bootcamp, so it's a working
prototype rather than a polished product — the focus was getting an end-to-end
AI feature (profile → prompt → streamed chat → saved recipe) running and
deployed as a team.
