<%@ page import="java.sql.*" %>
<%@ page import="com.grocery.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String searchTerm = request.getParameter("search");
    boolean isSearchActive = searchTerm != null && !searchTerm.trim().isEmpty();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fresh Grocery Store</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&family=Fraunces:wght@700;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/index.css">
</head>
<body>

<!-- NAVBAR -->
<nav class="site-nav">
    <div class="container-box nav-inner">
        <a class="brand-link" href="index.jsp">
            <span class="brand-icon">🌿</span>
            <span class="brand-name">Fresh<span>Grocery</span></span>
        </a>

        <form class="search-form" method="get" action="index.jsp">
            <i class="bi bi-search"></i>
            <input type="search" name="search" placeholder="Search products..."
                   value="<%= searchTerm != null ? searchTerm : "" %>">
            <button type="submit">Search</button>
        </form>

        <div class="nav-actions">
            <a href="cart.jsp" class="btn btn-cart"><i class="bi bi-cart3"></i> Cart</a>
            <a href="login.jsp" class="btn btn-logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
        </div>
    </div>
</nav>

<!-- HERO -->
<% if (!isSearchActive) { %>
<section class="hero">
    <div class="container-box hero-content">
        <span class="hero-badge">Farm Fresh • Free Delivery Today</span>
        <h1>Your daily dose of <span>fresh & healthy</span></h1>
        <p>Hand-picked grocery products delivered to your doorstep.</p>
    </div>
</section>
<% } %>

<!-- PRODUCTS -->
<main class="container-box main-section">
    <div class="section-head">
        <h2><%= isSearchActive ? "Search Results" : "Available Products" %></h2>
    </div>

    <% if (isSearchActive) { %>
        <div class="search-info">
            Searching for: <strong><%= searchTerm %></strong>
            <a href="index.jsp">Clear</a>
        </div>
    <% } %>

    <div class="products-grid">
        <%
        try {
            Connection con = DBConnection.getConnection();
            Statement st = con.createStatement();
            ResultSet rs;

            if (isSearchActive) {
                String searchQuery =
                    "SELECT * FROM products WHERE LOWER(name) LIKE LOWER('%" + searchTerm + "%') " +
                    "OR LOWER(category) LIKE LOWER('%" + searchTerm + "%') " +
                    "OR LOWER(description) LIKE LOWER('%" + searchTerm + "%')";
                rs = st.executeQuery(searchQuery);
            } else {
                rs = st.executeQuery("SELECT * FROM products");
            }

            boolean hasProducts = false;

            while (rs.next()) {
                hasProducts = true;
                int id = rs.getInt("id");
        %>

        <div class="product-card">
            <div class="product-image">
                <img src="images/<%= rs.getString("image") %>"
                     alt="<%= rs.getString("name") %>"
                     onerror="this.src='https://via.placeholder.com/300x200?text=Grocery'">
                <span class="badge-category"><%= rs.getString("category") %></span>
            </div>

            <div class="product-body">
                <h3><%= rs.getString("name") %></h3>
                <p><%= rs.getString("description") %></p>

                <div class="product-meta">
                    <div class="price">₹<%= rs.getDouble("price") %><span>/kg</span></div>
                    <div class="rating"><i class="bi bi-star-fill"></i> 4.8</div>
                </div>

                <div class="cart-ctrl" id="cart-<%= id %>">
                    <button class="btn-add-cart" onclick="addToCart(<%= id %>)">
                        <i class="bi bi-cart-plus"></i> Add to Cart
                    </button>
                </div>
            </div>
        </div>

        <%
            }

            if (!hasProducts) {
        %>
            <div class="no-results">
                <i class="bi bi-emoji-frown"></i>
                <p>No products found for "<strong><%= searchTerm %></strong>"</p>
                <a href="index.jsp">Browse All Products</a>
            </div>
        <%
            }

            rs.close();
            st.close();
            con.close();

        } catch (Exception e) {
            out.println(e);
        }
        %>
    </div>
</main>

<footer class="footer">
    <div class="container-box footer-grid">

        <!-- Brand -->
        <div class="footer-col">
            <h3 class="footer-brand">🌿 FreshGrocery</h3>
            <p>Your daily fresh grocery partner. Farm to home with love and quality.</p>
        </div>

        <!-- Links -->
        <div class="footer-col">
            <h4>Quick Links</h4>
            <ul>
                <li><a href="index.jsp">Home</a></li>
                <li><a href="#">Products</a></li>
                <li><a href="cart.jsp">Cart</a></li>
                <li><a href="login.jsp">Login</a></li>
            </ul>
        </div>

        <!-- Contact -->
        <div class="footer-col">
            <h4>Contact</h4>
            <p><i class="bi bi-geo-alt"></i> Pune, India</p>
            <p><i class="bi bi-telephone"></i> +91 9876543210</p>
            <p><i class="bi bi-envelope"></i> support@freshgrocery.com</p>
        </div>

    </div>

    <div class="footer-bottom">
        &copy; 2026 FreshGrocery. All rights reserved.
    </div>
</footer>

<script>
function addToCart(id) {
    fetch("UpdateCartServlet?id=" + id + "&action=add")
        .then(response => response.text())
        .then(data => {
            document.getElementById("cart-" + id).innerHTML =
                '<div class="qty-stepper">' +
                '<button class="qty-dec" onclick="decrease(' + id + ')">-</button>' +
                '<span id="qty-' + id + '">1</span>' +
                '<button class="qty-inc" onclick="increase(' + id + ')">+</button>' +
                '</div>';
        });
}

function increase(id) {
    let qty = document.getElementById("qty-" + id);
    let count = parseInt(qty.innerText);
    count++;
    qty.innerText = count;
    fetch("UpdateCartServlet?id=" + id + "&action=update&qty=" + count);
}

function decrease(id) {
    let qty = document.getElementById("qty-" + id);
    let count = parseInt(qty.innerText);
    count--;

    if (count <= 0) {
        document.getElementById("cart-" + id).innerHTML =
            '<button class="btn-add-cart" onclick="addToCart(' + id + ')">' +
            '<i class="bi bi-cart-plus"></i> Add to Cart</button>';
        fetch("UpdateCartServlet?id=" + id + "&action=remove");
        return;
    }

    qty.innerText = count;
    fetch("UpdateCartServlet?id=" + id + "&action=update&qty=" + count);
}
</script>

</body>
</html>