# Glasscast - Minimal Weather App

Glasscast is a premium, minimal weather application built for iOS using SwiftUI and the iOS 26 Liquid Glass design language. It combines beautiful aesthetics with AI-powered development and modern cloud infrastructure.

## 📱 Features
- **Auth Screen**: Secure sign-up/login via Supabase.
- **Home Screen**: Current weather for selected city with 5-day forecast.
- **City Search**: Search for cities and save them to your account.
- **Settings**: Toggle between Celsius and Fahrenheit, and sign out.
- **Liquid Glass UI**: Stunning glass-morphism implementation with blur, light effects, and depth.

## 🛠 Tech Stack
- **Framework**: SwiftUI (iOS 26+)
- **Backend**: Supabase (Auth & Database)
- **API**: OpenWeather API
- **Architecture**: MVVM (Model-View-ViewModel)
- **AI Tooling**: Claude Code / Cursor

## 🚀 Setup Instructions

### 1. Prerequisites
- Xcode 17+ (for iOS 26 support)
- A Supabase account and project
- An OpenWeather API key

### 2. Configuration
Create a `Config.xcconfig` file in the project root (if not already present) and add your environment variables:

```ini
WEATHER_API_KEY = YOUR_OPENWEATHER_API_KEY
SUPABASE_URL = YOUR_SUPABASE_PROJECT_URL
SUPABASE_ANON_KEY = YOUR_SUPABASE_ANON_KEY
```

### 3. Supabase Setup
#### Database Table
Create a `favorite_cities` table with the following structure:
```sql
create table public.favorite_cities (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users(id) not null,
  city_name text not null,
  lat double precision not null,
  lon double precision not null,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);
```

#### Row Level Security (RLS)
Enable RLS on the `favorite_cities` table and add a policy to allow users to manage their own data:
```sql
-- Allow users to select their own favorites
create policy "Users can see their own favorites."
  on favorite_cities for select
  using ( auth.uid() = user_id );

-- Allow users to insert their own favorites
create policy "Users can insert their own favorites."
  on favorite_cities for insert
  with check ( auth.uid() = user_id );

-- Allow users to delete their own favorites
create policy "Users can delete their own favorites."
  on favorite_cities for delete
  using ( auth.uid() = user_id );
```

## 🎨 Design
The app follows the **iOS 26 Liquid Glass** design aesthetic.
**Design Reference**: [Google Stitch Project](https://stitch.withgoogle.com/projects/5637580031680798885)

## 🤖 AI-First Development
This project was built using an AI-first workflow with **Claude Code** and **Cursor**.
- **Context File**: See `CLAUDE.md` for AI context and guidelines.
- **Workflow**: Systematic prompting was used for architecture design, boilerplate generation, and complex UI refinements.

## 📄 License
This project is part of a developer assignment and is intended for evaluation purposes.
