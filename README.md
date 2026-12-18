# Gelo Koi

An offline-first personal finance tracker for Bangladeshi Taka (৳): accounts, expenses and transfers, debts, shared subscriptions, transport spending and analysis. Data lives in SQLite on the phone; an optional self-hosted backend syncs it.

I built this after i ended up asking myself "Taka ta gelo koi ashole?" after running out of money by the end of each passing month. It's not much, but it gets the job done. Personally, I didn't need cross device sync at first, so my initial approach was to build it completely offline. Then I thought, why the hell not online as well? Lol. So that's about it.

| Folder                | What it is                                 | Stack                       |
| --------------------- | ------------------------------------------ | --------------------------- |
| [`app/`](app)         | Mobile app (Android first, iOS compatible) | Flutter, Drift, Riverpod    |
| [`backend/`](backend) | Sync and auth API (optional)               | Next.js, Prisma, PostgreSQL |

## Requirements

- Flutter 3.38.4 or newer (Dart 3.13+), with the Android SDK and JDK 17
- Node.js 20.9 or newer
- A PostgreSQL database (local, Neon, Supabase, ...) if you want sync
- macOS with Xcode, only for iOS builds

## 1. Run locally

### Backend

```bash
cd backend
npm ci
cp .env.example .env        # PowerShell: Copy-Item .env.example .env
```

Edit `.env`: set `DATABASE_URL` and two different random JWT secrets. This prints one:

```bash
node -e "console.log(require('crypto').randomBytes(48).toString('base64url'))"
```

Create the tables and start the server:

```bash
npx prisma migrate deploy
npx prisma generate
npm run dev
```

Check it at `http://localhost:3000/api/health`.

### App

```bash
cd app
flutter pub get
flutter run
```

The app works without the backend. To sync, open **Settings → Cloud Sync**, enter the server URL and create an account.

| Where the app runs      | Server URL                                                                                   |
| ----------------------- | -------------------------------------------------------------------------------------------- |
| Android emulator        | `http://10.0.2.2:3000` (default)                                                             |
| Phone on the same Wi-Fi | `http://<your computer's LAN IP>:3000`, with the server started by `npx next dev -H 0.0.0.0` |
| Deployed backend        | `https://<your domain>`                                                                      |

## 2. Deploy the backend

### Option A: Vercel

1. Create a PostgreSQL database and copy its connection string. If your provider offers pooled and direct strings, use the direct one for migrations.
2. From your computer, create the tables:
   ```bash
   cd backend
   npm ci
   DATABASE_URL="<direct connection string>" npx prisma migrate deploy
   ```
   PowerShell:
   ```powershell
   $env:DATABASE_URL="<direct connection string>"; npx prisma migrate deploy
   ```
3. In Vercel, import the repository and set **Root Directory** to `backend`. The framework preset is Next.js and the default build command is correct.
4. Add the environment variables `DATABASE_URL`, `JWT_ACCESS_SECRET`, `JWT_REFRESH_SECRET`, and optionally `JWT_ACCESS_TTL` and `JWT_REFRESH_TTL_DAYS`.
5. Deploy, then open `https://<your domain>/api/health`.

### Option B: your own server

Put the same variables in `backend/.env`, then:

```bash
cd backend
npm ci
npx prisma migrate deploy
npm run build
npm start                   # listens on port 3000
```

Keep it running with a process manager (systemd, pm2) behind a reverse proxy that provides HTTPS (Caddy, nginx).

### Upgrading

Run `npx prisma migrate deploy` against the production database before deploying code that changes the schema. If a breaking API change is introduced, bump `CURRENT_API_VERSION` in `backend/src/lib/api-version.ts` and `AppConstants.apiVersion` in `app/lib/core/constants/app_constants.dart` (the backend supports the current version and the previous one).

## 3. Build the app for release

### Android

The project signs release builds with the debug key, which is fine for trying it out but not for distribution. To sign with your own key:

1. Create a keystore **outside the repository**:
   ```bash
   keytool -genkey -v -keystore /path/to/gelo-koi.jks -keyalg RSA -keysize 2048 -validity 10000 -alias gelokoi
   ```
2. Create `app/android/key.properties` (already git-ignored):
   ```properties
   storeFile=/path/to/gelo-koi.jks
   storePassword=...
   keyAlias=gelokoi
   keyPassword=...
   ```
3. Edit `app/android/app/build.gradle.kts` as described in Flutter's [Android deployment guide](https://docs.flutter.dev/deployment/android#sign-the-app) so the `release` build type uses that key.
4. Change `applicationId` in the same file if you publish your own copy.

Then build:

```bash
cd app
flutter build apk --release        # sideloading
flutter build appbundle --release  # Google Play
```

### iOS

Open `app/ios/Runner.xcworkspace` in Xcode, choose your signing team and bundle identifier, then run `flutter build ipa`.

## Security notes before going public-facing

- **Anyone who can reach the server can register an account.** There is no invite system or rate limiting. Restrict access at your host or proxy if the server is only for you.
- **Use HTTPS.** The Android manifest allows plain HTTP (`usesCleartextTraffic="true"`) for local development. Set it to `false` for a production build.
- **CORS allows any origin.** Auth uses bearer tokens, not cookies; narrow it in `backend/src/lib/json.ts` if you add a web client.
- **Never commit** `.env`, keystores or `key.properties`.

## Tests

```bash
cd app
flutter test
```
