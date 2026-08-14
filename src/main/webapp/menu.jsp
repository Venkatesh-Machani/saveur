<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.List, com.food.model.Menu"  %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>menu</title>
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

  /* ===== Restaurant Banner ===== */
  .banner {
    width: 100%;
    height: 320px;
    overflow: hidden;
    position: relative;
  }

  .banner img {
    width: 100%;
    height: 100%;
    object-fit: cover;
  }

  .banner-overlay {
    position: absolute;
    bottom: 0;
    left: 0;
    width: 100%;
    padding: 40px 50px;
    background: linear-gradient(180deg, transparent, rgba(13,13,18,0.9));
  }

  .banner-overlay h1 {
    font-size: 40px;
    color: #ffffff;
    letter-spacing: 2px;
    margin-bottom: 8px;
  }

  .banner-overlay p {
    color: #d4af37;
    font-size: 16px;
    letter-spacing: 1px;
  }

  .banner-meta {
    display: flex;
    gap: 20px;
    margin-top: 14px;
  }

  .banner-meta span {
    background: rgba(212, 175, 55, 0.15);
    color: #d4af37;
    padding: 5px 14px;
    border-radius: 5px;
    font-size: 13px;
    font-weight: 700;
  }

  /* ===== Section ===== */
  .section-title {
    margin: 50px 50px 30px;
  }

  .section-title h2 {
    font-size: 28px;
    color: #d4af37;
    letter-spacing: 2px;
    margin-bottom: 6px;
  }

  .section-title p {
    color: #a0a0b0;
    font-size: 14px;
  }

  /* ===== Item Grid ===== */
  .item-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
    gap: 30px;
    padding: 0 50px 50px;
    max-width: 1400px;
    margin: 0 auto;
  }

  .item-card {
    background: linear-gradient(145deg, #1c1c28, #23233a);
    border: 1px solid rgba(212, 175, 55, 0.2);
    border-radius: 5px;
    overflow: hidden;
    transition: transform 0.3s, box-shadow 0.3s, border-color 0.3s;
  }

  .item-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 15px 40px rgba(0,0,0,0.5);
    border-color: rgba(212, 175, 55, 0.5);
  }

  .item-img {
    width: 100%;
    aspect-ratio: 1/1;
    object-fit: cover;
    display: block;
  }

  .item-info {
    padding: 18px 20px;
  }

  .item-info h3 {
    font-size: 18px;
    color: #ffffff;
    margin-bottom: 6px;
  }

  .item-desc {
    color: #a0a0b0;
    font-size: 12px;
    margin-bottom: 12px;
  }

  .item-meta {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 14px;
  }

  .price { color: #d4af37; font-size: 16px; font-weight: 700; }
  .rating {
    background: rgba(212, 175, 55, 0.15);
    color: #d4af37;
    padding: 4px 10px;
    border-radius: 5px;
    font-size: 12px;
    font-weight: 700;
  }

  .item-actions {
    display: flex;
    gap: 10px;
  }

  .btn-action {
    flex: 1;
    padding: 10px;
    border: none;
    border-radius: 5px;
    font-size: 13px;
    font-weight: 700;
    cursor: pointer;
    letter-spacing: 0.5px;
    font-family: 'Georgia', serif;
    transition: background 0.3s, transform 0.2s;
  }

  .btn-wishlist {
    background: rgba(212, 175, 55, 0.1);
    color: #d4af37;
    border: 1px solid rgba(212, 175, 55, 0.4);
  }

  .btn-wishlist:hover {
    background: rgba(212, 175, 55, 0.25);
  }

  .btn-cart {
    background: linear-gradient(135deg, #d4af37, #b8941f);
    color: #1a1a1a;
  }

  .btn-cart:hover {
    transform: translateY(-1px);
  }

  /* ===== Recommended ===== */
  .recommend {
    border-top: 1px solid rgba(212, 175, 55, 0.15);
    padding: 0 50px 60px;
    max-width: 1400px;
    margin: 0 auto;
  }

  .footer {
    text-align: center;
    padding: 30px;
    color: #6a6a7a;
    font-size: 13px;
    border-top: 1px solid rgba(212, 175, 55, 0.15);
  }
</style>
</head>
<body>
  <!-- Navbar -->
  <nav class="navbar">
    <a href="Restaurant" class="logo">SAVEUR</a>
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
      <a href="profile.jsp">&#128100; Profile</a>
      <a href="login.jsp" class="btn-login">LOGIN</a>
    </div>
  </nav>

  <!-- Restaurant Banner -->
  <div class="banner">
    <img src="images&photos/Saveur.png" alt="The Royal Spice">
    <div class="banner-overlay">
      <h1>Select Your Orders</h1>
      <p>&nbsp;&middot;&nbsp;  Quality & Tasty Food</p>
      <div class="banner-meta">
        <span>Delivery On Time</span>
        <span>From Top Restaurants</span>
      </div>
    </div>
  </div>

  <!-- Menu Items -->
  <div class="section-title">
    <h2>Menu</h2>
    <p>Signature dishes crafted by master chefs</p>
  </div>

  <div class="item-grid">
  <% List<Menu> allMenu = (List<Menu>)request.getAttribute("allMenu");
       for(Menu menu : allMenu){
  %>
    <!-- Item 1 -->
    <div class="item-card">
      <img src=<%=menu.getImagePath() %> alt="Butter Chicken" class="item-img">
      <div class="item-info">
        <h3><%=menu.getItemName()%></h3>
        <div class="item-desc"><%= menu.getDescription() %></div>
        <div class="item-meta">
          <span class="price">&#8377; <%= menu.getPrice() %></span>
        </div>
        <div class="item-actions">
          <form action="cart" method="post">
          <input type="hidden" name="image" value="<%= menu.getImagePath()%>">
	          <input type="hidden" name="menuId" value="<%=menu.getMenuId() %>">
	          <input type="hidden" name="restaurantId" value="<%= menu.getRestaurantId() %>">
	          <input type="hidden" name="price" value="<%= menu.getPrice() %>">
	          <input type="hidden" name="quantity" value=1>
	          <input type="hidden" name = "action" value="add">
         	 <button class="btn-action btn-cart">&#128722; Add to Cart</button>
          </form>
        </div>
      </div>
    </div>
    <%
       }
    %>

</div>
  <!-- Recommended Similar Items -->
  <div class="recommend">
    <div class="section-title" style="margin: 50px 0 30px;">
      <h2>You May Also Like</h2>
      <p>Recommended dishes & restaurants similar to your selection</p>
    </div>

    <div class="item-grid" style="padding: 0;">
      <a href="restaurant.jsp" class="item-card" style="text-decoration:none;color:inherit;">
        <img src="https://images.pexels.com/photos/533325/pexels-photo-533325.jpeg?auto=compress&cs=tinysrgb&w=600" alt="Dragon Wok" class="item-img">
        <div class="item-info">
          <h3>Dragon Wok</h3>
          <div class="item-desc">Chinese &nbsp;&middot;&nbsp; Asian fusion</div>
          <div class="item-meta">
            <span class="price">&#8377; 700 for two</span>
            <span class="rating">&#9733; 4.5</span>
          </div>
        </div>
      </a>

      <a href="restaurant.jsp" class="item-card" style="text-decoration:none;color:inherit;">
        <img src="https://images.pexels.com/photos/461198/pexels-photo-461198.jpeg?auto=compress&cs=tinysrgb&w=600" alt="Tandoor Nights" class="item-img">
        <div class="item-info">
          <h3>Tandoor Nights</h3>
          <div class="item-desc">Indian &nbsp;&middot;&nbsp; Tandoor special</div>
          <div class="item-meta">
            <span class="price">&#8377; 800 for two</span>
            <span class="rating">&#9733; 4.7</span>
          </div>
        </div>
      </a>

      <a href="restaurant.jsp" class="item-card" style="text-decoration:none;color:inherit;">
        <img src="https://images.pexels.com/photos/127379/pexels-photo-127379.jpeg?auto=compress&cs=tinysrgb&w=600" alt="Tandoori Platter" class="item-img">
        <div class="item-info">
          <h3>Tandoori Platter</h3>
          <div class="item-desc">Assorted grilled specialties</div>
          <div class="item-meta">
            <span class="price">&#8377; 450</span>
            <span class="rating">&#9733; 4.8</span>
          </div>
        </div>
      </a>

      <a href="restaurant.jsp" class="item-card" style="text-decoration:none;color:inherit;">
        <img src="https://images.pexels.com/photos/315755/pexels-photo-315755.jpeg?auto=compress&cs=tinysrgb&w=600" alt="Mexican Fiesta" class="item-img">
        <div class="item-info">
          <h3>Mexican Fiesta</h3>
          <div class="item-desc">Mexican &nbsp;&middot;&nbsp; Tex-Mex</div>
          <div class="item-meta">
            <span class="price">&#8377; 300</span>
            <span class="rating">&#9733; 4.4</span>
          </div>
        </div>
      </a>
    </div>
  </div>

  <footer class="footer">
    &copy; 2026 Saveur &nbsp;|&nbsp; Fine Dining Delivered
  </footer>
</body>
</html>
