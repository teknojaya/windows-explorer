# Windows Explorer

A Windows Explorer-like web application built with Vue 3, Express, Prisma, and PostgreSQL.

## Features

* Recursive folder tree rendering
* Unlimited folder nesting
* Expand / Collapse folders
* Folder search
* Direct subfolder display
* File display in the right panel
* REST API

## Tech Stack

### Frontend

* Vue 3
* TypeScript
* Vite

### Backend

* Express
* TypeScript
* Prisma ORM
* PostgreSQL

## Architecture

* Controller Layer
* Service Layer
* Repository Layer

## Folder Structure Model

Folders are stored using a self-referencing relationship using `parent_id`.

Example:

Documents
├── Projects
│   ├── React
│   └── Vue
└── Reports

Downloads

This structure supports unlimited nesting levels.

## API Endpoints

### Get All Folders

GET `/api/v1/folders`

### Get Folder Tree

GET `/api/v1/folders/tree`

### Get Files by Folder

GET `/api/v1/folders/:id/files`

## Testing

### Unit Tests

* Tree building algorithm
* Multiple root folders
* Empty dataset handling
* Deep nesting support

### Integration Tests

* GET /api/v1/folders
* GET /api/v1/folders/tree
* GET /api/v1/folders/:id/files

## Bonus Features Implemented

* Displaying files in the right panel
* Expand / Collapse folders
* Search functionality
* Repository Layer
* Service Layer
* Prisma ORM
* Unit Tests
* Integration Tests
* REST API Versioning (`/api/v1`)

## Scalability Considerations

For large datasets:

* Index on `parent_id`
* Lazy loading children
* Redis cache
* Database connection pooling

## Run Backend

```bash
cd wx-backend
npm install
npm run dev
```

## Run Frontend

```bash
cd wx-frontend
npm install
npm run dev
```
