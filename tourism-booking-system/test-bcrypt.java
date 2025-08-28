import org.mindrot.jbcrypt.BCrypt;

public class TestBCrypt {
    public static void main(String[] args) {
        String password = "admin123";
        String storedHash = "$2a$10$N9qo8uLOickgx2ZMRZoMye.IjZjcOPcpmAjeyzzn4fvzb2S2kHO/i";
        
        System.out.println("Testing BCrypt verification:");
        System.out.println("Password: " + password);
        System.out.println("Stored hash: " + storedHash);
        
        boolean isValid = BCrypt.checkpw(password, storedHash);
        System.out.println("Verification result: " + isValid);
        
        // Generate a new hash for comparison
        String newHash = BCrypt.hashpw(password, BCrypt.gensalt());
        System.out.println("New hash generated: " + newHash);
        
        boolean newHashValid = BCrypt.checkpw(password, newHash);
        System.out.println("New hash verification: " + newHashValid);
    }
}
