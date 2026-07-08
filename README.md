# Java-Project-University-Cleaning-Inventory-Issuance-System
 This project is designed to simulate the development of a real-world university Cleaning Inventory &amp; Issuance System. Each group must choose ONE implementation tracks to follow. Both tracks have the same functional requirements and business scenario, but differ in the technologies used

## 👥 Group Role Allocation (Web Application)

Member 1: Authentication & Security Lead**
**Responsibilities:**
- Implement **user authentication** (login, registration, logout).
- Handle **session management** with JSP/Servlets.
- Enforce **role-based access control** (Storekeeper vs Supervisor).
- Validate inputs (prevent duplicate usernames/emails, enforce password rules).
- Secure JDBC connections and prevent SQL injection.
- Ensure meaningful error messages and exception handling.

**Deliverables:**
- `LoginServlet`, `RegisterServlet`, `LogoutServlet`.
- Session handling with `HttpSession`.
- Database tables for `users` with constraints.
- Password hashing and validation logic.

**Marks Contribution:**
- **Practical (10 marks)**: Authentication (5), Validation & Exception Handling (5).
- **Presentation (5 marks)**: Explains security design, demonstrates login/logout flow.

---

### **Member 2: Database & CRUD Specialist**
**Responsibilities:**
- Design relational database schema (tables for materials, suppliers, cleaners, issuances).
- Implement **CRUD operations** for all modules:
  - Materials Management
  - Suppliers Management
  - Cleaners Management
  - Stock Issuance Management
- Ensure normalization, constraints, and relationships.
- Integrate JDBC with Servlets for database connectivity.

**Deliverables:**
- SQL schema with relationships (e.g., `materials`, `suppliers`, `cleaners`, `issuances`).
- DAO (Data Access Object) classes for CRUD.
- JSP pages for forms and listings.
- JDBC connection pooling.

**Marks Contribution:**
- **Practical (15 marks)**: Database Design (5), CRUD Functionality (5), Business Logic (5).
- **Presentation (5 marks)**: Explains schema, demonstrates CRUD operations.

---

### **Member 3: Business Logic & Inventory Manager**
**Responsibilities:**
- Implement **inventory rules**:
  - Deduct stock automatically on issuance.
  - Prevent issuing more stock than available.
  - Track reorder levels and low-stock alerts.
- Generate **reports**:
  - Inventory report
  - Low-stock report
  - Issuance history
  - Material usage report
- Ensure transaction consistency.

**Deliverables:**
- `IssuanceServlet` with stock deduction logic.
- Alerts for low-stock items on dashboard.
- Reporting module with JSP tables and filters.
- Business rules enforcement in DAO layer.

**Marks Contribution:**
- **Practical (15 marks)**: Business Logic (5), Reports (5), Validation & Exception Handling (5).
- **Presentation (5 marks)**: Demonstrates issuance workflow, explains business rules.

---

### **Member 4: UI/UX & Presentation Coordinator**
**Responsibilities:**
- Develop **professional, intuitive JSP front-end**:
  - Dashboard with summary statistics (materials, cleaners, low-stock, recent issuances).
  - Consistent navigation and layout (HTML/CSS).
- Ensure responsive design and user-friendly forms.
- Coordinate **group presentation**:
  - Organize demo flow.
  - Assign speaking roles.
  - Ensure confidence and time management.

**Deliverables:**
- Dashboard JSP with charts/tables.
- CSS styling for consistent look.
- Navigation bar and layout templates.
- Presentation slides and demo script.


## 🎯 Final Notes
- Each member has **distinct but interconnected tasks**, ensuring collaboration.
- Use **GitHub** for version control and merging contributions.
- During presentation, each member should **demonstrate their module live** and answer technical questions.
- Innovation (extra features like email notifications, PDF export, or Bootstrap styling) can earn **bonus marks**.

---
