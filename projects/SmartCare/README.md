# SmartCare – Clinic & Lab Management System

## Overview

SmartCare is a learning project based on clinic and diagnostic-centre operations. The work currently focuses on MySQL database setup, table definitions, practice scripts, queries, and learning documentation.

## Objectives

- Practise SQL through a consistent domain project.
- Organize database setup, schema, manipulation, retrieval, and practice scripts.
- Preserve project notes and screenshots as the project develops.
- Prepare clearly separated locations for future frontend, backend, and deployment work.

## Current status

- Database name: `smartcare_db`
- Database system used in the existing SQL scripts: MySQL
- Initial database setup and table scripts are present.
- Some SQL files are empty placeholders retained from the original project.
- Frontend, backend, and deployment folders are scaffolding only. No application stack or implemented application features are claimed.

Use synthetic data only in project examples. Do not add real patient information.

## Structure

```text
projects/SmartCare/
├── backend/       # Scaffolding only; stack not selected
├── database/      # SQL setup, schema, manipulation, retrieval, and practice
├── deployment/    # Scaffolding only
├── docs/          # Project notes, diagrams, requirements, and screenshots
└── frontend/      # Scaffolding only; stack not selected
```

### Database organization

- `database/1_database_setup/` – create and select the database.
- `database/2_table_creation/` – table-definition scripts.
- `database/3_data_manipulation/` – insert, update, and delete scripts.
- `database/4_data_retrieval/` – basic and advanced queries. Differing saved query versions are kept separately.
- `database/5_practice/` – project SQL practice scripts.

The three empty manipulation scripts that have non-empty saved versions are retained under `database/3_data_manipulation/empty_placeholders/`. Other empty SQL placeholders remain in their corresponding categories.

### Documentation

Project learning notes are in `docs/learning/`; screenshots are in `docs/screenshots/`. Requirements, architecture, and diagrams have reserved locations for future work.

## Future development areas

The `frontend/`, `backend/`, and `deployment/` directories are intentionally empty scaffolding. Choose their technologies and implement features only when that work is planned.
