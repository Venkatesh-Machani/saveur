<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.food.model.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Order Successful</title>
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

  .success-container {
    width: 100%;
    max-width: 500px;
    background: linear-gradient(145deg, #1c1c28, #23233a);
    border: 1px solid rgba(212, 175, 55, 0.3);
    border-radius: 12px;
    padding: 60px 40px;
    text-align: center;
    box-shadow: 0 20px 60px rgba(0,0,0,0.6), 0 0 40px rgba(212,175,55,0.08);
  }

  .tick-circle {
    width: 110px;
    height: 110px;
    margin: 0 auto 30px;
    border-radius: 50%;
    background: linear-gradient(135deg, #d4af37, #b8941f);
    display: flex;
    align-items: center;
    justify-content: center;
    box-shadow: 0 10px 40px rgba(212, 175, 55, 0.35);
    position: relative;
  }

  .tick-circle svg {
    width: 60px;
    height: 60px;
  }

  .tick-circle .tick-path {
    stroke: #1a1a1a;
    stroke-width: 5;
    fill: none;
    stroke-linecap: round;
    stroke-linejoin: round;
    stroke-dasharray: 100;
    stroke-dashoffset: 100;
  }

  .success-container h1 {
    font-size: 34px;
    color: #d4af37;
    letter-spacing: 2px;
    margin-bottom: 14px;
  }

  .success-container p {
    color: #c9c9d6;
    font-size: 16px;
    line-height: 1.6;
    margin-bottom: 30px;
  }

  .order-info {
    background: rgba(255, 255, 255, 0.04);
    border: 1px solid rgba(212, 175, 55, 0.2);
    border-radius: 5px;
    padding: 24px;
    margin-bottom: 30px;
    text-align: left;
  }

  .order-info-row {
    display: flex;
    justify-content: space-between;
    margin-bottom: 12px;
    color: #c9c9d6;
    font-size: 14px;
  }

  .order-info-row:last-child {
    margin-bottom: 0;
    padding-top: 12px;
    border-top: 1px solid rgba(212, 175, 55, 0.2);
    color: #ffffff;
    font-weight: 700;
  }

  .order-info-row .value {
    color: #d4af37;
  }

  .btn-home {
    display: inline-block;
    padding: 15px 40px;
    background: linear-gradient(135deg, #d4af37, #b8941f);
    color: #1a1a1a;
    border: none;
    border-radius: 5px;
    font-size: 15px;
    font-weight: 700;
    letter-spacing: 1px;
    text-decoration: none;
    cursor: pointer;
    font-family: 'Georgia', serif;
    transition: transform 0.2s, box-shadow 0.3s;
  }

  .btn-home:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(212, 175, 55, 0.3);
  }

  .btn-secondary {
    display: block;
    margin: 16px auto 0;
    color: #a0a0b0;
    font-size: 14px;
    text-decoration: none;
    transition: color 0.3s;
  }

  .btn-secondary:hover {
    color: #d4af37;
  }
  
  .h2-style{
    color: gold;
    font-size: 24px;
    font-weight: bold;
}
/* Button container */
.button-group{
    margin-top:20px;
    text-align:center;
}

/* Same width for both buttons */
.btn-home{
    display:block;
    width:250px;
    margin:0 auto;
}

/* Space between Track Order and Back to Home */
.button-group + .button-group{
    margin-top:15px;
}

</style>
</head>
<body>
<div class="success-container">

    <!-- Success Icon -->
    <div class="tick-circle">
        <svg viewBox="0 0 60 60">
            <polyline class="tick-path" points="15,32 26,43 46,20"/>
        </svg>
    </div>

    <%
        User user = (User) session.getAttribute("user");
        String paymentMethod = (String) session.getAttribute("paymentMethod");
        double total = (double) session.getAttribute("grandTotal");
    %>

    <!-- Heading -->
    <h1>Order Successful</h1>

    <p>Thank you for ordering with Saveur</p>

    <h2 class="h2-style"><%= user.getUserName() %></h2>

    <p>Your delicious meal is being prepared with care.</p>

    <!-- Order Details -->
    <div class="order-info">

        <div class="order-info-row">
            <span>Estimated Delivery</span>
            <span class="value">30 minutes</span>
        </div>

        <div class="order-info-row">
            <span>Payment Method</span>
            <span class="value"><%= paymentMethod %></span>
        </div>

        <div class="order-info-row">
            <span>Amount Paid</span>
            <span class="value">&#8377; <%= total %></span>
        </div>

    </div>
<form action="myOrders" method="post">
    <!-- Track Order -->
    <div class="button-group">
   <button type="button" class="btn-home">TRACK YOUR ORDER</button>
    </div>
</form>>

    <%
        session.removeAttribute("grandTotal");
        session.removeAttribute("paymentMethod");
    %>

    <!-- Back to Home -->
    <div class="button-group">
        <a href="Restaurant" class="btn-home">BACK TO HOME</a>
    </div>

</div>
</body>
</html>
