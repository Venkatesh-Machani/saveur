<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.food.model.*" %>
<%@ page import="java.util.*" %>
<%
    // Single declarations - avoid duplicate-variable compile errors
    Cart cart = (Cart) session.getAttribute("cart");

    Integer restaurantIdObj = (Integer) session.getAttribute("restaurantId");
    int restaurantId = (restaurantIdObj != null) ? restaurantIdObj : 0;

    // Compute totals once in Java instead of hardcoding them in the JSX
    double subtotal = 0;
    if (cart != null && cart.getItems() != null) {
        for (CartItem item : cart.getItems().values()) {
            subtotal += item.getPrice() * item.getQuantity();
        }
    }
    double tax = (subtotal > 0) ? 15 : 0;
    double delivery = (subtotal > 0) ? 60 : 0;
    double grandTotal = subtotal + tax + delivery;
    session.setAttribute("grandTotal", grandTotal);
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Cart</title>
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

  /* ===== Cart Layout ===== */
  .cart-container {
    display: grid;
    grid-template-columns: 1fr 380px;
    gap: 40px;
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 50px 60px;
  }

  .cart-items {
    display: flex;
    flex-direction: column;
    gap: 20px;
  }

  .cart-item {
    display: flex;
    align-items: center;
    gap: 20px;
    background: linear-gradient(145deg, #1c1c28, #23233a);
    border: 1px solid rgba(212, 175, 55, 0.2);
    border-radius: 5px;
    padding: 18px;
    transition: border-color 0.3s;
  }

  .cart-item:hover {
    border-color: rgba(212, 175, 55, 0.4);
  }

  .cart-item img {
    width: 90px;
    height: 90px;
    border-radius: 5px;
    object-fit: cover;
    flex-shrink: 0;
  }

  .item-details {
    flex: 1;
  }

  .item-details h3 {
    font-size: 18px;
    color: #ffffff;
    margin-bottom: 6px;
  }

  .item-details .price {
    color: #d4af37;
    font-size: 15px;
    font-weight: 700;
  }

  .qty-control {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-top: 10px;
  }

  .qty-btn {
    width: 32px;
    height: 32px;
    background: rgba(212, 175, 55, 0.15);
    border: 1px solid rgba(212, 175, 55, 0.4);
    color: #d4af37;
    border-radius: 5px;
    font-size: 18px;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    transition: background 0.3s;
  }

  .qty-btn:hover {
    background: rgba(212, 175, 55, 0.3);
  }

  .qty-value {
    color: #ffffff;
    font-size: 16px;
    font-weight: 700;
    min-width: 24px;
    text-align: center;
  }

  .remove-btn {
    background: none;
    border: none;
    color: #c04040;
    font-size: 20px;
    cursor: pointer;
    margin-left: auto;
    transition: color 0.3s;
  }

  .remove-btn:hover { color: #ff5050; }

  /* Empty Cart */
.empty-cart-wrapper {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 70vh;
}

.empty-cart {
    width: 600px;
    max-width: 90%;
    padding: 50px 30px;
    text-align: center;
    background: linear-gradient(145deg, #1c1c28, #23233a);
    border: 1px solid rgba(212, 175, 55, 0.25);
    border-radius: 8px;
}

.empty-icon {
    font-size: 70px;
    margin-bottom: 20px;
}

.empty-cart h2 {
    color: #d4af37;
    font-size: 30px;
    margin-bottom: 15px;
    letter-spacing: 1px;
}

.empty-cart p {
    color: #c9c9d6;
    font-size: 16px;
    line-height: 1.7;
    margin-bottom: 35px;
}

.btn-restaurant {
    display: inline-block;
    padding: 14px 32px;
    background: linear-gradient(135deg, #d4af37, #b8941f);
    color: #1a1a1a;
    text-decoration: none;
    font-weight: bold;
    border-radius: 5px;
    transition: 0.3s;
}

.btn-restaurant:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 20px rgba(212,175,55,0.35);
}

  /* ===== Summary ===== */
  .summary {
    background: linear-gradient(145deg, #1c1c28, #23233a);
    border: 1px solid rgba(212, 175, 55, 0.3);
    border-radius: 5px;
    padding: 30px;
    height: fit-content;
    position: sticky;
    top: 100px;
  }

  .summary h2 {
    font-size: 22px;
    color: #d4af37;
    letter-spacing: 1px;
    margin-bottom: 24px;
    padding-bottom: 16px;
    border-bottom: 1px solid rgba(212, 175, 55, 0.2);
  }

  .summary-row {
    display: flex;
    justify-content: space-between;
    margin-bottom: 14px;
    color: #c9c9d6;
    font-size: 15px;
  }

  .summary-row.total {
    margin-top: 20px;
    padding-top: 20px;
    border-top: 1px solid rgba(212, 175, 55, 0.2);
    color: #ffffff;
    font-size: 20px;
    font-weight: 700;
  }

  .summary-row.total .amount {
    color: #d4af37;
  }

  .tax-note {
    font-size: 12px;
    color: #7a7a8a;
    margin-top: 4px;
  }

  .btn-pay {
    width: 100%;
    padding: 16px;
    margin-top: 28px;
    background: linear-gradient(135deg, #d4af37, #b8941f);
    color: #1a1a1a;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    font-weight: 700;
    letter-spacing: 1px;
    cursor: pointer;
    font-family: 'Georgia', serif;
    transition: transform 0.2s, box-shadow 0.3s;
  }

  .btn-pay:hover {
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
  .item-row {
    display: flex;
    align-items: center;
    gap: 15px;
}

.item-row p {
    margin: 0;
    font-weight: bold;
        width: 120px;
}

.item-row h3,
.item-row .price {
    margin: 0;
}

  @media (max-width: 900px) {
    .cart-container { grid-template-columns: 1fr; }
  }
</style>
</head>
<body>

<nav class="navbar">
    <a href="index.jsp" class="logo">SAVEUR</a>

    <div class="nav-right">
        <a href="profile.jsp">Profile</a>
        <a href="login.jsp">Login</a>
    </div>
</nav>

<div class="page-title">
    <h1>Your Cart</h1>
    <p>Review your order before payment</p>
</div>

<% if (cart != null && cart.getItems() != null && !cart.getItems().isEmpty()) { %>

<div class="cart-container">

    <!-- Left: Cart Items -->
    <div class="cart-items">
        <% for (CartItem item : cart.getItems().values()) { %>
        <div class="cart-item">

            <!-- NOTE: adjust getImageUrl() to whatever getter your CartItem/Menu model actually exposes -->
            <img src="<%= item.getImage() %>" alt="<%= item.getItemName() %>">

            <div class="item-details">
                <h3><%= item.getItemName() %></h3>
                <div class="price">₹<%= item.getPrice() %></div>

                <div class="qty-control">
                    <!-- Minus Button -->
                    <form action="cart" method="post" class="qty-form">
                        <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                        <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
                        <input type="hidden" name="quantity" value="<%= item.getQuantity() - 1 %>">
                        <input type="hidden" name="action" value="update">
                        <button type="submit" class="qty-btn">−</button>
                    </form>

                    <span class="qty-value"><%= item.getQuantity() %></span>

                    <!-- Plus Button -->
                    <form action="cart" method="post" class="qty-form">
                        <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                        <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
                        <input type="hidden" name="quantity" value="<%= item.getQuantity() + 1 %>">
                        <input type="hidden" name="action" value="update">
                        <button type="submit" class="qty-btn">+</button>
                    </form>
                </div>
            </div>

            <form action="cart" method="post">
                <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
                <input type="hidden" name="action" value="delete">
                <button type="submit" class="remove-btn">✖</button>
            </form>

        </div>
        <% } %>

        <!-- NOTE: adjust "Menu" to whatever your actual menu servlet/JSP is called -->
        <a href="Menu?restaurantId=<%= restaurantId %>" class="btn-restaurant" style="align-self: flex-start; margin-top: 10px;">+ Add More Items</a>
    </div>

    <!-- Right: Summary -->
    <div class="summary">
        <h2>Order Summary</h2>

        <% for (CartItem item : cart.getItems().values()) { %>
        <div class="summary-row">
            <span><%= item.getItemName() %> × <%= item.getQuantity() %></span>
            <span>₹<%= item.getPrice() * item.getQuantity() %></span>
        </div>
        <% } %>

        <div class="summary-row">
            <span>GST / Tax</span>
            <span>₹<%= tax %></span>
        </div>

        <div class="summary-row">
            <span>Delivery Charges</span>
            <span>₹<%= delivery %></span>
        </div>

        <div class="summary-row total">
            <span>Total</span>
            <span class="amount">₹<%= grandTotal %></span>
        </div>

        <form action="payment.jsp" method="post">
            <input type="hidden" name="totalAmount" value="<%= grandTotal %>">
            <button type="submit" class="btn-pay">PROCEED TO PAYMENT</button>
        </form>
    </div>

</div>

<% } else { %>

<div class="empty-cart-wrapper">
    <div class="empty-cart">
        <div class="empty-icon">🍽️</div>
        <h2>Your Cart is Empty</h2>
        <p>
            Looks like you haven't added any delicious dishes yet.
            Explore our restaurants and start your foodie journey!
        </p>
        <a href="Restaurant" class="btn-restaurant">Select Restaurant</a>
    </div>
</div>

<% } %>

<footer class="footer">
    © 2026 Saveur | Fine Dining Delivered
</footer>

</body>
</html>