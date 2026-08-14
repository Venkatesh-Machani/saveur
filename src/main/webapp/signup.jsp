<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Sign Up</title>
<style>
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Georgia', 'Times New Roman', serif;
}

body {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    background: linear-gradient(135deg, #0d0d0d 0%, #1a1a2e 50%, #16213e 100%);
    padding: 20px;
}

.signup-container {
    width: 100%;
    max-width: 480px;
    background: linear-gradient(145deg, #1c1c28, #23233a);
    border: 1px solid rgba(212, 175, 55, 0.3);
    border-radius: 12px;
    padding: 45px 40px;
    box-shadow: 0 20px 60px rgba(0,0,0,.6),
                0 0 40px rgba(212,175,55,.08);
}

.brand {
    text-align: center;
    margin-bottom: 30px;
}

.brand h1 {
    font-size: 32px;
    color: #d4af37;
    letter-spacing: 2px;
}

.brand p {
    color: #a0a0b0;
    font-size: 13px;
    margin-top: 8px;
    letter-spacing: 1px;
}

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    color: #c9c9d6;
    font-size: 14px;
    font-weight: bold;
    margin-bottom: 8px;
    letter-spacing: .5px;
}

/* SAME STYLE FOR INPUT, SELECT & TEXTAREA */
.form-group input,
.form-group select,
.form-group textarea {
    width: 100%;
    padding: 13px 16px;
    background: rgba(255,255,255,.04);
    border: 1px solid rgba(212,175,55,.25);
    border-radius: 5px;
    color: #fff;
    font-size: 15px;
    font-family: inherit;
    outline: none;
    transition: .3s;
}

/* Focus */
.form-group input:focus,
.form-group select:focus,
.form-group textarea:focus {
    border-color: #d4af37;
    background: rgba(212,175,55,.06);
}

/* Placeholder */
.form-group input::placeholder,
.form-group textarea::placeholder {
    color: #6a6a7a;
}

/* Select */
.form-group select {
    appearance: none;
    cursor: pointer;
}

/* Dropdown options */
.form-group select option {
    background: #23233a;
    color: #fff;
}

/* Address */
.form-group textarea {
    min-height: 90px;
    resize: vertical;
}

.hint {
    font-size: 11px;
    color: #6a6a7a;
    margin-top: 6px;
}

.phone-row {
    display: flex;
    gap: 10px;
}

.phone-row input:first-child {
    width: 90px;
    flex-shrink: 0;
}

.verify-row {
    display: flex;
    gap: 10px;
}

.verify-row input {
    flex: 1;
}

.btn-verify {
    padding: 13px 18px;
    background: rgba(212,175,55,.15);
    color: #d4af37;
    border: 1px solid #d4af37;
    border-radius: 5px;
    font-size: 13px;
    font-weight: 700;
    cursor: pointer;
    white-space: nowrap;
    transition: .3s;
}

.btn-verify:hover {
    background: rgba(212,175,55,.3);
}

.btn-signup {
    width: 100%;
    padding: 15px;
    background: linear-gradient(135deg,#d4af37,#b8941f);
    color: #1a1a1a;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    font-weight: 700;
    letter-spacing: 1px;
    cursor: pointer;
    margin-top: 10px;
    transition: .2s;
    font-family: 'Georgia', serif;
}

.btn-signup:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(212,175,55,.3);
}

.login-link {
    text-align: center;
    margin-top: 25px;
    color: #a0a0b0;
    font-size: 14px;
}

.login-link a {
    color: #d4af37;
    text-decoration: none;
    font-weight: 700;
}

.login-link a:hover {
    text-decoration: underline;
}
</style>
</head>
<body>
  <div class="signup-container">
    <div class="brand">
      <h1>SAVEUR</h1>
      <p>CREATE YOUR ACCOUNT</p>
    </div>

    <form action="signup" method="post">

    <div class="form-group">
        <label for="username">Username</label>
        <input type="text" id="username" name="username"
               placeholder="Choose a username" required>
    </div>

    <div class="form-group">
        <label for="email">Email Address</label>
        <input type="email" id="email" name="email"
               placeholder="you@example.com" required>
    </div>

    <div class="form-group">
        <label for="password">Password</label>
        <input type="password" id="password" name="password"
               placeholder="Create a password" required>
    </div>

    <!-- Role -->
    <div class="form-group">
        <label for="role">Role</label>
        <select id="role" name="role" required>
            <option value="" selected>-- Select Role --</option>
            <option value="customer">Customer</option>
            <option value="admin">Admin</option>
            <option value="restaurant_admin">Restaurant Admin</option>
        </select>
    </div>

    <!-- Address -->
    <div class="form-group">
        <label for="address">Address</label>
        <textarea id="address" name="address"
                  placeholder="Enter your address" required></textarea>
    </div>

      <button type="submit" class="btn-signup">CREATE ACCOUNT</button>
    </form>

    <div class="login-link">
      Already have an account? <a href="login.jsp">Login here</a>
    </div>
  </div>
</body>
</html>
