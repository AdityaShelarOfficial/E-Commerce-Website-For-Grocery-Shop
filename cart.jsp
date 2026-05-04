<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.grocery.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Cart — FreshGrocery</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800;900&family=Fraunces:ital,wght@0,700;0,800;1,700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/cart.css">
</head>
<body>

<!-- ══════════════════════════════
     NAVBAR
══════════════════════════════ -->
<nav class="site-nav">
    <div class="nav-inner">
        <a class="brand-link" href="index.jsp">
            <div class="brand-leaf">🌿</div>
            <div class="brand-name">Fresh<span>Grocery</span></div>
        </a>
        <div class="nav-right">
            <a href="index.jsp" class="back-btn">
                <i class="bi bi-arrow-left"></i> Continue Shopping
            </a>
        </div>
    </div>
</nav>

<!-- ══════════════════════════════
     PAGE HEADER BAND
══════════════════════════════ -->
<section class="page-band">
    <div class="band-inner">
        <div class="band-label">🛒 Your Order</div>
        <h1 class="band-title">Shopping <em>Cart</em></h1>
    </div>
</section>

<!-- ══════════════════════════════
     MAIN CONTENT
══════════════════════════════ -->

<%
Map<Integer,Integer> cart =
    (Map<Integer,Integer>) session.getAttribute("cart");

double total = 0;
int itemCount = 0;

if (cart != null && !cart.isEmpty()) {
    itemCount = cart.values().stream().mapToInt(Integer::intValue).sum();
}
%>

<div class="cart-wrap">

    <!-- ── CART ITEMS PANEL ── -->
    <div class="cart-panel">

        <div class="panel-head">
            <h3>Cart Items</h3>
            <span class="item-count"><%= itemCount %> item<%= itemCount != 1 ? "s" : "" %></span>
        </div>

        <table class="cart-table">
            <thead>
                <tr>
                    <th>Product</th>
                    <th>Price / kg</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                </tr>
            </thead>
            <tbody>

<%
if (cart != null && !cart.isEmpty()) {

    Connection con = DBConnection.getConnection();

    for (Integer productId : cart.keySet()) {

        int qty = cart.get(productId);

        PreparedStatement ps = con.prepareStatement(
            "select * from products where id=?");
        ps.setInt(1, productId);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            String name     = rs.getString("name");
            double price    = rs.getDouble("price");
            double subTotal = price * qty;
            total += subTotal;
%>
                <tr>
                    <td>
                        <div class="prod-cell">
                            <div class="prod-icon">🥦</div>
                            <div>
                                <div class="prod-name"><%= name %></div>
                                <div class="prod-tag">Fresh · Per kg</div>
                            </div>
                        </div>
                    </td>
                    <td>
                        <span class="price-cell">₹<%= price %></span>
                    </td>
                    <td>
                        <span class="qty-pill"><%= qty %> kg</span>
                    </td>
                    <td>
                        <span class="subtotal-cell">₹<%= subTotal %></span>
                    </td>
                </tr>
<%
        }
    }

} else {
%>
                <tr>
                    <td colspan="4">
                        <div class="empty-state">
                            <div class="empty-icon">🛒</div>
                            <h4>Your cart is empty</h4>
                            <p>Looks like you haven't added anything yet.<br>Browse our fresh products and start shopping!</p>
                            <a href="index.jsp" class="btn-checkout" style="max-width:200px; margin:0 auto; display:flex; text-decoration:none;">
                                <i class="bi bi-bag-plus"></i> Shop Now
                            </a>
                        </div>
                    </td>
                </tr>
<%
}
%>
            </tbody>
        </table>
    </div>

    <!-- ── ORDER SUMMARY SIDEBAR ── -->
    <div class="summary-card">

        <div class="summary-head">
            <h3>Order Summary</h3>
        </div>

        <div class="summary-body">

            <div class="summary-row">
                <span class="label">Subtotal (<%= itemCount %> items)</span>
                <span class="value">₹<%= total %></span>
            </div>
            <div class="summary-row free">
                <span class="label">Delivery</span>
                <span class="value"><i class="bi bi-check-circle-fill"></i> Free</span>
            </div>
            <div class="summary-row">
                <span class="label">Taxes &amp; Fees</span>
                <span class="value">₹0.00</span>
            </div>

            <div class="summary-divider"></div>

            <div class="summary-total">
                <span class="t-label">Total</span>
                <span class="t-value">₹<%= total %></span>
            </div>

            <div class="savings-badge">
                <i class="bi bi-tag-fill"></i>
                You're saving ₹0 with free delivery today!
            </div>

            <a href="checkout.jsp" class="btn-checkout">
                <i class="bi bi-lock-fill"></i> Proceed to Checkout
            </a>

            <a href="index.jsp" class="btn-continue">
                <i class="bi bi-arrow-left"></i> Continue Shopping
            </a>

            <div class="trust-strip">
                <div class="trust-item">
                    <i class="bi bi-shield-fill-check"></i>
                    Secure checkout — SSL encrypted
                </div>
                <div class="trust-item">
                    <i class="bi bi-truck"></i>
                    Free delivery on all orders
                </div>
                <div class="trust-item">
                    <i class="bi bi-arrow-counterclockwise"></i>
                    Easy returns within 24 hours
                </div>
            </div>

        </div>
    </div>

</div>

<!-- ══════════════════════════════
     FOOTER
══════════════════════════════ -->
<footer class="site-footer">
    &copy; 2024 <strong>FreshGrocery</strong> &mdash; Farm to Table, Every Day 🌿
</footer>

</body>
</html>
