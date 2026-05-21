# Photo Gallery — Clever Coding Challenge

A Rails + Hotwire photo gallery application. Authenticated users can browse and like/unlike photos, with like counts updating instantly via Turbo Streams.

## Tech Stack

- Ruby 4.0 / Rails 8.1
- Hotwire (Turbo Streams for likes, no custom JavaScript)
- SQLite3
- `has_secure_password` for authentication

## Setup

```bash
cd photo-gallery
bundle install
rails db:migrate
rails db:seed
rails server
```

Open http://localhost:3000 and sign in with either account:

| Email | Password |
|-------|----------|
| `demo@clever.com` | `password` |
| `davidmunson@example.com` | `password` |

## Implementation Notes

### Authentication
Simple session-based auth using `has_secure_password` (bcrypt). A `before_action :require_sign_in` gate on `PhotosController` and `LikesController` redirects unauthenticated users to `/login`.

### Photo Gallery
10 photos seeded from `photos.csv` (at the repo root) into the database. Each card shows the `src.medium` image, photographer name, a source link (using `links.svg`), and the like button.

### Like Functionality
- `POST /photos/:id/likes` → creates a Like record; responds with a Turbo Stream that replaces the like button in-place
- `DELETE /photos/:id/likes/:id` → destroys the Like; same Turbo Stream response
- The turbo frame wrapping `like_#{photo.id}` on each card is the only DOM target — no polling, no custom fetch, no JavaScript

### Database Design
- `users` — email (unique), password_digest
- `photos` — external_id (unique), url, photographer, photographer_url, src_medium, alt
- `likes` — user_id + photo_id with a unique composite index (one like per user per photo)

### Performance
The gallery page eager-loads `Photo.includes(:likes)` so the like state and count for all 10 photos is resolved in 2 SQL queries rather than N+1.
