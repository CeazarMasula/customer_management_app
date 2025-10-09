# Customer Management App

A simple Ruby on Rails application for managing customer records.

This app was created as part of a Ruby on Rails practical assessment to demonstrate:

- MVC structure and RESTful routing
- Model validations
- CRUD functionality
- Automated testing
- Clean and maintainable Rails code

---

## Features

- Full CRUD operations for customers
- Model validations (presence & phone format)
- Flash messages for feedback
- Faker-generated seed data
- Automated model and controller tests

---

## Tech Stack

- **Ruby:** 3.4.6
- **Rails:** 8.0.3
- **Database:** PostgreSQL
- **Testing:** Minitest
- **Data Seeding:** Faker

---

## Setup

1. **Clone the repo**

   ```bash
   git clone https://github.com/CeazarMasula/customer_management_app.git
   cd customer_management_app
   ```

2. **Install dependencies**

   ```bash
   bundle install
   ```

3. **Setup the database**

   ```bash
   rails db:create db:migrate db:seed
   ```

4. **Run the app**
   ```bash
   bin/rails server
   ```
   Visit: [http://localhost:3000/customers](http://localhost:3000/customers)

---

## Run Tests

```bash
bin/rails test
```

Tests cover:

- Model validations
- Controller CRUD actions

Each test runs on a clean test database.

---

## 📦 Example Customer Fields

| Field      | Type   | Description               |
| ---------- | ------ | ------------------------- |
| first_name | string | Customer’s given name     |
| last_name  | string | Customer’s surname        |
| dob        | date   | Date of birth             |
| phone      | string | Customer’s contact number |
