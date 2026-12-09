# Rental Apartment

MCA Semester 1 mini project: a Java/JSP-based apartment rental web application.

## Features

- User login and session management
- Apartment listing and management
- Owner and renter dashboards
- Apartment visit requests
- User profile and preference management
- Admin dashboard
- PDF/document viewing for apartment-related files

## Technology

- Java
- JSP / Servlets
- Apache Derby
- Apache NetBeans
- Apache Ant
- GlassFish
- Apache Commons FileUpload / IO

## Local configuration

The project expects the following environment variables:

- `DB_URL`
- `DB_USERNAME`
- `DB_PASSWORD`
- `ADMIN_USER_ID`
- `ADMIN_NAME`
- `UPLOAD_DIR`

See `.env.example` for the expected names and example values.

Do not commit real passwords, credentials, or machine-specific paths.

## Note

The original NetBeans project referenced local dependency JARs from a Windows Downloads folder. Those personal paths were removed before publishing. Configure the required Apache Commons dependencies locally in NetBeans/GlassFish before building if they are not already available in your environment.
