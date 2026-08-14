<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Payment</title>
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

  /* ===== Payment Layout ===== */
  .payment-container {
    display: grid;
    grid-template-columns: 1fr 400px;
    gap: 40px;
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 50px 60px;
  }

  .payment-section {
    background: linear-gradient(145deg, #1c1c28, #23233a);
    border: 1px solid rgba(212, 175, 55, 0.2);
    border-radius: 5px;
    padding: 30px;
    margin-bottom: 24px;
  }

  .payment-section h2 {
    font-size: 20px;
    color: #d4af37;
    letter-spacing: 1px;
    margin-bottom: 20px;
    padding-bottom: 14px;
    border-bottom: 1px solid rgba(212, 175, 55, 0.2);
  }

  .upi-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 15px;
}

.upi-option {
    position: relative;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 12px;
    padding: 20px;
    border: 2px solid rgba(212,175,55,0.25);
    border-radius: 8px;
    background: rgba(255,255,255,0.04);
    cursor: pointer;
    transition: 0.3s;
    color: white;
    text-align: center;
}

.upi-option:hover {
    border-color: #d4af37;
    background: rgba(212,175,55,0.10);
    transform: translateY(-3px);
}

/* Hide radio button */
.upi-option input[type="radio"] {
    display: none;
}

/* Selected payment method */
.upi-option input[type="radio"]:checked + .upi-logo {
    transform: scale(1.1);
}

.upi-option:has(input[type="radio"]:checked) {
    border: 2px solid #d4af37;
    background: rgba(212,175,55,0.18);
    box-shadow: 0 0 12px rgba(212,175,55,0.4);
}

/* Payment app logo */
.upi-logo {
    width: 60px;
    height: 60px;
    object-fit: contain;
    transition: transform 0.3s;
}

.upi-option span {
    font-size: 14px;
    font-weight: 600;
}

body {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    background: #0d0d12;
}

.page-title {
    text-align: center;
    margin: 40px 0 30px;
}

.page-title h1 {
    color: #d4af37;
    font-size: 36px;
    margin-bottom: 10px;
}

.page-title p {
    color: #bdbdc7;
}

.main-wrapper {
    width: 100%;
    display: flex;
    justify-content: center;
    padding: 0 20px 50px;
    flex: 1;
}

.payment-container {
    width: 100%;
    max-width: 1200px;
    display: grid;
    grid-template-columns: 1fr 400px;
    gap: 40px;
    align-items: flex-start;
}

  /* ===== Address Section ===== */
  .address-section {
    background: linear-gradient(145deg, #1c1c28, #23233a);
    border: 1px solid rgba(212, 175, 55, 0.3);
    border-radius: 5px;
    padding: 30px;
    height: fit-content;
    position: sticky;
    top: 100px;
  }

  .address-section h2 {
    font-size: 20px;
    color: #d4af37;
    letter-spacing: 1px;
    margin-bottom: 20px;
    padding-bottom: 14px;
    border-bottom: 1px solid rgba(212, 175, 55, 0.2);
  }

  .form-group {
    margin-bottom: 18px;
  }

  .form-group label {
    display: block;
    color: #c9c9d6;
    font-size: 13px;
    margin-bottom: 8px;
  }

  .form-group input,
  .form-group select,
  .form-group textarea {
    width: 100%;
    padding: 12px 14px;
    background: rgba(255, 255, 255, 0.04);
    border: 1px solid rgba(212, 175, 55, 0.25);
    border-radius: 5px;
    color: #ffffff;
    font-size: 14px;
    outline: none;
    font-family: 'Georgia', serif;
    transition: border-color 0.3s;
  }
  select {
    background: #2a2a3d;
    color: white;
}

select option {
    background: #2a2a3d;
    color: white;
}

  .form-group input:focus,
  .form-group select:focus,
  .form-group textarea:focus {
    border-color: #d4af37;
  }

  .form-group input::placeholder,
  .form-group textarea::placeholder {
    color: #6a6a7a;
  }

  .form-group textarea {
    resize: vertical;
    min-height: 70px;
  }

  .order-total {
    display: flex;
    justify-content: space-between;
    margin: 20px 0;
    padding: 16px 0;
    border-top: 1px solid rgba(212, 175, 55, 0.2);
    border-bottom: 1px solid rgba(212, 175, 55, 0.2);
    font-size: 18px;
    font-weight: 700;
  }

  .order-total .amount {
    color: #d4af37;
  }

  .btn-proceed {
    width: 100%;
    padding: 16px;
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

  .btn-proceed:hover {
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

 @media(max-width:768px){
    .payment-container{
        flex-direction:column;
    }
}
</style>
</head>
<body>
<!-- Navbar -->
<nav class="navbar">
    <a href="Restaurant" class="logo">SAVEUR</a>
    <div class="nav-right">
        <a href="cart.jsp">&#128722; Cart</a>
        <a href="profile.jsp">&#128100; Profile</a>
        <a href="login.jsp" class="btn-login">LOGIN</a>
    </div>
</nav>

<div class="page-title">
    <h1>Payment</h1>
    <p>Choose your preferred payment method & Delivery Address</p>
</div>

<div class="main-wrapper">

    <!-- ONE FORM STARTS HERE -->
    <form action="paymentSuccess.jsp" method="post">

        <!-- Hidden field for Total Amount -->
        <input type="hidden" name="totalAmount"
            value="<%= session.getAttribute("grandTotal") %>">

        <div class="payment-container">

            <!-- Left Side : Payment Methods -->
            <div class="payment-section">

                <h2>&#128179; Choose Payment Method</h2>

                <div class="upi-grid">

                    <label class="upi-option">
                        <input type="radio" name="paymentMethod" value="Google Pay" required>
                        <img src="images&photos/google pay.png" class="upi-logo">
                        <span>Google Pay</span>
                    </label>

                    <label class="upi-option">
                        <input type="radio" name="paymentMethod" value="PhonePe">
                        <img src="images&photos/phone pay.png" class="upi-logo">
                        <span>PhonePe</span>
                    </label>

                    <label class="upi-option">
                        <input type="radio" name="paymentMethod" value="Paytm">
                        <img src="images&photos/paytm.png" class="upi-logo">
                        <span>Paytm</span>
                    </label>

                    <label class="upi-option">
                        <input type="radio" name="paymentMethod" value="Cred UPI">
                        <img src="images&photos/cred upi.png" class="upi-logo">
                        <span>Cred UPI</span>
                    </label>

                    <label class="upi-option">
                        <input type="radio" name="paymentMethod" value="Amazon Pay">
                        <img src="images&photos/amazon pay.png" class="upi-logo">
                        <span>Amazon Pay</span>
                    </label>

                    <label class="upi-option">
                        <input type="radio" name="paymentMethod" value="BHIM UPI">
                        <img src="images&photos/bhmi upi.png" class="upi-logo">
                        <span>BHIM UPI</span>
                    </label>

                    <label class="upi-option">
                        <input type="radio" name="paymentMethod" value="Cash On Delivery">
                        <img src="images&photos/COD.jfif" class="upi-logo">
                        <span>Cash On Delivery</span>
                    </label>

                </div>

            </div>

            <!-- Right Side : Delivery Address -->
            <div class="address-section">

                <h2>&#128205; Delivery Address</h2>

                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="name" placeholder="John Doe" required>
                </div>

                <div class="form-group">
                    <label>Phone Number</label>
                    <input type="tel"
                           name="phone"
                           placeholder="9876543210"
                           pattern="[0-9]{10}"
                           maxlength="10"
                           required>
                </div>

                <div class="form-group">
                    <label>Full Address</label>
                    <textarea name="address"
                              placeholder="House No, Street, Area"
                              required></textarea>
                </div>

                <div class="form-group">
                    <label>City</label>
                    <select name="city" required>
                        <option value="">Select City</option>
                        <option>Mumbai</option>
                        <option>Delhi</option>
                        <option>Bangalore</option>
                        <option>Hyderabad</option>
                        <option>Chennai</option>
                        <option>Kolkata</option>
                        <option>Andhra Pradesh</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Pincode</label>
                    <input type="text"
                           name="pincode"
                           placeholder="560001"
                           pattern="[0-9]{6}"
                           maxlength="6"
                           required>
                </div>

                <div class="order-total">
                    <span>Total Payable</span>
                    <span class="amount">
                        &#8377; <%= session.getAttribute("grandTotal") %>
                    </span>
                </div>

                <button type="submit" class="btn-proceed">
                    PROCEED TO PAY
                </button>

            </div>

        </div>

    </form>
    <!-- FORM ENDS HERE -->
</div>
  <footer class="footer">
    &copy; 2026 Saveur &nbsp;|&nbsp; Fine Dining Delivered
  </footer>
  </div>
</body>
</html>
