<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodStreet - Login</title>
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

  .login-container {
    width: 100%;
    max-width: 440px;
    background: linear-gradient(145deg, #1c1c28, #23233a);
    border: 1px solid rgba(212, 175, 55, 0.3);
    border-radius: 12px;
    padding: 50px 40px;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.6), 0 0 40px rgba(212, 175, 55, 0.08);
  }

  .brand {
    text-align: center;
    margin-bottom: 35px;
  }

  .brand h1 {
    font-size: 34px;
    color: #d4af37;
    letter-spacing: 2px;
    font-weight: 700;
  }

  .brand p {
    color: #a0a0b0;
    font-size: 13px;
    margin-top: 8px;
    letter-spacing: 1px;
  }

  .form-group {
    margin-bottom: 24px;
  }

  .form-group label {
    display: block;
    color: #c9c9d6;
    font-size: 14px;
    margin-bottom: 8px;
    letter-spacing: 0.5px;
  }

  .form-group input {
    width: 100%;
    padding: 14px 16px;
    background: rgba(255, 255, 255, 0.04);
    border: 1px solid rgba(212, 175, 55, 0.25);
    border-radius: 5px;
    color: #ffffff;
    font-size: 15px;
    outline: none;
    transition: border-color 0.3s, background 0.3s;
  }

  .form-group input:focus {
    border-color: #d4af37;
    background: rgba(212, 175, 55, 0.06);
  }

  .form-group input::placeholder {
    color: #6a6a7a;
  }

  .options-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 28px;
    font-size: 13px;
  }

  .options-row label {
    color: #a0a0b0;
    display: flex;
    align-items: center;
    gap: 8px;
    cursor: pointer;
  }

  .options-row a {
    color: #d4af37;
    text-decoration: none;
  }

  .options-row a:hover {
    text-decoration: underline;
  }

  .btn-login {
    width: 100%;
    padding: 15px;
    background: linear-gradient(135deg, #d4af37, #b8941f);
    color: #1a1a1a;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    font-weight: 700;
    letter-spacing: 1px;
    cursor: pointer;
    transition: transform 0.2s, box-shadow 0.3s;
    font-family: 'Georgia', serif;
  }

  .btn-login:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(212, 175, 55, 0.3);
  }

  .signup-link {
    text-align: center;
    margin-top: 28px;
    color: #a0a0b0;
    font-size: 14px;
  }

  .signup-link a {
    color: #d4af37;
    text-decoration: none;
    font-weight: 700;
  }

  .signup-link a:hover {
    text-decoration: underline;
  }

  .divider {
    text-align: center;
    margin: 24px 0;
    color: #6a6a7a;
    font-size: 12px;
    position: relative;
  }

  .divider::before,
  .divider::after {
    content: "";
    position: absolute;
    top: 50%;
    width: 38%;
    height: 1px;
    background: rgba(212, 175, 55, 0.2);
  }

  .divider::before { left: 0; }
  .divider::after { right: 0; }
</style>
</head>
<body>
  <div class="login-container">
    <div class="brand">
      <h1>SAVEUR</h1>
      <p>FINE DINING DELIVERED</p>
    </div>

    <form action="login" method="post">
    
      <div class="form-group">
        <label for="email">Enter Your Email</label>
        <input type="email" id="email" name="email" placeholder="you@example.com" required>
      </div>
      
	<div class="form-group">
	<label for="password">Enter Your Password</label>
	<input type="password" id="password" name="password" placeholder="your password" required>
	</div>
	
      <div class="options-row">
        <label><input type="checkbox" name="remember"> Remember me</label>
        <a href="#">Forgot password?</a>
      </div>

      <button type="submit" class="btn-login">LOGIN</button>
    </form>

    <div class="divider">OR</div>

    <div class="signup-link">
      New to Saveur? <a href="signup.jsp">Sign In to Create Account</a>
    </div>
  </div>
</body>
</html>
