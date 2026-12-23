# Super Bowl Squares

Rails application for creating and playing Super Bowl squares games.

## Local development

The project uses Ruby 4.0.7 and Node 23.11.0 through Mise. PostgreSQL and Redis
are required locally.

```sh
mise install
bin/setup
bin/dev
```

Run the test suite with:

```sh
bundle exec rspec
```

## Google sign-in

Email/password signup remains available. To enable Google sign-in locally or in
production, create a Google OAuth web application and set these environment
variables, or add the same values to Rails credentials under `google` (the app
also accepts `google_auth`):

```sh
GOOGLE_CLIENT_ID=your-client-id
GOOGLE_CLIENT_SECRET=your-client-secret
```

Register these authorized redirect URIs with Google:

```text
http://localhost:3000/users/auth/google_oauth2/callback
https://your-production-host/users/auth/google_oauth2/callback
```

Google accounts must return a verified email address. If that email already has
an account in the current season, the Google identity is linked to it; otherwise
a new account is created. Seasonal data resets can continue to remove users and
games between Super Bowl seasons.
