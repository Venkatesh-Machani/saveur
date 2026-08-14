<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="com.food.model.Order, java.util.List"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodStreet - My Orders</title>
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

  /* ===== Page Title ===== */
  .page-title {
    text-align: center;
    padding: 50px 20px 30px;
  }

  .page-title h1 {
    font-size: 36px;
    color: #d4af37;
    letter-spacing: 2px;
  }

  .page-title p {
    color: #a0a0b0;
    margin-top: 10px;
    font-size: 15px;
  }

  /* ===== Orders Container ===== */
  .orders-container {
    max-width: 1000px;
    margin: 0 auto;
    padding: 0 50px 60px;
  }

  .order-card {
    display: grid;
    grid-template-columns: 80px 1fr auto;
    gap: 22px;
    align-items: center;
    background: linear-gradient(145deg, #1c1c28, #23233a);
    border: 1px solid rgba(212, 175, 55, 0.2);
    border-radius: 5px;
    padding: 22px 26px;
    margin-bottom: 20px;
    transition: transform 0.3s, box-shadow 0.3s, border-color 0.3s;
  }

  .order-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 15px 40px rgba(0,0,0,0.5), 0 0 20px rgba(212,175,55,0.1);
    border-color: rgba(212, 175, 55, 0.5);
  }

  .order-img {
    width: 80px;
    height: 80px;
    border-radius: 5px;
    object-fit: cover;
  }

  .order-details h3 {
    font-size: 19px;
    color: #ffffff;
    margin-bottom: 10px;
    letter-spacing: 0.5px;
  }

  .order-meta {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
    color: #a0a0b0;
    font-size: 13px;
  }

  .order-meta .meta-item {
    display: flex;
    align-items: center;
    gap: 6px;
  }

  .order-meta .meta-label {
    color: #7a7a8a;
  }

  .order-meta .meta-value {
    color: #c9c9d6;
    font-weight: 700;
  }

  .order-meta .meta-value.gold {
    color: #d4af37;
  }

  .order-right {
    text-align: right;
    display: flex;
    flex-direction: column;
    align-items: flex-end;
    gap: 12px;
  }

  .amount {
    font-size: 20px;
    color: #d4af37;
    font-weight: 700;
  }

  .status {
    padding: 6px 14px;
    border-radius: 5px;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 0.5px;
  }

  .status.delivered {
    background: rgba(76, 175, 80, 0.15);
    color: #66bb6a;
    border: 1px solid rgba(76, 175, 80, 0.4);
  }

  .status.processing {
    background: rgba(212, 175, 55, 0.15);
    color: #d4af37;
    border: 1px solid rgba(212, 175, 55, 0.4);
  }

  .status.transit {
    background: rgba(33, 150, 243, 0.15);
    color: #64b5f6;
    border: 1px solid rgba(33, 150, 243, 0.4);
  }

  .status.cancelled {
    background: rgba(192, 64, 64, 0.15);
    color: #e07070;
    border: 1px solid rgba(192, 64, 64, 0.4);
  }

  .btn-track {
    padding: 9px 20px;
    background: rgba(212, 175, 55, 0.1);
    color: #d4af37;
    border: 1px solid rgba(212, 175, 55, 0.4);
    border-radius: 5px;
    font-size: 12px;
    font-weight: 700;
    text-decoration: none;
    letter-spacing: 0.5px;
    transition: background 0.3s, transform 0.2s;
    font-family: 'Georgia', serif;
  }

  .btn-track:hover {
    background: rgba(212, 175, 55, 0.25);
    transform: translateY(-1px);
  }

  .empty-state {
    text-align: center;
    padding: 80px 20px;
    color: #6a6a7a;
  }

  .empty-state .icon {
    font-size: 50px;
    margin-bottom: 18px;
  }

  .empty-state h3 {
    color: #c9c9d6;
    font-size: 20px;
    margin-bottom: 10px;
  }

  .empty-state a {
    display: inline-block;
    margin-top: 20px;
    padding: 13px 30px;
    background: linear-gradient(135deg, #d4af37, #b8941f);
    color: #1a1a1a;
    border-radius: 5px;
    font-weight: 700;
    text-decoration: none;
    letter-spacing: 1px;
    font-size: 14px;
    transition: transform 0.2s, box-shadow 0.3s;
  }

  .empty-state a:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(212, 175, 55, 0.3);
  }

  .footer {
    text-align: center;
    padding: 30px;
    color: #6a6a7a;
    font-size: 13px;
    border-top: 1px solid rgba(212, 175, 55, 0.15);
  }

  @media (max-width: 700px) {
    .order-card {
      grid-template-columns: 70px 1fr;
    }
    .order-right {
      grid-column: 1 / -1;
      flex-direction: row;
      justify-content: space-between;
      align-items: center;
    }
  }
</style>
</head>
<body>
  <!-- Navbar -->
  <nav class="navbar">
    <a href="homePage.jsp" class="logo">Saveur</a>

    </div>
    <div class="nav-right">
      <a href="cart.jsp">&#128722; Cart</a>
      <a href="profile.jsp">&#128100; Profile</a>
    </div>
  </nav>

  <div class="page-title">
    <h1>My Orders</h1>
    <p>Track and review all your past orders</p>
  </div>

<%
		List<Order>	orders =  (List<Order>)request.getAttribute("allOrdersOfUser");
		for(Order order : orders){
%>


  <div class="orders-container">
    <!-- Order 1 -->
    <div class="order-card">
      <img src="https://images.pexels.com/photos/769289/pexels-photo-769289.jpeg?auto=compress&cs=tinysrgb&w=200" alt="Butter Chicken" class="order-img">
      <div class="order-details">
        <h3>Chicken Biriyani</h3>
        <div class="order-meta">
          <div class="meta-item"><span class="meta-label">Order ID:</span> <span class="meta-value gold"><%= order.getOrderId() %></span></div>
          <div class="meta-item"><span class="meta-label">Date:</span> <span class="meta-value"><%= order.getOrderDate() %></span></div>
          <div class="meta-item"><span class="meta-label">Payment:</span> <span class="meta-value"><%= order.getPaymentMethod() %></span></div>
        </div>
      </div>
      <div class="order-right">
        <span class="amount">&#8377; <%= order.getTotalAmount() %></span>
        <span class="status delivered"><%= order.getStatus() %></span>
        <a href="homePage.jsp" class="btn-track">REORDER</a>
      </div>
    </div>
    </div>
    <%
		}
    %>

  <footer class="footer">
    &copy; 2026 Saveur &nbsp;|&nbsp; Fine Dining Delivered
  </footer>
</body>
</html>
