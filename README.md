# House Rental Management System

A Spring Boot + MyBatis-Plus + MySQL backend with a Layui-based web administration frontend for managing houses, landlords, tenants, contracts, repairs, notices, and rental records.

## Features

- House, landlord, tenant, contract, rental, repair, and notice management
- Login and role-oriented administration pages
- MySQL persistence through MyBatis-Plus
- REST-style endpoints consumed by the web frontend
- UML diagrams and a schema-only SQL initialization script

## Repository layout

- `backend/` Spring Boot backend
- `frontend/` static web administration frontend
- `database/rent2.sql` schema-only MySQL initialization script
- `UML_*` and `URL_methods/` design and API materials

## Requirements

- Java 8+
- Maven 3.6+ or the included Maven Wrapper
- MySQL 8.0+
- A modern browser

## Quick start

1. Create a MySQL database named `rent`.
2. Run `database/rent2.sql` to create the tables. The public script intentionally contains no personal sample records.
3. Review `backend/src/main/resources/application-example.properties` and set the environment variables listed below. The committed `application.properties` contains no password.
4. Start the backend from `backend/`.

```bash
cd backend
./mvnw spring-boot:run
```

On Windows use `mvnw.cmd spring-boot:run`.

5. Open `frontend/index.html` from a static web server. Set `frontend/js/config.js` to the backend URL if the backend is not running at `http://localhost:8888/`.

## Configuration

The backend reads these environment variables. Defaults are safe for local development, but a real database password must be supplied locally.

- `SERVER_PORT`
- `DB_URL`
- `DB_USERNAME`
- `DB_PASSWORD`
- `SQL_LOG_LEVEL`

Never commit passwords, production connection strings, or personal data.

## Data and privacy

The published SQL file contains schema only. Any local demo data should be synthetic and must not contain real names, phone numbers, identity numbers, addresses, or credentials.

## Third-party components

The frontend bundles Layui Mini, Layui, jQuery, ECharts, Font Awesome, and other browser libraries. See `THIRD_PARTY_NOTICES.md` and retain the upstream license files when redistributing them.

## License

The project license has not been selected yet. Choose and add a license before making the repository public.


