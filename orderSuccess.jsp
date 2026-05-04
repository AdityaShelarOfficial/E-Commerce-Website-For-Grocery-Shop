<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Placed — FreshGrocery</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800;900&family=Fraunces:ital,wght@0,700;0,800;1,700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/orderSuccess.css">
</head>
<body>

<!-- ── CONFETTI ── -->
<div class="particles" id="particles"></div>

<!-- ── NAVBAR ── -->
<nav class="site-nav">
    <div class="nav-inner">
        <a class="brand-link" href="index.jsp">
            <div class="brand-leaf">🌿</div>
            <div class="brand-name">Fresh<span>Grocery</span></div>
        </a>
    </div>
</nav>

<!-- ── MAIN ── -->
<main>
    <div class="success-wrap">

        <!-- animated check -->
        <div class="confetti-ring">
            <svg viewBox="0 0 120 120" fill="none" xmlns="http://www.w3.org/2000/svg">
                <circle cx="60" cy="60" r="54" stroke="rgba(34,136,63,.15)" stroke-width="2" stroke-dasharray="6 6"/>
                <circle cx="60" cy="60" r="54" stroke="rgba(34,136,63,.35)" stroke-width="2"
                        stroke-dasharray="100 240" stroke-linecap="round"/>
            </svg>
            <div class="check-circle">
                <i class="bi bi-check-lg"></i>
            </div>
        </div>

        <!-- card -->
        <div class="success-card">

            <div class="order-badge">
                <i class="bi bi-receipt"></i> Order #FG-<span id="orderId"></span>
            </div>

            <h1>Order Placed <em>Successfully!</em> 🎉</h1>
            <p>Your groceries will be delivered soon. Sit back and relax — we've got it from here!</p>

            <!-- delivery timeline -->
            <div class="timeline">
                <div class="tl-step done">
                    <div class="tl-icon"><i class="bi bi-check-lg" style="color:var(--g600);"></i></div>
                    <span class="tl-label">Order<br>Confirmed</span>
                </div>
                <div class="tl-line done"></div>
                <div class="tl-step active">
                    <div class="tl-icon"><i class="bi bi-box-seam"></i></div>
                    <span class="tl-label">Being<br>Packed</span>
                </div>
                <div class="tl-line"></div>
                <div class="tl-step">
                    <div class="tl-icon"><i class="bi bi-truck" style="color:var(--ink4);"></i></div>
                    <span class="tl-label">Out for<br>Delivery</span>
                </div>
                <div class="tl-line"></div>
                <div class="tl-step">
                    <div class="tl-icon"><i class="bi bi-house" style="color:var(--ink4);"></i></div>
                    <span class="tl-label">Delivered</span>
                </div>
            </div>

            <!-- ETA -->
            <div class="eta-card">
                <div class="eta-icon"><i class="bi bi-clock"></i></div>
                <div class="eta-text">
                    <strong>Estimated Delivery: 2–4 Hours</strong>
                    <span>You'll receive a confirmation on your registered email &amp; phone</span>
                </div>
            </div>

            <!-- buttons — href UNCHANGED -->
            <div class="action-btns">
                <a href="index.jsp" class="btn-primary-g">
                    <i class="bi bi-bag-heart"></i> Continue Shopping
                </a>
                <a href="index.jsp" class="btn-outline-g">
                    <i class="bi bi-house"></i> Back to Home
                </a>
            </div>

        </div>
    </div>
</main>

<!-- ── FOOTER ── -->
<footer class="site-footer">
    &copy; 2024 <strong>FreshGrocery</strong> &mdash; Farm to Table, Every Day 🌿
</footer>

<script>
    /* random order ID */
    document.getElementById('orderId').textContent =
        Math.floor(100000 + Math.random() * 900000);

    /* confetti burst */
    const colors = ['#2da84f','#4ec46a','#80d896','#f59b0a','#fbbf24','#34d399','#6ee7b7'];
    const container = document.getElementById('particles');

    function burst() {
        for (let i = 0; i < 60; i++) {
            const el = document.createElement('div');
            el.className = 'particle';
            el.style.cssText = `
                left: ${Math.random() * 100}%;
                background: ${colors[Math.floor(Math.random() * colors.length)]};
                width: ${4 + Math.random() * 8}px;
                height: ${4 + Math.random() * 8}px;
                border-radius: ${Math.random() > .5 ? '50%' : '2px'};
                animation-duration: ${1.5 + Math.random() * 2}s;
                animation-delay: ${Math.random() * .8}s;
            `;
            container.appendChild(el);
        }
        setTimeout(() => container.innerHTML = '', 4000);
    }

    burst();
    setTimeout(burst, 800);
</script>

</body>
</html>
