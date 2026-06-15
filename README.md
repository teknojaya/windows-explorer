# Windows Explorer

A Windows Explorer-like web application built using Vue 3, Express, Prisma, and PostgreSQL.

## Features

* Recursive folder tree rendering
* Unlimited folder nesting
* Expand / Collapse folders
* Folder search
* Direct subfolder display
* REST API
* Folder selection highlight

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

The backend follows a layered architecture:

* Controller Layer
* Service Layer
* Repository Layer

This separation improves maintainability, scalability, and testability.

## Folder Structure Model

Folders are stored using a self-referencing relationship:

* id
* name
* parent_id

Example:

Documents
├── Projects
│   ├── React
│   └── Vue
└── Reports

Downloads

This approach supports unlimited nesting levels.

## API Endpoints

### Get All Folders

GET `/api/v1/folders`

### Get Folder Tree

GET `/api/v1/folders/tree`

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

## Scalability Considerations

For large-scale deployments:

* Database index on `parent_id`
* Lazy loading child folders
* Redis caching
* Database connection pooling
* Fetch children on demand instead of loading the entire tree

## Screenshot

Add application screenshot here.

## Future Improvements

* File support
* Unit tests
* Integration tests
* E2E tests
* Drag & Drop support
* Context menu actions
