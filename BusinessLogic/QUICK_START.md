# BusinessLogic Module - Quick Start Guide

## 📍 Location
```
C:\Users\danny\IdeaProjects\Java-Project-University-Cleaning-Inventory-Issuance-System\BusinessLogic\
```

## 🎯 What's Inside

**13 Complete Java Classes:**
```
src/Businesslogic/
├── DAO/
│   ├── InventoryDAO.java (inventory management engine)
│   └── IssuanceBusinessDAO.java (transaction-safe issuance)
├── Exceptions/
│   ├── InsufficientStockException.java
│   └── InvalidQuantityException.java
├── Models/
│   ├── InventoryReport.java
│   ├── IssuanceHistory.java
│   ├── MaterialUsageReport.java
│   └── LowStockAlert.java
├── Servlets/
│   ├── IssuanceProcessServlet.java
│   ├── InventoryReportServlet.java
│   └── IssuanceReportServlet.java
└── Utils/
    ├── ValidationUtils.java
    └── Constants.java
```

**6 Professional JSP Pages:**
```
web/
├── reports/
│   ├── inventory_report.jsp
│   ├── lowstock_report.jsp
│   ├── issuance_history.jsp
│   ├── material_usage_report.jsp
│   └── low_stock_alerts.jsp (reusable dashboard fragment)
└── issuance/
    └── issuanceSuccess.jsp
```

## ⚡ Quick Integration

### 1. Copy Java Classes to UniClean
```bash
xcopy "BusinessLogic\src\Businesslogic\*" "UniClean\src\java\Businesslogic\" /S /Y
```

### 2. Copy JSP Pages
```bash
xcopy "BusinessLogic\web\reports\*" "UniClean\web\reports\" /Y
xcopy "BusinessLogic\web\issuance\*" "UniClean\web\issuance\" /Y
```

### 3. Update web.xml (UniClean/web/WEB-INF/web.xml)
Add these servlet mappings:
```xml
<!-- Issuance Processing Servlet -->
<servlet>
    <servlet-name>IssuanceProcessServlet</servlet-name>
    <servlet-class>Businesslogic.Servlets.IssuanceProcessServlet</servlet-class>
</servlet>
<servlet-mapping>
    <servlet-name>IssuanceProcessServlet</servlet-name>
    <url-pattern>/IssuanceProcessServlet</url-pattern>
</servlet-mapping>

<!-- Inventory Report Servlet -->
<servlet>
    <servlet-name>InventoryReportServlet</servlet-name>
    <servlet-class>Businesslogic.Servlets.InventoryReportServlet</servlet-class>
</servlet>
<servlet-mapping>
    <servlet-name>InventoryReportServlet</servlet-name>
    <url-pattern>/InventoryReportServlet</url-pattern>
</servlet-mapping>

<!-- Issuance Report Servlet -->
<servlet>
    <servlet-name>IssuanceReportServlet</servlet-name>
    <servlet-class>Businesslogic.Servlets.IssuanceReportServlet</servlet-class>
</servlet>
<servlet-mapping>
    <servlet-name>IssuanceReportServlet</servlet-name>
    <url-pattern>/IssuanceReportServlet</url-pattern>
</servlet-mapping>
```

## 🔧 Key Classes at a Glance

### InventoryDAO
```java
// Get all materials with current stock and status
List<InventoryReport> getInventoryReport()

// Get items below reorder level
List<LowStockAlert> getLowStockItems()

// Check if stock is available for issuance
boolean isStockAvailable(int materialID, int qty)

// Get current stock quantity
int getCurrentStock(int materialID)
```

### IssuanceBusinessDAO (Transaction-Safe)
```java
// Core method - atomic stock deduction + issuance recording
void issueStockWithValidation(int materialID, int cleanerID, int quantity)
    throws InsufficientStockException, InvalidQuantityException

// Reporting methods
List<IssuanceHistory> getIssuanceHistory()
List<IssuanceHistory> getIssuanceHistoryByDateRange(Date start, Date end)
List<MaterialUsageReport> getMaterialUsageReport(Date startDate, Date endDate)
```

### IssuanceProcessServlet
```
POST /IssuanceProcessServlet
Parameters:
  - action: "issue"
  - materialID: integer
  - cleanerID: integer
  - quantityIssued: integer
```

## 📊 Usage Examples

### Issue Material (HTML Form)
```html
<form action="/IssuanceProcessServlet" method="POST">
    <input type="hidden" name="action" value="issue">
    <input type="number" name="materialID" placeholder="Material ID" required>
    <input type="number" name="cleanerID" placeholder="Cleaner ID" required>
    <input type="number" name="quantityIssued" placeholder="Quantity" required>
    <button type="submit">Issue Material</button>
</form>
```

### Include Low-Stock Alerts in Dashboard
```jsp
<!-- In your main dashboard JSP -->
<%@ include file="/BusinessLogic/web/reports/low_stock_alerts.jsp" %>
```

### Access Reports
- Inventory Report: `/InventoryReportServlet?type=inventory`
- Low Stock Report: `/InventoryReportServlet?type=lowstock`
- Issuance History: `/IssuanceReportServlet?type=history`
- Material Usage: `/IssuanceReportServlet?type=usage&startDate=2024-01-01&endDate=2024-12-31`

## 🛡️ Transaction Safety

The `issueStockWithValidation()` method ensures:
1. ✅ Stock quantity is validated (> 0)
2. ✅ Stock availability is checked
3. ✅ Database transaction started (setAutoCommit(false))
4. ✅ Stock deducted from Materials table
5. ✅ Issuance recorded in Issuances table
6. ✅ Transaction committed (both succeed together)
7. ✅ On any failure: Transaction rolled back (both fail together)

**Result:** No partial updates ever possible

## ⚠️ Exception Handling

```java
try {
    dao.issueStockWithValidation(materialID, cleanerID, quantity);
    // Success - forward to issuanceSuccess.jsp
} catch (InsufficientStockException e) {
    // Available stock too low
    // Get details: e.getMaterialID(), e.getAvailableQuantity(), e.getRequestedQuantity()
} catch (InvalidQuantityException e) {
    // Quantity not positive integer
} catch (SQLException e) {
    // Database error
}
```

## 🧪 Testing Checklist

Before moving to production:
- [ ] Test valid issuance (stock should be deducted)
- [ ] Test insufficient stock (should throw exception)
- [ ] Test negative quantity (should throw exception)
- [ ] Test zero quantity (should throw exception)
- [ ] Test database transaction rollback on failure
- [ ] Test all report pages load correctly
- [ ] Test low-stock alerts display properly
- [ ] Test dashboard fragment integration
- [ ] Test error.jsp shows friendly error messages
- [ ] Verify database consistency after failed attempts

## 🌍 Database Connection

All DAOs use embedded PostgreSQL connection:
```properties
URL: jdbc:postgresql://localhost:5432/UniClean
User: postgres
Password: 112354
```

Connection logic is self-contained in each DAO - no external utilities needed.

## 📚 Documentation

- **README.md** - Complete integration guide with all details
- **IMPLEMENTATION_SUMMARY.md** - Overview of all created files
- **QUICK_START.md** - This file

## ✅ Member 3 Requirements - ALL MET

✅ InventoryDAO with stock validation and reorder tracking
✅ IssuanceServlet with transaction-safe processing
✅ Custom exceptions (InsufficientStockException, InvalidQuantityException)
✅ JDBC transaction management (setAutoCommit, commit, rollback)
✅ Stock deduction with validation
✅ Reorder level checking and low-stock flagging
✅ 4 comprehensive report JSP pages
✅ ReportServlet for report routing
✅ low_stock_alerts.jsp dashboard fragment
✅ Exception handling and user-friendly error messages
✅ No modification to existing code
✅ Standalone module at project root

---

**All ready for integration!** 🚀
