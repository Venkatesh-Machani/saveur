<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.food.model.User" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Profile</title>
<style>
  * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Georgia', 'Times New Roman', serif;
  }

  body {
    background: #0d0d12;
    color: #ffffff;
  }

  /* ===== Navbar ===== */
  .navbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 18px 50px;
    background: rgba(13, 13, 18, 0.95);
    backdrop-filter: blur(10px);
    position: sticky;
    top: 0;
    z-index: 100;
    border-bottom: 1px solid rgba(212, 175, 55, 0.2);
  }

  .logo {
    font-size: 26px;
    font-weight: 700;
    color: #d4af37;
    letter-spacing: 2px;
    text-decoration: none;
  }

  .nav-center {
    display: flex;
    align-items: center;
    gap: 30px;
    flex: 1;
    justify-content: center;
  }

  .search-bar {
    display: flex;
    align-items: center;
    background: rgba(255, 255, 255, 0.05);
    border: 1px solid rgba(212, 175, 55, 0.25);
    border-radius: 5px;
    padding: 8px 14px;
    width: 320px;
  }

  .search-bar input {
    background: transparent;
    border: none;
    outline: none;
    color: #ffffff;
    font-size: 14px;
    width: 100%;
    font-family: 'Georgia', serif;
  }

  .search-bar input::placeholder { color: #7a7a8a; }
  .search-icon { color: #d4af37; margin-right: 8px; font-size: 16px; }

  .categories { display: flex; gap: 22px; }

  .categories a {
    color: #c9c9d6;
    text-decoration: none;
    font-size: 14px;
    transition: color 0.3s;
  }

  .categories a:hover { color: #d4af37; }

  .nav-right { display: flex; align-items: center; gap: 24px; }

  .nav-right a {
    color: #c9c9d6;
    text-decoration: none;
    font-size: 15px;
    display: flex;
    align-items: center;
    gap: 6px;
    transition: color 0.3s;
  }

  .nav-right a:hover { color: #d4af37; }

  .btn-login {
    padding: 9px 22px;
    background: linear-gradient(135deg, #d4af37, #b8941f);
    color: #1a1a1a;
    border: none;
    border-radius: 5px;
    font-weight: 700;
    text-decoration: none;
    font-size: 14px;
    letter-spacing: 1px;
    transition: transform 0.2s, box-shadow 0.3s;
  }

  .btn-login:hover {
    transform: translateY(-1px);
    box-shadow: 0 6px 20px rgba(212, 175, 55, 0.3);
  }

  /* ===== Profile Layout ===== */
  .profile-wrapper {
    max-width: 720px;
    margin: 0 auto;
    padding: 50px 20px 60px;
  }

  .profile-header {
    text-align: center;
    margin-bottom: 40px;
  }

  .avatar {
    width: 100px;
    height: 100px;
    border-radius: 50%;
    background: linear-gradient(135deg, #d4af37, #b8941f);
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 18px;
    font-size: 42px;
    color: #1a1a1a;
    box-shadow: 0 10px 30px rgba(212, 175, 55, 0.25);
  }

  .profile-header h1 {
    font-size: 30px;
    color: #ffffff;
    letter-spacing: 1px;
  }

  .profile-header p {
    color: #d4af37;
    margin-top: 8px;
    font-size: 14px;
    letter-spacing: 1px;
  }

  .profile-card {
    background: linear-gradient(145deg, #1c1c28, #23233a);
    border: 1px solid rgba(212, 175, 55, 0.3);
    border-radius: 12px;
    padding: 40px;
    box-shadow: 0 20px 60px rgba(0,0,0,0.4);
  }

  .profile-card h2 {
    font-size: 22px;
    color: #d4af37;
    letter-spacing: 1px;
    margin-bottom: 28px;
    padding-bottom: 16px;
    border-bottom: 1px solid rgba(212, 175, 55, 0.2);
  }

  .form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
  }

  .form-group {
    margin-bottom: 22px;
  }

  .form-group label {
    display: block;
    color: #c9c9d6;
    font-size: 13px;
    margin-bottom: 8px;
    letter-spacing: 0.5px;
  }

  .form-group input,
  .form-group select,
  .form-group textarea {
    width: 100%;
    padding: 13px 16px;
    background: rgba(255, 255, 255, 0.04);
    border: 1px solid rgba(212, 175, 55, 0.25);
    border-radius: 5px;
    color: #ffffff;
    font-size: 14px;
    outline: none;
    font-family: 'Georgia', serif;
    transition: border-color 0.3s, background 0.3s;
  }

  .form-group input:focus,
  .form-group select:focus,
  .form-group textarea:focus {
    border-color: #d4af37;
    background: rgba(212, 175, 55, 0.06);
  }

  .form-group input::placeholder,
  .form-group textarea::placeholder {
    color: #6a6a7a;
  }

  .form-group textarea {
    resize: vertical;
    min-height: 80px;
  }

  .btn-row {
    display: flex;
    gap: 16px;
    margin-top: 14px;
  }

  .btn-save {
    flex: 1;
    padding: 15px;
    background: linear-gradient(135deg, #d4af37, #b8941f);
    color: #1a1a1a;
    border: none;
    border-radius: 5px;
    font-size: 15px;
    font-weight: 700;
    letter-spacing: 1px;
    cursor: pointer;
    font-family: 'Georgia', serif;
    transition: transform 0.2s, box-shadow 0.3s;
  }

  .btn-save:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(212, 175, 55, 0.3);
  }

  .btn-cancel {
    flex: 1;
    padding: 15px;
    background: transparent;
    color: #c9c9d6;
    border: 1px solid rgba(212, 175, 55, 0.4);
    border-radius: 5px;
    font-size: 15px;
    font-weight: 700;
    letter-spacing: 1px;
    cursor: pointer;
    text-decoration: none;
    text-align: center;
    font-family: 'Georgia', serif;
    transition: background 0.3s;
  }

  .btn-cancel:hover {
    background: rgba(212, 175, 55, 0.1);
  }

  .footer {
    text-align: center;
    padding: 30px;
    color: #6a6a7a;
    font-size: 13px;
    border-top: 1px solid rgba(212, 175, 55, 0.15);
  }

  @media (max-width: 600px) {
    .form-row { grid-template-columns: 1fr; }
  }
</style>
</head>
<body>
  <!-- Navbar -->
  <nav class="navbar">
    <a href="homepage.jsp" class="logo">SAVUR</a>
    <div class="nav-right">
      <a href="cart.jsp">&#128722; Cart</a>
      <a href="profile.jsp">&#128100; Profile</a>
      <a href="login.jsp" class="btn-login">LOGIN</a>
    </div>
  </nav>

<%
		User user = (User)session.getAttribute("user");
%>


  <div class="profile-wrapper">
    <div class="profile-header">
      <div class="avatar">&#128100;</div>
      <h1><%= user.getUserName() %></h1>
    </div>

    <div class="profile-card">
      <h2>See your Details</h2>
  
      <form>
    <div class="form-row">
        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" id="username" name="username"
                   value="<%= user.getUserName() %>" readonly>
        </div>

        <div class="form-group">
            <label for="email">Email Address</label>
            <input type="email" id="email" name="email"
                   value="<%= user.getEmail() %>" readonly>
        </div>
    </div>

    <div class="form-group">
        <label for="address">Address</label>
        <textarea id="address" name="address" readonly><%= user.getAddress() %></textarea>
    </div>

    <div class="btn-row">
        <a href="Restaurant" class="btn-cancel" style="flex:100%;">BACK</a>
    </div>

</form>

  <footer class="footer">
    &copy; 2026 Saveur &nbsp;|&nbsp; Fine Dining Delivered
  </footer>
</body>
</html>
