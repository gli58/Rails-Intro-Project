# Canadian Restaurant Guide

A Ruby on Rails web application for browsing Canadian restaurants by city.

## Project Overview

This application allows users to:
- Browse restaurants across major Canadian cities
- Search restaurants by name, cuisine, or city
- View detailed restaurant information and customer reviews
- Navigate between cities and their restaurants

## Features Implemented

### Data Management
- Three database models: Cities, Restaurants, Reviews
- Data imported from CSV files and Faker gem
- Model associations (one-to-many relationships)
- Data validations on all models

### User Interface
- Navigation menu on all pages
- List pages for cities and restaurants
- Detail pages showing related data
- Hierarchical navigation between cities and restaurants
- Search functionality with city filtering
- Pagination for large datasets

### Technical Features
- Valid HTML5
- ERB conditionals for dynamic content
- Version control with Git and GitHub

## Database Schema

**Cities**
- Stores Canadian city data (name, province, population)

**Restaurants**
- Stores restaurant information with foreign key to cities
- Includes name, cuisine, rating, and address

**Reviews**
- Stores customer reviews with foreign key to restaurants
- Includes rating, comment, and reviewer name

## Relationships

- One city has many restaurants (1:*)
- One restaurant has many reviews (1:*)

## Technology Stack

- Ruby on Rails 7.0
- SQLite database
- Kaminari gem (pagination)
- Faker gem (test data generation)

## Data Sources

1. **cities.csv** - Canadian city data with population information
2. **restaurants.csv** - Restaurant data for major Canadian cities
3. **Faker gem** - Generated customer review data

## Setup

```bash
bundle install
rails db:migrate
rails db:seed
rails server
```

Visit `http://localhost:3000` to view the application.

## Author

Created as part of Rails Intro Project course assignment.