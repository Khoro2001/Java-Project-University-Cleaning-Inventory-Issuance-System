
package Model;


public class Suppliers {
    private int supplierID;
    private String suppName;
    private String suppContact;
    private String phone;
    private String email;
    private String address;
    
    public Suppliers(){}

    public Suppliers(int supplierID, String suppName, String suppContact, String phone, String email, String address) {
        this.supplierID = supplierID;
        this.suppName = suppName;
        this.suppContact = suppContact;
        this.phone = phone;
        this.email = email;
        this.address = address;
    }

    public int getSupplierID() {
        return supplierID;
    }

    public void setSupplierID(int supplierID) {
        this.supplierID = supplierID;
    }

    public String getSuppName() {
        return suppName;
    }

    public void setSuppName(String suppName) {
        this.suppName = suppName;
    }

    public String getSuppContact() {
        return suppContact;
    }

    public void setSuppContact(String suppContact) {
        this.suppContact = suppContact;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }
    
    
    
}
