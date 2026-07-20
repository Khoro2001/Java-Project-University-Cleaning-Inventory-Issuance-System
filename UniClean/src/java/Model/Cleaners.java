
package Model;


public class Cleaners {
    private int cleanerID;
    private String firstName;
    private String lastName;
    private String Contact;
    private String department;
    
    public Cleaners(){}

    public Cleaners(int cleanerID, String firstName, String lastName, String Contact, String department) {
        this.cleanerID = cleanerID;
        this.firstName = firstName;
        this.lastName = lastName;
        this.Contact = Contact;
        this.department = department;
    }

    public int getCleanerID() {
        return cleanerID;
    }

    public void setCleanerID(int cleanerID) {
        this.cleanerID = cleanerID;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public String getContact() {
        return Contact;
    }

    public void setContact(String Contact) {
        this.Contact = Contact;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }
    
    
}
