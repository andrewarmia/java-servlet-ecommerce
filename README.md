# Java Servlet E-Commerce Platform

A full-stack **Java EE web application** for an online store with separate **admin** and **customer** portals. Built with Servlets, JSP, JDBC, and MySQL for an Advanced Programming course project.

**Author:** Andrew Armia Kamal · Arab Academy for Science, Technology and Maritime Transport (AAST)

---

## Features

- User registration, login, and role-based access (`user` / `admin`)
- Product catalog with shopping cart and checkout flow
- Admin dashboard: user management, item management, order management
- Email utilities for order notifications
- MySQL persistence with DAO pattern (User, Item, Order, Admin)

---

## Tech stack

| Layer | Technology |
|-------|------------|
| Backend | Java Servlets |
| Views | JSP, HTML |
| Database | MySQL (JDBC) |
| Server | Apache Tomcat / Eclipse WTP |
| Build | Eclipse Dynamic Web Project |

---

## Project structure

```
src/main/
├── java/com/newadvancedproject/
│   ├── controller/   # Servlets (Login, Cart, Checkout, Admin, …)
│   ├── dao/          # Data access objects
│   ├── model/        # User, Item, Order, Admin
│   └── util/         # DBConnection, EmailSender
├── resources/
│   ├── database.sql
│   └── db/init.sql
└── webapp/
    ├── admin/        # Admin JSP pages
    ├── user/         # User dashboard
    ├── cart.jsp, checkout.jsp, …
    └── WEB-INF/web.xml
```

---

## Setup

### Prerequisites

- JDK 11+
- MySQL 8+
- Apache Tomcat 9+ (or Eclipse with Web Tools)

### Database

1. Create the database and tables:

```sql
mysql -u root -p < src/main/resources/database.sql
```

2. Update credentials in `DBConnection.java` and `DBUtil.java`:

```java
private static final String URL = "jdbc:mysql://localhost:3310/newadvancedproject?...";
private static final String USER = "root";
private static final String PASSWORD = "YOUR_MYSQL_PASSWORD";
```

### Deploy

1. Import as **Dynamic Web Project** in Eclipse (or export WAR).
2. Add MySQL Connector/J to `WEB-INF/lib`.
3. Deploy to Tomcat and open `http://localhost:8080/<context>/`.

### Default admin (from seed SQL — change in production)

- Email: `test@example.com`
- Password: see `database.sql` (replace before deploying publicly)

---

## Security notes

This is a **course project**. Passwords are stored in plain text in several paths. For production you would add BCrypt hashing (see commented hints in `AdminDAO.java`), HTTPS, and prepared statements everywhere.

---

## License

Academic coursework — AAST. Use with attribution.
