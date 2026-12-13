# Inventory Management App

A Ruby on Rails application for managing inventories, tracking items and integrating external CRM and ticket support workflow.

## Key Features
- **Inventory & Item Management:** Create and organize inventories with structured fields, user ownership and role-based permissions.
- **Salesforce CRM Integration:** Authenticated users can sync their profile to Salesforce (`SalesforceClient`), creating an Account and link Contact via the Salesforce REST API (OAuth 2.0 client credentials).
- **Support Ticket Automation:** Ticket support text_area captures summary, priority, current page URL and inventory data, uploading structured JSON files to Dropbox (`DropboxClient`) to trigger automated admin email notifications via Power Automate.

## Demo

### Salesforce CRM Sync
https://drive.google.com/file/d/1J5iXo-oqscIWb9peDwuPpunbVv595049/view?usp=drive_link

### Support Ticket -> Dropbox -> Power Automate
https://drive.google.com/file/d/1M98ND97P53yArxK4b5kcx_m2kX9T9yAt/view?usp=drive_link


## Tech Stack
- Ruby on Rails / PostgreSQL
- External Integrations: Salesforce REST API, Dropbox Content API, Microsoft Power Automate
- Bootstrap 5

## Environment Variables
```env
SALESFORCE_DOMAIN_URL=https://salesforce.com
SALESFORCE_CLIENT_ID=...
SALESFORCE_CLIENT_SECRET=...
DROPBOX_ACCESS_TOKEN=...
```

## Local Setup
```bash
git clone https://github.com/DeusVult09/inventory-app.git
cd inventory-app
bundle install
bin/rails db:prepare
bin/rails server
```
