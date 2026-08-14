<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import= "java.util.List, com.food.model.Restaurant" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodStreet - Home</title>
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

  .search-bar input::placeholder {
    color: #7a7a8a;
  }

  .search-icon {
    color: #d4af37;
    margin-right: 8px;
    font-size: 16px;
  }

  .categories {
    display: flex;
    gap: 22px;
  }

  .categories a {
    color: #c9c9d6;
    text-decoration: none;
    font-size: 14px;
    letter-spacing: 0.5px;
    transition: color 0.3s;
  }

  .categories a:hover {
    color: #d4af37;
  }

  .nav-right {
    display: flex;
    align-items: center;
    gap: 24px;
  }

  .nav-right a {
    color: #c9c9d6;
    text-decoration: none;
    font-size: 15px;
    display: flex;
    align-items: center;
    gap: 6px;
    transition: color 0.3s;
  }

  .nav-right a:hover {
    color: #d4af37;
  }

  .nav-icon {
    font-size: 18px;
  }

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

  /* ===== Hero Section ===== */
  .hero {
    width: 100%;
    aspect-ratio: 16/9;
    overflow: hidden;
    position: relative;
    background: #000;
  }

  .hero video {
    width: 100%;
    height: 100%;
    object-fit: cover;
  }

  .hero-overlay {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: linear-gradient(180deg, rgba(13,13,18,0.3) 0%, rgba(13,13,18,0.7) 100%);
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    text-align: center;
  }

  .hero-overlay h2 {
    font-size: 52px;
    color: #ffffff;
    letter-spacing: 3px;
    margin-bottom: 16px;
    text-shadow: 0 4px 30px rgba(0,0,0,0.6);
  }

  .hero-overlay p {
    font-size: 18px;
    color: #d4af37;
    letter-spacing: 2px;
  }

  /* ===== Section Title ===== */
  .section-title {
    text-align: center;
    margin: 60px 0 40px;
  }

  .section-title h2 {
    font-size: 32px;
    color: #d4af37;
    letter-spacing: 2px;
  }

  .section-title p {
    color: #a0a0b0;
    margin-top: 10px;
    font-size: 15px;
    letter-spacing: 1px;
  }

/* Restaurant Card */
.restaurant-grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(300px,1fr));
    gap:25px;
    padding:30px 50px;
}

.restaurant-card{
    background:#1c1c28;
    border:1px solid rgba(212,175,55,.2);
    border-radius:8px;
    overflow:hidden;
    transition:.3s;
}

.restaurant-card:hover{
    transform:translateY(-5px);
    box-shadow:0 10px 25px rgba(0,0,0,.4);
}

.restaurant-img{
    width:100%;
    height:220px;
    object-fit:cover;
}

.restaurant-info{
    padding:15px;
}

.restaurant-info h3{
    color:#d4af37;
    margin-bottom:10px;
    font-size:22px;
}

.cuisine{
    color:#ddd;
    margin-bottom:10px;
    font-size:15px;
}

.restaurant-details{
    margin-bottom:18px;
}

.restaurant-details p{
    margin:6px 0;
    color:#ccc;
    font-size:14px;
}

.restaurant-details strong{
    color:#d4af37;
}


.nav-dropdown {
    padding: 8px 12px;
    font-size: 16px;
    border: gold;
    background: #1c1c28;
    color: white;        /* Match your navbar text color */
    cursor: pointer;
    outline: none;
}

.nav-dropdown option {
    color: white;        /* Dropdown list text */
}

/* View Menu Button */
.view-menu-btn{
    display:block;
    width:100%;
    text-align:center;
    padding:12px;
    background:linear-gradient(135deg,#d4af37,#b8941f);
    color:#111;
    text-decoration:none;
    font-size:15px;
    font-weight:bold;
    border-radius:5px;
    transition:all .3s ease;
}

.view-menu-btn:hover{
    background:linear-gradient(135deg,#e5c158,#c79d22);
    transform:translateY(-2px);
    box-shadow:0 6px 15px rgba(212,175,55,.35);
}
</style>
</head>
<body>
  <!-- Navbar -->
  <nav class="navbar">
    <a href="homePage.jsp" class="logo">SAVEUR</a>

    <div class="nav-center">
      <div class="search-bar">
        <span class="search-icon">&#128269;</span>
        <input type="text" placeholder="Search restaurants or dishes...">
      </div>
      <div class="categories">
        <a href="#">Veg</a>
        <a href="#">Non-Veg</a>
        <a href="#">Desserts</a>
        <a href="#">Beverages</a>
      </div>
    </div>

   <div class="nav-right">
    <a href="cart.jsp">&#128722; Cart</a>

    <select class="nav-dropdown" onchange="location = this.value;">
        <option value="profile.jsp">Profile</option>
        <option value="myOrders">My Orders</option>
    </select>

    <a href="login.jsp" class="btn-login">LOGIN</a>
    <a href="signup.jsp" class="btn-login">Sign in</a>
</div>
  </nav>

  <!-- Hero Section with looping muted video -->
  <section class="hero">
    <video autoplay muted loop playsinline >
      <source src="images&photos/herosection.mp4" type="video/mp4">
    </video>
    <div class="hero-overlay">
      <h2>SAVEUR</h2>
      <p>WHERE TASTE MEET YOUR EXPECTATION</p>
    </div>
  </section>

  <!-- Restaurant Listings -->
  <div class="section-title">
    <h2>Featured Restaurants</h2>
    <p>Handpicked luxury dining experiences</p>
  </div>

<div class="restaurant-grid">

<%
List<Restaurant> restaurant = (List<Restaurant>)request.getAttribute("allRestaurants");

for(Restaurant res : restaurant){
%>

    <div class="restaurant-card">

        <img src="<%=res.getImagePath()%>" class="restaurant-img"
             alt="<%=res.getRes_name()%>">

        <div class="restaurant-info">

            <h3><%=res.getRes_name()%></h3>

            <p class="cuisine"><%=res.getCusineType()%></p>

            <div class="restaurant-details">
                <p><strong>⭐ Rating:</strong> <%=res.getRating()%></p>
                <p><strong>🛵 Delivery Time:</strong> <%=res.getDeliveryTime()%></p>
                <p><strong>📍 Address:</strong> <%=res.getAddress()%></p>
            </div>

            <a href="Menu?restaurantId=<%=res.getRestaurantID()%>" class="view-menu-btn">
                View Menu
            </a>

        </div>

    </div>

<%
}
%>

</div>
  <footer class="footer">
    &copy; 2026 Savur &nbsp;|&nbsp; Fine Dining Delivered
  </footer>
</body>
</html>
