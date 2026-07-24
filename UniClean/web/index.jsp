<%-- 
    Document   : index
    Created on : 17 Jul 2026
    Author     : Kutlwano Setlhare
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>UniClean - Login</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
        <style>
            *{margin:0;padding:0;box-sizing:border-box}
            body{font-family:'Inter',sans-serif;min-height:100vh;background:linear-gradient(135deg,#667eea,#764ba2);display:flex;align-items:center;justify-content:center;padding:20px}
            .login-container{display:flex;width:100%;max-width:1000px;min-height:550px;background:#fff;border-radius:24px;box-shadow:0 20px 60px rgba(0,0,0,0.3);overflow:hidden;animation:slideUp .6s}
            @keyframes slideUp{from{opacity:0;transform:translateY(30px)}to{opacity:1;transform:translateY(0)}}
            .login-form{flex:1;padding:50px 45px;display:flex;flex-direction:column;justify-content:center}
            .login-logo{display:flex;align-items:center;gap:12px;margin-bottom:8px}
            .login-logo i{font-size:2.2rem;color:#4F46E5;background:rgba(79,70,229,0.1);padding:10px;border-radius:14px}
            .login-logo span{font-size:1.6rem;font-weight:800;color:#1a365d}
            .login-form h1{font-size:1.8rem;font-weight:700;color:#1f2937;margin-top:8px}
            .login-form p{color:#6b7280;font-size:.95rem;margin-bottom:30px}
            .form-group{margin-bottom:18px}
            .form-group label{display:block;font-weight:500;color:#374151;font-size:.9rem;margin-bottom:4px}
            .form-group label i{margin-right:6px;color:#6b7280}
            .form-group input{width:100%;padding:12px 16px;border:1px solid #e5e7eb;border-radius:10px;font-size:.95rem;transition:all .3s;background:#f9fafb;font-family:inherit}
            .form-group input:focus{outline:none;border-color:#4F46E5;box-shadow:0 0 0 3px rgba(79,70,229,0.1);background:#fff}
            .password-wrapper{position:relative}
            .password-wrapper input{padding-right:44px}
            .toggle-password{position:absolute;right:12px;top:50%;transform:translateY(-50%);background:0;border:0;color:#9ca3af;cursor:pointer;padding:4px;font-size:1.1rem}
            .toggle-password:hover{color:#4F46E5}
            .form-options{display:flex;justify-content:space-between;align-items:center;margin:6px 0 24px;font-size:.9rem}
            .remember-me{display:flex;align-items:center;gap:8px;color:#4b5563;cursor:pointer}
            .remember-me input[type=checkbox]{width:16px;height:16px;accent-color:#4F46E5;cursor:pointer}
            .forgot-password{color:#4F46E5;text-decoration:none;font-weight:500;cursor:pointer}
            .forgot-password:hover{text-decoration:underline}
            .btn-login{width:100%;padding:14px;background:#4F46E5;color:#fff;border:0;border-radius:10px;font-size:1rem;font-weight:600;cursor:pointer;transition:all .3s;display:flex;align-items:center;justify-content:center;gap:10px}
            .btn-login:hover{background:#4338CA;transform:translateY(-2px);box-shadow:0 10px 25px rgba(79,70,229,0.3)}
            .register-link{text-align:center;margin-top:20px;color:#6b7280;font-size:.9rem}
            .register-link a{color:#4F46E5;text-decoration:none;font-weight:600}
            .register-link a:hover{text-decoration:underline}
            .login-hero{flex:1;background:linear-gradient(135deg,#1a365d,#2d3748);padding:50px 40px;display:flex;flex-direction:column;justify-content:center;color:#fff}
            .login-hero h2{font-size:2rem;font-weight:700;margin-bottom:12px}
            .login-hero h2 i{color:#63b3ed;margin-right:10px}
            .login-hero p{color:#cbd5e1;font-size:1rem;line-height:1.8;margin-bottom:30px}
            .features{display:flex;flex-direction:column;gap:16px}
            .feature-item{display:flex;align-items:center;gap:14px;padding:12px 16px;background:rgba(255,255,255,0.08);border-radius:12px;transition:background .3s}
            .feature-item:hover{background:rgba(255,255,255,0.15)}
            .feature-item i{font-size:1.3rem;color:#63b3ed;width:32px;text-align:center}
            .feature-item span{font-weight:500}
            .error-message{background:#FEF2F2;color:#991B1B;padding:10px 14px;border-radius:8px;border:1px solid #FCA5A5;margin-bottom:16px;font-size:.9rem}
            .error-message.hidden{display:none}
            @media(max-width:768px){.login-container{flex-direction:column;max-width:450px;min-height:auto;border-radius:16px}.login-form{padding:35px 28px}.login-hero{padding:30px 28px;border-radius:0 0 16px 16px}.login-hero h2{font-size:1.5rem}.features{gap:10px}.feature-item{padding:10px 14px;font-size:.9rem}}
            @media(max-width:480px){.login-form{padding:25px 20px}.login-form h1{font-size:1.4rem}.login-hero{padding:20px}.login-hero h2{font-size:1.2rem}.form-options{flex-direction:column;gap:10px;align-items:flex-start}}
        </style>
    </head>
    <body>
        <div class="login-container">
            <div class="login-form">
                <div class="login-logo"><i class="fas fa-broom"></i><span>UniClean</span></div>
                <h1>Welcome Back</h1>
                <p>Sign in to manage your inventory</p>
                
                <%
                    String error = (String) request.getAttribute("error");
                    if (error != null) {
                %>
                    <div class="error-message"><i class="fas fa-exclamation-circle"></i> <%= error %></div>
                <% } %>
                
                <form action="LoginServlet" method="POST">
                    <div class="form-group">
                        <label for="username"><i class="fas fa-user"></i> Username</label>
                        <input type="text" id="username" name="username" placeholder="Enter your username" required>
                    </div>
                    <div class="form-group">
                        <label for="password"><i class="fas fa-lock"></i> Password</label>
                        <div class="password-wrapper">
                            <input type="password" id="password" name="password" placeholder="Enter your password" required>
                            <button type="button" class="toggle-password" onclick="togglePassword()"><i class="fas fa-eye" id="passwordIcon"></i></button>
                        </div>
                    </div>
                    <div class="form-options">
                        <label class="remember-me"><input type="checkbox" name="remember"> Remember me</label>
                        <span class="forgot-password" onclick="alert('Contact admin@uniclean.edu')">Forgot password?</span>
                    </div>
                    <button type="submit" class="btn-login"><i class="fas fa-sign-in-alt"></i> Sign In</button>
                </form>
                <div class="register-link">Don't have an account? <a href="register.jsp">Create Account</a></div>
            </div>
            <div class="login-hero">
                <h2><i class="fas fa-broom"></i> UniClean</h2>
                <p>University Cleaning Inventory System</p>
                <div class="features">
                    <div class="feature-item"><i class="fas fa-boxes"></i><span>Material Management</span></div>
                    <div class="feature-item"><i class="fas fa-hand-holding"></i><span>Issuance Tracking</span></div>
                    <div class="feature-item"><i class="fas fa-chart-bar"></i><span>Real-time Reports</span></div>
                    <div class="feature-item"><i class="fas fa-bell"></i><span>Low Stock Alerts</span></div>
                </div>
                <p style="margin-top:30px;font-size:.85rem;color:#94a3b8;"><i class="fas fa-shield-alt"></i> Secure &bull; Reliable &bull; Efficient</p>
            </div>
        </div>
        <script>
            function togglePassword(){const p=document.getElementById('password'),i=document.getElementById('passwordIcon');p.type==='password'?(p.type='text',i.className='fas fa-eye-slash'):(p.type='password',i.className='fas fa-eye')}
        </script>
    </body>
</html>