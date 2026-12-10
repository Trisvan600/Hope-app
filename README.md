# HOPE App

**HOPE App** is a web-based application developed as a four-sprint (eight-week) Scrum project. It provides a centralized platform for user authentication and the management of user, customer, and product information.

## Live Application

Access the deployed HOPE App here:

[HOPE App – Live Website](https://rainbow-souffle-f53ffa.netlify.app)

## Project Overview

The project focuses on developing a web application that integrates authentication, user management, customer records, product information, and database services.

The application uses React for its frontend and Supabase for authentication and backend services, with PostgreSQL as its database.

## Key Features

The repository includes the following application features and components:

- **User Authentication** – Login, registration, password recovery, and password updating.
- **Protected Routes** – Restricts access to application pages based on authentication status.
- **User Management** – User administration, pending approvals, and user rights management.
- **Customer Management** – Customer records, customer forms, and customer search.
- **Product Management** – Product information and related management components.
- **Price History** – Product price history components and supporting database functionality.

*Note: The features listed reflect the available application source code and database components. Their presence does not necessarily indicate that every workflow has been fully tested.*

## Technology Stack

| Technology | Purpose |
|---|---|
| React | Frontend user interface |
| JavaScript | Application functionality |
| Vite | Development server and build tool |
| React Router | Application routing |
| Supabase | Authentication and backend services |
| PostgreSQL | Database management |
| Git and GitHub | Version control and collaboration |

## Getting Started

### Prerequisites

Before running the application, make sure you have:

- Node.js and npm installed
- Git installed
- Access to the project's Supabase configuration

### 1. Clone the Repository

```bash
git clone https://github.com/Trisvan600/Hope-app.git
cd Hope-app
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Configure Environment Variables

Create a `.env` file in the project's root directory and add the following:

```env
VITE_SUPABASE_URL=your_supabase_project_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
```

Obtain the required configuration from the team's authorized Supabase project settings.

**Important:** Never commit private credentials, database passwords, service-role keys, or `.env` files to the repository.

### 4. Run the Development Server

```bash
npm run dev
```

Open the local URL displayed in your terminal to access the application.

### 5. Available Scripts

| Command | Description |
|---|---|
| `npm run dev` | Starts the development server |
| `npm run build` | Builds the application for production |
| `npm run lint` | Runs ESLint checks |
| `npm run preview` | Previews the production build |

## Project Structure

```text
HOPE-App/
├── public/                 # Public assets
├── src/
│   ├── components/         # Shared application components
│   ├── context/            # Authentication context
│   ├── lib/                # Supabase and permission utilities
│   ├── modules/
│   │   ├── customers/      # Customer management
│   │   ├── products/       # Product management
│   │   └── users/          # User management
│   ├── pages/              # Application pages
│   ├── App.jsx             # Main application routing
│   └── Sprint2Routes.jsx   # Protected application routes
├── database/
│   ├── migrations/         # SQL database migrations
│   ├── scripts/            # Database utility scripts
│   └── README.md           # Database setup documentation
├── docs/                   # Project documentation
├── testing/                # Testing documentation
├── package.json            # Project dependencies and scripts
└── README.md               # Project documentation
```

## Team Members and Responsibilities

| Role | Member |
|---|---|
| Scrum Master | Tristan |
| Developer | Prince |
| Database Administrator | Miguel |
| Tester | Ariah |
| UI/UX Designer | Jairah |

## Development Workflow

The team follows a Scrum-based development process throughout four sprints.

- Each task is tracked using its assigned Task ID.
- Each development task is submitted through a pull request (PR).
- Pull request titles begin with the corresponding Task ID.
- Each PR requires at least one teammate review before merging.
- Direct pushes to the `main` branch are avoided.
- Task progress and sprint status are tracked through the team's Google Sheet.
- Relevant implementation changes and testing evidence are maintained in the repository.

## Repository Guidelines

- Never commit passwords, private credentials, or `.env` files.
- Use `.env.example` as a configuration template without including private secrets.
- Keep database migrations organized and coordinate database changes with the Database Administrator.
- Document implementation changes and provide relevant testing evidence through pull requests.
- Follow the team's review and collaboration process before merging changes into `main`.

## Project Repository

[GitHub – Trisvan600/Hope-app](https://github.com/Trisvan600/Hope-app)
