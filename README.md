# Devlog

A small blog with image and video posts, used as the one app of the Rails + React + Django learning plan.
Each phase adds features to the same domain: Hotwire first, then a React frontend on a Rails API, then a Django port.

## What is already here

- Rails 8.1, SQLite, Propshaft, import maps, Solid Queue/Cache/Cable
- Built-in Rails 8 authentication (sessions, password reset)
- Posts with a status (`draft`, `published`, `archived`), tags, comments and likes
- Active Storage cover image and video per post, with direct uploads and content-type and size checks
- Plain server-rendered HTML with no Turbo Frames, Streams or Stimulus yet. Adding those is Phase 1
- Seed data: 3 users, 20 posts (17 published), 14 tags, comments, likes, and one post with a cover and a video
- Model and controller tests (`bin/rails test`)

## Setup

Requires Ruby 3.3+, SQLite, and for media previews libvips and ffmpeg
(`brew install vips ffmpeg` or `apt install libvips42 ffmpeg`).

```sh
bundle install
bin/rails db:prepare   # creates, migrates and seeds
bin/dev                # http://localhost:3000
```

Sign in as `ana@example.com`, `luis@example.com` or `marta@example.com`, password `password`.
`bin/rails db:reset` starts over.

## Roadmap by phase

| Phase | Features to add | Concepts they practice |
| --- | --- | --- |
| 0. JavaScript | `GET /posts.json`, then fetch and render the list with plain JS | fetch, async/await, array methods, DOM |
| 1. Hotwire | Inline post and comment editing; live comments and like counts; tag filter without reload; upload progress bar; character counter | Turbo Frames, Turbo Streams + broadcasts, Stimulus, system tests |
| 2. React | `/api/v1` JSON API; Vite + React + TypeScript SPA (or Inertia); post list with infinite scroll; editor with upload progress; optimistic likes | TanStack Query, React Router, CSRF/session auth, Vitest + RTL |
| 3. Django | Same models in Django; DRF API for the React app; HTMX frontend for comments and likes | Django ORM, DRF serializers and viewsets, django-htmx, pytest-django |

Keep video to upload and `<video>` playback. Transcoding and streaming are out of scope for the plan.

## Data model

```
User 1─* Post 1─* Comment *─1 User
          │ 1─* Like *─1 User
          │ *─* Tag (through Tagging)
          ├─ cover (Active Storage, image)
          └─ video (Active Storage, MP4/WebM/MOV, < 200 MB)
```
