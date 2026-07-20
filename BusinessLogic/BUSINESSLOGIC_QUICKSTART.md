# Business Logic Module - Quick Start Guide

## 5-Minute Setup

### Step 1: File Locations Confirmed ✓

All files are created in:
```
UniClean/src/java/Businesslogic/         [Java classes]
UniClean/web/reports/                    [JSP reports]
UniClean/web/issuance/                   [Issuance pages]
```

### Step 2: Import the Module in Your Code

```java
// In your servlet or class
import Businesslogic.DAO.InventoryDAO;
import Businesslogic.DAO.IssuanceBusinessDAO;
import Businesslogic.Exceptions.*;
import Businesslogic.Models.*;
import Businesslogic.Utils.*;
```

### Step 3: Use the Servlets

The new servlets are already mapped:

```
POST  /IssuanceProcessServlet              → Process issuance with validation
GET   /InventoryReportServlet              → Show inventory reports
GET   /IssuanceReportServlet               → Show issuance reports
```

### Step 4: Link to Reports in Your UI

```html
<!-- In your navigation or dashboard -->
<a href="/UniClean/InventoryReportServlet?type=inventory">Inventory Report</a>
<a href="/UniClean/InventoryReportServlet?type=lowstock">Low Stock Alert</a>
<a href="/UniClean/IssuanceReportServlet?type=history">Issuance History</a>
```

### Step 5: Include Low Stock Alerts on Dashboard

```jsp
<!-- In your main dashboard.jsp -->
<jsp:include page="/reports/low_stock_alerts.jsp" />
```

## Common Tasks

### Task 1: Handle Material Issuance
```java
IssuanceBusinessDAO dao = new IssuanceBusinessDAO();

try {
    boolean success = dao.issueStockWithValidation(
        materialID,      // int
        cleanerID,       // int
        quantity         // int
    );
    
    if (success) {
        System.out.println("Material issued successfully!");
        // Redirect to success page
    }
} catch (InsufficientStockException e) {
    System.err.println("Error: " + e.getMessage());
    System.err.println("Available: " + e.getAvailableQuantity());
    System.err.println("Requested: " + e.getRequestedQuantity());
    // Show error to user
} catch (InvalidQuantityException e) {
    System.err.println("Invalid quantity: " + e.getMessage());
    // Show error to user
}
```

### Task 2: Check Current Stock
```java
InventoryDAO invDAO = new InventoryDAO();

try {
    int currentStock = invDAO.getCurrentStock(materialID);
    System.out.println("Current stock: " + currentStock);
} catch (SQLException e) {
    System.err.println("Database error: " + e.getMessage());
}
```

### Task 3: Get Low Stock Items
```java
InventoryDAO invDAO = new InventoryDAO();

try {
    List<LowStockAlert> lowStockItems = invDAO.getLowStockItems();
    
    for (LowStockAlert alert : lowStockItems) {
        System.out.println("Material: " + alert.getMaterialName());
        System.out.println("Current: " + alert.getCurrentStock());
        System.out.println("Reorder Level: " + alert.getReorderLevel());
        System.out.println("Alert Level: " + alert.getAlertLevel());
    }
} catch (SQLException e) {
    System.err.println("Database error: " + e.getMessage());
}
```

### Task 4: Get Issuance History
```java
IssuanceBusinessDAO dao = new IssuanceBusinessDAO();

try {
    List<IssuanceHistory> history = dao.getIssuanceHistory();
    
    for (IssuanceHistory record : history) {
        System.out.println(record.getMaterialName() + " issued to " + 
                          record.getCleanerName() + " on " + 
                          record.getIssueDate());
    }
} catch (SQLException e) {
    System.err.println("Database error: " + e.getMessage());
}
```

### Task 5: Generate Usage Report
```java
IssuanceBusinessDAO dao = new IssuanceBusinessDAO();
Date startDate = Date.valueOf("2024-01-01");
Date endDate = Date.valueOf("2024-01-31");

try {
    List<MaterialUsageReport> reports = dao.getMaterialUsageReport(startDate, endDate);
    
    for (MaterialUsageReport report : reports) {
        System.out.println("Material: " + report.getMaterialName());
        System.out.println("Total Used: " + report.getTotalQuantityUsed());
        System.out.println("Average per Issue: " + report.getAverageUsagePerIssue());
    }
} catch (SQLException e) {
    System.err.println("Database error: " + e.getMessage());
}
```

## Business Rules Enforced

✅ **All quantities must be positive integers** (> 0)
✅ **Cannot issue more than available stock**
✅ **Stock deduction and issuance recording happen together or not at all** (transaction)
✅ **Items are automatically flagged when below reorder level**
✅ **All errors are caught and reported to user**

## Error Messages Provided

### InsufficientStockException
```
"Insufficient stock available. Available: X, Requested: Y"
```

### InvalidQuantityException
```
"Invalid quantity: Quantity must be a positive integer"
```

### SQLException
```
"Database error: [specific error message]"
```

## Report URLs Reference

```
Inventory Report:
  /InventoryReportServlet?type=inventory
  
Low Stock Report:
  /InventoryReportServlet?type=lowstock
  
Issuance History:
  /IssuanceReportServlet?type=history
  
Issuance History by Date Range:
  /IssuanceReportServlet?type=daterange&startDate=2024-01-01&endDate=2024-01-31
  
Issuance History by Material:
  /IssuanceReportServlet?type=material&materialID=1
  
Material Usage Report:
  /IssuanceReportServlet?type=usage&startDate=2024-01-01&endDate=2024-01-31
```

## HTML Form Template for Issuance

```html
<form method="post" action="${pageContext.request.contextPath}/IssuanceProcessServlet">
    <input type="hidden" name="action" value="issue">
    
    <label>Material ID:</label>
    <input type="number" name="materialID" required min="1">
    
    <label>Cleaner ID:</label>
    <input type="number" name="cleanerID" required min="1">
    
    <label>Quantity to Issue:</label>
    <input type="number" name="quantityIssued" required min="1">
    
    <button type="submit">Issue Material</button>
</form>
```

## Integration with Existing Code

### No Modifications Required
✅ All existing code remains unchanged
✅ New classes don't conflict with old classes
✅ New servlets have different URL patterns
✅ Existing DAOs and Controllers still work

### Add New Features Only
✅ Use IssuanceBusinessDAO for new issuance logic
✅ Use InventoryDAO for inventory checks
✅ Use existing Model classes alongside new ones
✅ Keep error handling consistent

## Performance Tips

1. **Use InventoryDAO.isStockAvailable()** before attempting issuance
2. **Cache getLowStockItems()** results for dashboard (refresh every 5 mins)
3. **Use date-filtered reports** instead of loading all history
4. **Index the database** on `material_id`, `cleaner_id`, `issue_date`

## Testing Checklist

- [ ] Create a test material with 100 units, reorder level 20
- [ ] Test issuing 30 units → Success
- [ ] Test issuing 200 units → InsufficientStockException
- [ ] Test issuing 0 units → InvalidQuantityException
- [ ] Test issuing -5 units → InvalidQuantityException
- [ ] Verify stock was deducted after successful issuance
- [ ] Verify issuance was recorded in history
- [ ] View low stock alerts when stock < reorder level
- [ ] Generate usage report for date range
- [ ] Test all report URLs

## Troubleshooting

| Problem | Solution |
|---------|----------|
| InsufficientStockException thrown | Check available stock with `getCurrentStock()` |
| Issuance recorded but stock not deducted | Check transaction commit in logs |
| Low stock alerts not showing | Verify reorder levels in database |
| Reports show no data | Check date format (YYYY-MM-DD) and range |
| Servlet not found error | Verify deployment and URL pattern |

## Next Steps

1. ✅ Compile the Businesslogic module with your project
2. ✅ Deploy to your servlet container
3. ✅ Test each servlet with sample data
4. ✅ Integrate servlets into your UI
5. ✅ Add reports to navigation menu
6. ✅ Include low_stock_alerts.jsp in dashboard
7. ✅ Monitor performance and adjust as needed

## Need Help?

- Review the full README in `src/java/Businesslogic/README.md`
- Check BUSINESSLOGIC_INTEGRATION_GUIDE.md for detailed documentation
- Look at individual servlet comments for usage examples
- Test with sample data from your database

---

**Created For**: Member 3 - Business Logic & Inventory Manager
**Module Status**: ✅ Ready to Use
**Date**: 2024
