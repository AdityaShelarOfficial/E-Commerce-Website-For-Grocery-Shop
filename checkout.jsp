<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.grocery.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
Map<Integer,Integer> cart = (Map<Integer,Integer>) session.getAttribute("cart");

double total = 0;
int itemCount = 0;

List<Map<String,Object>> checkoutItems = new ArrayList<>();

if (cart != null && !cart.isEmpty()) {
    for (Integer qty : cart.values()) {
        itemCount += qty;
    }

    try {
        Connection con = DBConnection.getConnection();

        for (Integer productId : cart.keySet()) {
            int qty = cart.get(productId);

            PreparedStatement ps = con.prepareStatement("SELECT * FROM products WHERE id=?");
            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String name = rs.getString("name");
                double price = rs.getDouble("price");
                double subTotal = price * qty;

                total += subTotal;

                Map<String,Object> item = new HashMap<>();
                item.put("id", productId);
                item.put("name", name);
                item.put("price", price);
                item.put("qty", qty);
                item.put("subTotal", subTotal);

                checkoutItems.add(item);
            }

            rs.close();
            ps.close();
        }
        con.close();
    } catch(Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    }
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - FreshGrocery</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&family=Fraunces:wght@700;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/checkout.css">
</head>
<body>

<nav class="site-nav">
    <div class="nav-inner">
        <a class="brand-link" href="index.jsp">
            <div class="brand-leaf">🌿</div>
            <div class="brand-name">Fresh<span>Grocery</span></div>
        </a>

        <div class="nav-right">
            <a href="cart.jsp" class="back-btn">
                <i class="bi bi-arrow-left"></i> Back to Cart
            </a>
        </div>
    </div>
</nav>

<section class="page-title">
    <div class="page-title-inner">
        <h1>Checkout <span>Details</span></h1>
        <p>Complete your order by filling in the delivery details.</p>
    </div>
</section>

<div class="checkout-wrap">

    <form action="CheckoutServlet" method="post" id="checkoutForm" onsubmit="return validateCheckoutForm()">
        <div class="form-card">

            <div class="form-section">
                <h3>Contact Information</h3>
                <p class="section-sub">We'll use this to confirm your order</p>

                <div class="field-row">
                    <div class="field-group">
                        <label class="field-label" for="email">Email <span class="required">*</span></label>
                        <div class="field-wrap">
                            <i class="bi bi-envelope field-icon"></i>
                            <input type="email"
                                   id="email"
                                   name="email"
                                   class="form-input"
                                   placeholder="you@example.com"
                                   required>
                        </div>
                        <small id="emailError" class="error-text"></small>
                    </div>

                    <div class="field-group">
                        <label class="field-label" for="phone">Phone Number <span class="required">*</span></label>
                        <div class="field-wrap">
                            <i class="bi bi-telephone field-icon"></i>
                            <input type="text"
                                   id="phone"
                                   name="phone"
                                   class="form-input"
                                   placeholder="9876543210"
                                   required>
                        </div>
                        <small id="phoneError" class="error-text"></small>
                    </div>
                </div>
            </div>

            <div class="form-section">
                <h3>Delivery Address</h3>
                <p class="section-sub">Where should we deliver your order?</p>

                <div class="field-group">
                    <label class="field-label" for="address">Full Address <span class="required">*</span></label>
                    <div class="field-wrap textarea-wrap">
                        <i class="bi bi-geo-alt field-icon"></i>
                        <textarea id="address"
                                  name="address"
                                  class="form-input"
                                  placeholder="House no., Street, Area, City, Pincode..."
                                  required></textarea>
                    </div>
                </div>

                <div class="field-group map-group">
                    <label class="field-label" for="location">Map Location</label>

                    <div class="map-box">
                        <iframe
                            id="mapFrame"
                            src="https://www.google.com/maps?q=Pune&output=embed"
                            width="100%"
                            height="250"
                            style="border:0;"
                            allowfullscreen=""
                            loading="lazy">
                        </iframe>
                    </div>

                    <div class="field-wrap" style="margin-top:10px;">
                        <i class="bi bi-map field-icon"></i>
                        <input type="text"
                               id="location"
                               name="location"
                               class="form-input"
                               placeholder="Enter area, city, or paste map link"
                               onkeyup="updateMap()">
                    </div>
                </div>
            </div>

            <div class="form-section">
                <h3>Payment Method</h3>
                <p class="section-sub">Choose how you'd like to pay</p>

                <div class="payment-options">
                    <div class="pay-option">
                        <input type="radio" id="pay-cod" name="payment" value="Cash" checked>
                        <label class="pay-label" for="pay-cod">
                            <div class="pay-text">
                                <strong>Cash on Delivery</strong>
                                <small>Pay when it arrives</small>
                            </div>
                        </label>
                    </div>

                    <div class="pay-option">
                        <input type="radio" id="pay-online" name="payment" value="Online">
                        <label class="pay-label" for="pay-online">
                            <div class="pay-text">
                                <strong>Online Payment</strong>
                                <small>UPI, Card, Net Banking</small>
                            </div>
                        </label>
                    </div>
                </div>
            </div>

        </div>
    </form>

    <div class="summary-card">
        <div class="summary-head">
            <h3>Order Summary</h3>
        </div>

        <div class="summary-body">
            <% if (checkoutItems != null && !checkoutItems.isEmpty()) { %>

                <% for (Map<String,Object> item : checkoutItems) { %>
                    <div class="s-row">
                        <span class="lbl"><%= item.get("name") %> × <%= item.get("qty") %></span>
                        <span class="val">&#8377;<%= item.get("subTotal") %></span>
                    </div>
                <% } %>

                <div class="s-divider"></div>

                <div class="s-row">
                    <span class="lbl">Subtotal (<%= itemCount %> items)</span>
                    <span class="val">&#8377;<%= total %></span>
                </div>

                <div class="s-row">
                    <span class="lbl">Delivery</span>
                    <span class="val free">Free</span>
                </div>

                <div class="s-row">
                    <span class="lbl">Taxes &amp; Fees</span>
                    <span class="val">&#8377;0.00</span>
                </div>

                <div class="s-divider"></div>

                <div class="s-total">
                    <span class="tl">Total</span>
                    <span class="tv">&#8377;<%= total %></span>
                </div>

            <% } else { %>

                <div class="s-row">
                    <span class="lbl">No items in cart</span>
                    <span class="val">&#8377;0.00</span>
                </div>

                <div class="s-divider"></div>

                <div class="s-total">
                    <span class="tl">Total</span>
                    <span class="tv">&#8377;0.00</span>
                </div>

            <% } %>

            <button type="button"
                    class="btn-place"
                    onclick="document.getElementById('checkoutForm').submit()"
                    <%= (checkoutItems == null || checkoutItems.isEmpty()) ? "disabled" : "" %>>
                <i class="bi bi-bag-check-fill"></i> Place Order
            </button>
        </div>
    </div>

</div>

<footer class="site-footer">
    &copy; 2026 <strong>FreshGrocery</strong> - Farm to Table, Every Day 🌿
</footer>

<script>
function validateCheckoutForm() {
    let email = document.getElementById("email").value.trim();
    let phone = document.getElementById("phone").value.trim();

    let emailError = document.getElementById("emailError");
    let phoneError = document.getElementById("phoneError");

    emailError.innerText = "";
    phoneError.innerText = "";

    let valid = true;

    if (email === "" || !email.includes("@") || !email.includes(".")) {
        emailError.innerText = "Enter valid email";
        valid = false;
    }

    if (phone === "") {
        phoneError.innerText = "Phone number is required";
        valid = false;
    } else if (phone.length != 10 || isNaN(phone)) {
        phoneError.innerText = "Enter valid 10-digit phone number";
        valid = false;
    }

    return valid;
}

function updateMap() {
    let location = document.getElementById("location").value.trim();
    let mapFrame = document.getElementById("mapFrame");

    if (location !== "") {
        mapFrame.src = "https://www.google.com/maps?q=" + encodeURIComponent(location) + "&output=embed";
    }
}
</script>

</body>
</html>