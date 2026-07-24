<%-- 
    Document   : register
    Created on : 17 Jul 2026
    Author     : Kutlwano Setlhare
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register - UniClean</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
        <style>
            *{margin:0;padding:0;box-sizing:border-box}body{font-family:'Inter',sans-serif;min-height:100vh;background:linear-gradient(135deg,#667eea,#764ba2);display:flex;align-items:center;justify-content:center;padding:20px}
            .register-container{width:100%;max-width:480px;background:#fff;border-radius:24px;padding:40px 35px;box-shadow:0 20px 60px rgba(0,0,0,0.3);animation:slideUp .6s}
            @keyframes slideUp{from{opacity:0;transform:translateY(30px)}to{opacity:1;transform:translateY(0)}}
            .register-header{text-align:center;margin-bottom:28px}
            .register-header .logo{font-size:2.5rem;color:#4F46E5}
            .register-header h1{font-size:1.6rem;font-weight:700;color:#1f2937;margin-top:8px}
            .register-header p{color:#6b7280;font-size:.95rem}
            .form-group{margin-bottom:16px}
            .form-group label{display:block;font-weight:500;color:#374151;font-size:.9rem;margin-bottom:4px}
            .form-group input,.form-group select{width:100%;padding:12px 16px;border:1px solid #e5e7eb;border-radius:10px;font-size:.95rem;font-family:inherit;background:#f9fafb;transition:all .3s}
            .form-group input:focus,.form-group select:focus{outline:none;border-color:#4F46E5;box-shadow:0 0 0 3px rgba(79,70,229,0.1);background:#fff}
            .password-wrapper{position:relative}
            .password-wrapper input{padding-right:44px}
            .toggle-password{position:absolute;right:12px;top:50%;transform:translateY(-50%);background:0;border:0;color:#9ca3af;cursor:pointer;padding:4px;font-size:1.1rem}
            .toggle-password:hover{color:#4F46E5}
            .btn-register{width:100%;padding:14px;background:#4F46E5;color:#fff;border:0;border-radius:10px;font-size:1rem;font-weight:600;cursor:pointer;transition:all .3s;display:flex;align-items:center;justify-content:center;gap:10px;margin-top:8px}
            .btn-register:hover{background:#4338CA;transform:translateY(-2px);box-shadow:0 10px 25px rgba(79,70,229,0.3)}
            .login-link{text-align:center;margin-top:20px;color:#6b7280;font-size:.9rem}
            .login-link a{color:#4F46E5;text-decoration:none;font-weight:600}
            .login-link a:hover{text-decoration:underline}
            .error-message{background:#FEF2F2;color:#991B1B;padding:10px 14px;border-radius:8px;border:1px solid #FCA5A5;margin-bottom:16px;font-size:.9rem}
            .error-message.hidden{display:none}
        </style>
    </head>
    <body>
        <div class="register-container">
            <div class="register-header"><div class="logo"><i class="fas fa-broom"></i></div><h1>Create Account</h1><p>Join UniClean Inventory System</p></div>
            
            <%
                String error = (String) request.getAttribute("error");
                if (error != null) {
            %>
                <div class="error-message"><i class="fas fa-exclamation-circle"></i> <%= error %></div>
            <% } %>
            
            <form action="RegisterServlet" method="POST">
                <div class="form-group"><label><i class="fas fa-user"></i> Username</label><input type="text" name="username" placeholder="Choose a username" required></div>
                <div class="form-group"><label><i class="fas fa-envelope"></i> Email</label><input type="email" name="email" placeholder="Enter your email" required></div>
                <div class="form-group"><label><i class="fas fa-lock"></i> Password</label><div class="password-wrapper"><input type="password" name="password" placeholder="Create a password" required><button type="button" class="toggle-password" onclick="togglePassword()"><i class="fas fa-eye" id="passwordIcon"></i></button></div></div>
                <div class="form-group"><label><i class="fas fa-user-tag"></i> Role</label><select name="role" required><option value="">Select role...</option><option value="STOREKEEPER">Storekeeper</option><option value="SUPERVISOR">Supervisor</option></select></div>
                <button type="submit" class="btn-register"><i class="fas fa-user-plus"></i> Register</button>
            </form>
            <div class="login-link">Already have an account? <a href="index.jsp">Sign In</a></div>
        </div>
        <script>
            function togglePassword(){const p=document.getElementById('password'),i=document.getElementById('passwordIcon');p.type==='password'?(p.type='text',i.className='fas fa-eye-slash'):(p.type='password',i.className='fas fa-eye')}
        </script>
    </body>
</html>