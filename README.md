# Cafeture

[![CI](https://github.com/luminariadev/Cafeture/actions/workflows/ci.yml/badge.svg)](https://github.com/luminariadev/Cafeture/actions/workflows/ci.yml)
[![Ruby](https://img.shields.io/badge/Ruby-3.3.6-CC342D?logo=ruby&logoColor=white)](https://www.ruby-lang.org/)
[![Rails](https://img.shields.io/badge/Rails-8.0.0-D30001?logo=rubyonrails&logoColor=white)](https://rubyonrails.org/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-4169E1?logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A modern, containerized Point of Sale (POS) and inventory management web application built for cafes and food-and-beverage businesses, powered by Ruby on Rails 8, PostgreSQL, Hotwire (Turbo + Stimulus), and Tailwind CSS.

---

## Key Features

- **Multi-Role Authentication**: Granular role-based access control (Admin and Cashier) powered by Devise.
- **Real-Time POS Checkout**: Instant item selection, quantity adjustment, subtotal calculations, and order confirmation.
- **Stock & Inventory Guard**: Atomic database transactions and pessimistic row locking (`Product.lock`) prevent race conditions and negative inventory during simultaneous checkouts.
- **Multiple Payment Channels**: Support for both Cash and dynamic QRIS settlements.
- **Transaction History & Digital Receipts**: Comprehensive ledger with instant receipt preview and date-range filtering.
- **Admin Analytics Dashboard**: Daily transaction counts, gross revenue, category breakdown, and low-stock alerts.
- **Responsive Layout**: Designed for tablets, POS touch screens, and desktop displays.

---

## Tech Stack

| Layer | Technology |
|---|---|
| **Framework** | Ruby on Rails 8.0.0 |
| **Language** | Ruby 3.3.6 |
| **Database** | PostgreSQL 16 |
| **Frontend & Reactivity** | Hotwire (Turbo Drive / Frames + Stimulus), Tailwind CSS |
| **Asset Pipeline** | Propshaft + Importmap |
| **Authentication** | Devise |
| **Containerization** | Docker & Docker Compose |
| **Static Security Audit** | Brakeman |

---

## Project Structure

```text
Cafeture/
├── app/
│   ├── controllers/      # Dashboard, Products, Transactions, and Reports controllers
│   ├── models/           # Category, Product, Transaction, and User models
│   ├── services/         # TransactionService (atomic checkout & inventory logic)
│   ├── views/            # Server-rendered ERB templates styled with Tailwind CSS
│   └── javascript/       # Stimulus controllers for interactive POS behavior
├── config/               # Database, routes, authentication, and environment configs
├── db/                   # Migrations, database schema, and seed datasets
├── test/                 # Minitest test suite for models and services
├── docker-compose.yml    # Multi-container orchestration (Rails app + PostgreSQL)
└── Dockerfile            # Container build specification (Ruby 3.3.6-slim)
```

---

## Getting Started

### Prerequisites

- [Docker](https://docs.docker.com/get-docker/) and [Docker Compose](https://docs.docker.com/compose/)

### Option 1: Running with Docker (Recommended)

1. **Clone the repository:**
   ```bash
   git clone https://github.com/luminariadev/Cafeture.git
   cd Cafeture
   ```

2. **Start the containers:**
   ```bash
   docker compose up --build
   ```
   *The container initializes PostgreSQL, prepares the database migrations, builds Tailwind assets, and boots the Puma server on port 3000.*

3. **Seed initial demo data (new terminal window):**
   ```bash
   docker compose run --rm web ruby bin/rails db:seed
   ```

4. **Access the application:**
   Open [http://localhost:3000](http://localhost:3000) in your browser.

---

### Option 2: Running Locally (Native Ruby)

1. **Install dependencies:**
   ```bash
   bundle install
   ```

2. **Configure environment:**
   Copy the example environment file and adjust your PostgreSQL credentials:
   ```bash
   cp .env.example .env
   ```

3. **Setup database and seed data:**
   ```bash
   bin/rails db:prepare
   bin/rails db:seed
   ```

4. **Compile Tailwind CSS and start server:**
   ```bash
   bin/rails tailwindcss:watch
   # In another terminal:
   bin/rails server
   ```

---

## Default Seed Accounts

After running `db:seed`, log in with the pre-seeded credentials:

| Role | Email | Password | Access Scope |
|---|---|---|---|
| **Admin** | `admin@cafeture.test` | `password` | Full system access (Dashboard, Products, POS, Reports, History) |
| **Cashier** | `cashier@cafeture.test` | `password` | POS checkout, Product directory, Transaction history |

---

## Testing & Quality Assurance

Run the automated test suite and security auditor:

```bash
# Run unit & service tests
bin/rails test

# Run Brakeman security vulnerability scanner
bundle exec brakeman -q
```

---

## Useful Commands

| Task | Command |
|---|---|
| Reset Database & Reseed | `docker compose run --rm web ruby bin/rails db:drop db:create db:migrate db:seed` |
| Rails Console | `docker compose run --rm web ruby bin/rails console` |
| View Container Logs | `docker compose logs -f web` |
| Stop Services | `docker compose down` |

---

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
