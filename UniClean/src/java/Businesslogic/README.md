# Business Logic & Inventory Management Module Documentation

## Overview
This module provides comprehensive business logic for inventory management and material issuance with transaction consistency, validation, and reporting capabilities.

## Module Structure

```
Businesslogic/
├── DAO/
│   ├── InventoryDAO.java           # Inventory management and low-stock tracking
│   └── IssuanceBusinessDAO.java     # Issuance processing and reporting
├── Exceptions/
│   ├── InsufficientStockException.java    # Thrown when stock is insufficient
│   └── InvalidQuantityException.java      # Thrown when quantity is invalid
├── Models/
│   ├── InventoryReport.java         # Data model for inventory reports
│   ├── IssuanceHistory.java         # Data model for issuance records
│   ├── MaterialUsageReport.java      # Data model for usage analytics
│   └── LowStockAlert.java           # Data model for low-stock alerts
├── Servlets/
│   ├── IssuanceProcessServlet.java  # Handles material issuance with validation
│   ├── InventoryReportServlet.java  # Generates inventory reports
│   └── IssuanceReportServlet.java   # Generates issuance and usage reports
└── Utils/
    ├── ValidationUtils.java          # Common validation methods
    └── Constants.java                # Application-wide constants
```

## Key Features

### 1. Inventory & Issuance Business Logic

#### InventoryDAO
Provides database operations for inventory management with business rules:

```java
// Get all materials with their stock status
List<InventoryReport> reports = inventoryDAO.getInventoryReport();

// Get only items below reorder level
List<LowStockAlert> lowStockItems = inventoryDAO.getLowStockItems();

// Check and flag specific material if low stock
LowStockAlert alert = inventoryDAO.checkAndFlagLowStock(materialID);

// Get current stock for a material
int currentStock = inventoryDAO.getCurrentStock(materialID);

// Deduct stock with validation (throws exceptions)
inventoryDAO.deductStock(materialID, quantity);

// Check if stock is available
boolean available = inventoryDAO.isStockAvailable(materialID, requestedQuantity);
```

#### IssuanceBusinessDAO
Handles material issuance with transaction consistency:

```java
// Issue stock with full validation and transaction management
boolean success = issuanceDAO.issueStockWithValidation(materialID, cleanerID, quantityIssued);

// Get complete issuance history
List<IssuanceHistory> history = issuanceDAO.getIssuanceHistory();

// Filter history by date range
List<IssuanceHistory> filtered = issuanceDAO.getIssuanceHistoryByDateRange(startDate, endDate);

// Get material usage report
List<MaterialUsageReport> usage = issuanceDAO.getMaterialUsageReport(startDate, endDate);
```

### 2. Transaction Consistency

The issuance process ensures ACID compliance:

```java
public boolean issueStockWithValidation(int materialID, int cleanerID, int quantityIssued) {
    // 1. Validates quantity is positive
    // 2. Checks stock availability
    // 3. Begins transaction (setAutoCommit(false))
    // 4. Deducts stock from Materials table
    // 5. Inserts record into Issuances table
    // 6. Commits transaction (both succeed together)
    // 7. Rolls back on any error (both fail together)
}
```

### 3. Exception Handling

Two custom exceptions for precise error handling:

#### InsufficientStockException
```java
try {
    inventoryDAO.deductStock(materialID, quantity);
} catch (InsufficientStockException e) {
    System.err.println("Available: " + e.getAvailableQuantity());
    System.err.println("Requested: " + e.getRequestedQuantity());
}
```

#### InvalidQuantityException
```java
try {
    inventoryDAO.deductStock(materialID, -5); // Invalid: negative
} catch (InvalidQuantityException e) {
    System.err.println("Error: " + e.getMessage());
    System.err.println("Invalid quantity: " + e.getInvalidQuantity());
}
```

### 4. Reorder Tracking

Automatic flagging of items below reorder level:

```java
// Get all items below reorder level
List<LowStockAlert> alerts = inventoryDAO.getLowStockItems();

// Each alert includes:
// - Current stock quantity
// - Reorder level
// - Quantity needed to reach reorder level
// - Alert level (CRITICAL, HIGH, LOW)
```

## Servlet Integration

### IssuanceProcessServlet
URL Pattern: `/IssuanceProcessServlet`

**Parameters:**
- `action`: "issue" (required)
- `materialID`: Material ID (int, required)
- `cleanerID`: Cleaner ID (int, required)
- `quantityIssued`: Quantity to issue (int, required, positive)

**Response:**
- Success: Forwards to `/issuance/issuanceSuccess.jsp`
- Error: Forwards to `/error.jsp` with `errorMessage` attribute

**Example Usage:**
```html
<form method="post" action="${pageContext.request.contextPath}/IssuanceProcessServlet">
    <input type="hidden" name="action" value="issue">
    <input type="number" name="materialID" required>
    <input type="number" name="cleanerID" required>
    <input type="number" name="quantityIssued" required>
    <button type="submit">Issue Material</button>
</form>
```

### InventoryReportServlet
URL Pattern: `/InventoryReportServlet`

**Parameters:**
- `type`: "inventory" or "lowstock"

**Example Usage:**
```
/InventoryReportServlet?type=inventory    // Full inventory report
/InventoryReportServlet?type=lowstock     // Low stock items only
```

### IssuanceReportServlet
URL Pattern: `/IssuanceReportServlet`

**Parameters:**
- `type`: "history", "usage", "material", or "daterange"
- `startDate`, `endDate`: (for "usage" and "daterange" types, format: YYYY-MM-DD)
- `materialID`: (for "material" type)

**Example Usage:**
```
/IssuanceReportServlet?type=history                              // All issuances
/IssuanceReportServlet?type=usage&startDate=2024-01-01&endDate=2024-01-31  // Usage report
/IssuanceReportServlet?type=daterange&startDate=2024-01-01&endDate=2024-01-31  // Filtered history
```

## JSP Pages

### Reports
- **inventory_report.jsp**: Complete inventory with status
- **lowstock_report.jsp**: Items below reorder level with alerts
- **issuance_history.jsp**: Log of all issuances with filtering
- **material_usage_report.jsp**: Aggregate usage over timeframe

### Fragments
- **low_stock_alerts.jsp**: Reusable dashboard fragment

**Including in Dashboard:**
```jsp
<%-- In your main dashboard JSP --%>
<jsp:include page="/reports/low_stock_alerts.jsp" />
```

### Success & Error Pages
- **issuanceSuccess.jsp**: Success confirmation with next actions
- **error.jsp**: Centralized error display

## Database Schema

The module works with these existing tables:

### Materials Table
```
material_id (PK)
material_name
description
quantity_available    -- Updated by deductStock()
reorder              -- Reorder level threshold
unit
```

### Issuances Table
```
issuance_id (PK)
material_id (FK)
cleaner_id (FK)
quantity_issued
issue_date
```

### Cleaners Table
```
cleaner_id (PK)
first_name
last_name
phone
department
```

## Integration Guide

### Step 1: Basic Material Issuance

```java
@WebServlet("/processIssuance")
public class MyIssuanceServlet extends HttpServlet {
    private IssuanceBusinessDAO dao = new IssuanceBusinessDAO();
    
    protected void doPost(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {
        try {
            int materialID = Integer.parseInt(req.getParameter("materialID"));
            int cleanerID = Integer.parseInt(req.getParameter("cleanerID"));
            int quantity = Integer.parseInt(req.getParameter("quantity"));
            
            dao.issueStockWithValidation(materialID, cleanerID, quantity);
            res.sendRedirect("success.jsp");
        } catch (InsufficientStockException e) {
            req.setAttribute("error", "Not enough stock");
            req.getRequestDispatcher("error.jsp").forward(req, res);
        }
    }
}
```

### Step 2: Display Low Stock Alerts on Dashboard

```jsp
<%-- In dashboard.jsp --%>
<jsp:include page="/reports/low_stock_alerts.jsp" />
```

### Step 3: Generate Reports

```jsp
<%-- In navigation or menu --%>
<a href="${pageContext.request.contextPath}/InventoryReportServlet?type=inventory">
    Inventory Report
</a>
<a href="${pageContext.request.contextPath}/InventoryReportServlet?type=lowstock">
    Low Stock Report
</a>
<a href="${pageContext.request.contextPath}/IssuanceReportServlet?type=history">
    Issuance History
</a>
```

## Error Handling Pattern

All DAOs and Servlets follow this pattern:

```
User Input
    ↓
Validation (InvalidQuantityException)
    ↓
Stock Check (InsufficientStockException)
    ↓
Database Operation (Try-Catch-Rollback)
    ↓
Success/Error Response
```

## Business Rules Enforced

1. **Positive Quantity**: All quantities must be > 0
2. **Stock Availability**: Cannot issue more than available
3. **Transaction Atomicity**: Stock deduction and issuance record inserted together or not at all
4. **Reorder Tracking**: Items automatically flagged when below reorder level
5. **Data Integrity**: All foreign key references validated

## Constants Available

```java
import Businesslogic.Utils.Constants;

Constants.ALERT_LEVEL_CRITICAL     // "CRITICAL"
Constants.ALERT_LEVEL_HIGH         // "HIGH"
Constants.ALERT_LEVEL_LOW          // "LOW"
Constants.STATUS_OUT_OF_STOCK      // "OUT OF STOCK"
Constants.STATUS_LOW_STOCK         // "LOW STOCK"
Constants.ERROR_INSUFFICIENT_STOCK // Error message
// ... and more
```

## Validation Utilities

```java
import Businesslogic.Utils.ValidationUtils;

ValidationUtils.isValidQuantity(5)      // true
ValidationUtils.isValidQuantity(-5)     // false
ValidationUtils.isValidMaterialID(1)    // true
ValidationUtils.isValidDateRange(start, end) // true if valid

String error = ValidationUtils.getQuantityErrorMessage(-5);
String error = ValidationUtils.getIDErrorMessage(0, "Material ID");
```

## Testing Scenarios

### Scenario 1: Successful Issuance
1. User issues 10 units of Material ID 1
2. Check: Material has 15 units (sufficient)
3. Result: 10 units deducted, issuance recorded, success message shown

### Scenario 2: Insufficient Stock
1. User issues 20 units of Material ID 1
2. Check: Material has 15 units (insufficient)
3. Result: InsufficientStockException thrown, error message shown, no changes made

### Scenario 3: Invalid Quantity
1. User tries to issue -5 units
2. Check: Quantity is negative
3. Result: InvalidQuantityException thrown, error message shown

### Scenario 4: Low Stock Alert
1. Material has 5 units, reorder level is 10
2. InventoryDAO.getLowStockItems() called
3. Result: Material included in low stock alerts with "HIGH" level

## Performance Considerations

- **Indexes**: Ensure indexes on `material_id`, `cleaner_id`, and `issue_date` in database
- **Connection Pooling**: Use connection pooling in production
- **Query Optimization**: `getLowStockItems()` is efficient with single query
- **Report Pagination**: Implement pagination for large result sets

## Security Notes

- SQL Injection: All queries use PreparedStatement
- Input Validation: All numeric inputs validated
- Transaction Safety: Automatic rollback on errors
- Error Messages: User-friendly without exposing SQL details

## Troubleshooting

### Issue: InsufficientStockException thrown
**Cause**: Requested quantity exceeds available stock
**Solution**: Check current inventory with `getCurrentStock()`, reduce requested quantity

### Issue: Issuance recorded but stock not deducted
**Cause**: Transaction not committed properly
**Solution**: Ensure connection is not closed before commit, check database logs

### Issue: Low stock alerts not appearing
**Cause**: Query filter condition wrong
**Solution**: Verify reorder levels in database, check `getLowStockItems()` query

### Issue: Date range filter returns no results
**Cause**: Date format incorrect
**Solution**: Use YYYY-MM-DD format, ensure end date ≥ start date

## Support

For issues or questions regarding this Business Logic module, contact Member 3.

---

**Last Updated**: 2024
**Version**: 1.0
**Status**: Production Ready
