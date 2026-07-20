# BusinessLogic Module - University Cleaning Inventory System

## Overview
This module provides inventory management, transaction-safe issuance, and reporting for the UniClean system. It is self-contained under `BusinessLogic/` and integrates with `UniClean/src/java/Businesslogic/` and `UniClean/web/`.

---

## Quick Start (5 minutes)
1. Copy Java sources: `xcopy "BusinessLogic\src\Businesslogic\*" "UniClean\src\java\Businesslogic\" /S /Y`
2. Copy JSPs: `xcopy "BusinessLogic\web\reports\*" "UniClean\web\reports\" /Y` and `xcopy "BusinessLogic\web\issuance\*" "UniClean\web\issuance\" /Y`
3. Add servlet mappings to `web.xml` or ensure the servlets are deployed:
   - `IssuanceProcessServlet` → `/IssuanceProcessServlet`
   - `InventoryReportServlet` → `/InventoryReportServlet`
   - `IssuanceReportServlet` → `/IssuanceReportServlet`
4. Compile or build BusinessLogic into your project or a JAR.

---

## Integration Notes
- Option A: Copy source files into UniClean (recommended for small teams).
- Option B: Build as a separate JAR and add to UniClean classpath.
- Ensure DB connectivity and credentials are configured in your environment (read DAO connection code for details).

---

## Contents Summary
- src/java/Businesslogic/
  - DAO/: InventoryDAO.java, IssuanceBusinessDAO.java
  - Exceptions/: InsufficientStockException.java, InvalidQuantityException.java
  - Models/: InventoryReport.java, IssuanceHistory.java, MaterialUsageReport.java, LowStockAlert.java
  - Servlets/: IssuanceProcessServlet.java, InventoryReportServlet.java, IssuanceReportServlet.java
  - Utils/: ValidationUtils.java, Constants.java
- web/reports/: inventory_report.jsp, lowstock_report.jsp, issuance_history.jsp, material_usage_report.jsp, low_stock_alerts.jsp
- web/issuance/: issuanceSuccess.jsp

---

## Key Features
- Transaction-safe issuance (JDBC transactions with rollback on failure)
- Stock validation and InsufficientStockException
- Reorder and low-stock detection
- Reporting: inventory, low-stock, issuance history, usage analytics
- Reusable dashboard fragment: `low_stock_alerts.jsp`

---

## Quick API Examples
Issue material:
```java
IssuanceBusinessDAO dao = new IssuanceBusinessDAO();
dao.issueStockWithValidation(materialID, cleanerID, qty);
```
Check inventory:
```java
InventoryDAO dao = new InventoryDAO();
int current = dao.getCurrentStock(materialID);
```
Include low-stock alerts:
```jsp
<jsp:include page="/reports/low_stock_alerts.jsp" />
```

---

## Testing Checklist
- [ ] Issue valid quantity → success, stock deducted
- [ ] Issue quantity > available → InsufficientStockException, no changes
- [ ] Issue 0 or negative → InvalidQuantityException
- [ ] Transaction rollback verified on failure
- [ ] Report pages display expected data

---

## Notes & Contact
This README consolidates quickstart, integration guidance, file summary and usage examples. For questions, contact the module owner (Member 3).
