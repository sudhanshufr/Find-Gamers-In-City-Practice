# CityGamers — Product Requirements
(Small Clone of GamersNearby (gamers-nearby.vercel.app))

## 1. Product Overview

CityGamers is an social networking platform designed to help PC gamers discover and connect with other gamers in their city.

Users can create gaming profiles, showcase the games they play, discover like-minded gamers, send friend requests, and communicate through direct messages.

The primary goal is to make finding gaming friends and building local gaming connections easier.

## 2. Target Audience

- Adults aged 18 and above.
- PC gamers looking for gaming friends.
- Gamers interested in finding people who play similar games.
- Players looking for teammates, casual gaming partners, or competitive teammates.

## 3. Core Features

### 3.1 Authentication

- User registration and login.
- Secure password storage.
- Logout and protected user sessions.
- Only users aged 18 or above can register.

### 3.2 User Profiles

Every user has a customizable gaming profile containing:

- Username and profile picture.
- Age and city.
- Bio.
- Selected games.
- Gaming Preferences.

Users can view other gamers' profiles.

### 3.3 Game Management

- Browse and select games from the platform's game catalogue.
- Select up to 10 games on a profile. (In MVP, There will be only 5 games : Valorant, Apex Legends, CS:GO, Among Us, Rust)
- Users can select gaming preferences to describe the types of games they enjoy, such as FPS & Battle Royale, Single-Player & Story, and Casual, Cozy & Party.
- Display gaming preferences.
- Users can mark up to 3 selected games as their favourite games.
- Favourite games should be visually highlighted on their profiles.
- Favourite games can help other users quickly identify shared gaming interests.

### 3.4 Gamer Discovery

Users can discover other gamers through:

- City-based discovery.
- Search by username.
- Filter by games.
- Optional age-range filter.
- Gaming preferences.

Users should be able to find people with similar gaming interests.

### 3.5 Friendships

- Send friend requests.
- Accept or reject incoming requests.
- View received and sent requests.
- View existing friends.
- Remove friends.

### 3.6 Direct Messaging

- Send and receive private messages.
- View conversation history.
- Real-time message delivery.
- Access conversations with connected friends.

### 3.7 Notifications

Users receive notifications for important activities, including:

- Incoming friend requests.
- Accepted friend requests.
- New messages.

Notifications should support read and unread states.

### 3.8 Safety and Moderation

- Block other users.
- Report inappropriate users or behaviour.
- Prevent blocked users from interacting with each other.
- Protect private user information.
- Enforce the 18+ eligibility requirement.

## 4. Core User Journey

1. A user creates an account and logs in.
2. They complete their gaming profile.
3. They select their games and gaming preferences.
4. They explore gamers through the discovery section.
5. They visit interesting profiles.
6. They send friend requests.
7. Once connected, they can communicate through direct messages.
8. They receive notifications about relevant activities.

## 5. Product Scope

CityGamers focuses on social connections between PC gamers.

The platform is not a game launcher, game distribution service, or gaming statistics tracker.

It does not depend on external gaming APIs. Game information and user-selected gaming preferences are managed within the platform.

Game ranks, where supported, are self-reported by users rather than automatically retrieved.

## 6. Product Principles

- Simple and intuitive user experience.
- Reliable and secure authentication.
- Accurate gamer discovery.
- Privacy and user safety.
- Responsive design across desktop, tablet, and mobile.
- Consistent and reliable interactions.

## 7. Definition of Success

The product should allow an adult PC gamer to create a profile, discover relevant gamers, establish friendships, and communicate with them reliably through a single platform.

## 8. Tech Stack

CityGamers is built with the **PERN stack** (PostgreSQL, Express, React, Node.js), using **TypeScript** across both frontend and backend.

### 8.1 Frontend

- **React** with **TypeScript**, bundled with **Vite**.
- **React Router** for client-side routing and protected routes.
- **Tailwind CSS** for responsive styling.
- **TanStack Query (React Query)** for fetching and caching server data.
- **Axios** for API requests.
- **Socket.IO Client** for real-time messaging and notifications.

### 8.2 Backend

- **Node.js** with **Express** and **TypeScript**.
- **PostgreSQL** as the primary database, accessed with raw SQL through **node-postgres (`pg`)**.
- SQL schema and migrations written as versioned `.sql` files (or **node-pg-migrate**).
- **Zod** for request validation.
- **Socket.IO** for real-time direct messages and notifications.

### 8.3 Authentication and Security

- **bcrypt** for password hashing.
- **JWT** stored in **httpOnly cookies** for session handling.
- Auth middleware to protect private routes.
- **CORS** configured for the frontend origin only.
- Server-side enforcement of the 18+ age requirement.

### 8.4 File Storage

- **Cloudinary** (or similar) for profile picture uploads.

### 8.5 Tooling

- **Git and GitHub** for version control.
- **ESLint** and **Prettier** for code quality.
- **dotenv** for environment variables.
- **Postman** or **Thunder Client** for API testing.

### 8.6 Deployment (Planned)

- **Frontend:** Vercel
- **Backend:** Render (or Railway)
- **Database:** Neon (managed PostgreSQL)

## Developer Context

- Solo project, built manually (no copy-paste vibecoding) to become confident in full-stack development, especially backend.
- First project after finishing basic frontend, backend, and PostgreSQL tutorials.
- Goal: a strong resume project for full-stack job applications.
- Stack: PERN + TypeScript, raw SQL with `pg`. AI is used only when stuck.