# Badminton League

A web app to manage a badminton league: add players, record and edit match results, and view a leaderboard. Each user has their own players and matches (multi-tenant). Built with Ruby on Rails and Devise.

## Tech stack

- **Backend:** Ruby on Rails 8, SQLite
- **Auth:** Devise (sign up / sign in / sign out)
- **Frontend:** ERB, CSS (Plus Jakarta Sans), no JS framework

## Requirements

- Ruby (see `.ruby-version`)
- Bundler

## Setup

```bash
cd badminton
bundle install
bin/rails db:migrate
```

## Run

```bash
bin/rails server
```

Then open **http://localhost:3000**

## Authentication

- **Sign up:** `/users/sign_up` — create account (email + password)
- **Sign in:** `/users/sign_in` — log in
- **Sign out:** use "Sign out" in the navbar when logged in

All league pages require a signed-in user. Data (players, matches, leaderboard) is scoped to the current user.

## Features

- **Players:** Add and remove players; list all your players.
- **Matches:** Record match result (winner & loser); view match history; open a match (show); edit or delete a match.
- **Leaderboard:** Wins and losses per player; ranking by most wins.

## Main routes

| Path | Description |
|------|-------------|
| `/` | Leaderboard (home) |
| `/leaderboard` | Leaderboard |
| `/players` | List players, add new |
| `/players/new` | Add player form |
| `/matches` | Match history (list) |
| `/matches/new` | Record new match |
| `/matches/:id` | Match detail (winner vs loser) |
| `/matches/:id/edit` | Edit match result |
| `/users/sign_in` | Sign in |
| `/users/sign_up` | Sign up |

## Project structure (high level)

- **Models:** `User` (Devise), `Player` (belongs to user), `Match` (belongs to user, winner, loser)
- **Controllers:** `LeagueController` (auth), `LeaderboardController`, `PlayersController`, `MatchesController`
- **I18n:** `config/locales/en.yml` — flash messages, validations, and UI copy
- **Assets:** `app/assets/stylesheets/application.css` — layout, cards, forms, tables
