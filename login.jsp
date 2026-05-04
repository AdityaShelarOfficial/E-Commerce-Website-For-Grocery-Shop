<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - FreshGrocery</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&family=Fraunces:wght@700;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/login.css">
</head>
<body>

<div class="login-page">
    <div class="login-card">

        <a class="brand-link" href="index.jsp">
            <span class="brand-icon">🌿</span>
            <span class="brand-name">Fresh<span>Grocery</span></span>
        </a>

        <div class="login-head">
            <h2>Login</h2>
            <p>Enter your email and password to continue</p>
        </div>

        <form action="LoginServlet" method="post" onsubmit="return validateForm()">
            
            <div class="field-group">
                <label for="email">Email</label>
                <div class="field-wrap">
                    <i class="bi bi-envelope field-icon"></i>
                    <input
                        type="email"
                        id="email"
                        name="email"
                        class="form-input"
                        placeholder="Enter your email"
                        required>
                </div>
                <small id="emailError" class="error-text"></small>
            </div>

            <div class="field-group">
                <label for="password">Password</label>
                <div class="field-wrap">
                    <i class="bi bi-lock field-icon"></i>
                    <input
                        type="password"
                        id="password"
                        name="password"
                        class="form-input"
                        placeholder="Enter your password"
                        required>
                    <button type="button" class="pw-toggle" onclick="togglePw(this)">
                        <i class="bi bi-eye"></i>
                    </button>
                </div>
                <div class="forgot-row">
                    <a href="#" class="forgot-link">Forgot password?</a>
                </div>
                <small id="passwordError" class="error-text"></small>
            </div>

            <button type="submit" class="btn-login">
                <i class="bi bi-box-arrow-in-right"></i> Login
            </button>
        </form>

        <div class="login-footer">
            Don't have an account? <a href="register.jsp">Register</a>
        </div>

    </div>
</div>

<script>
function togglePw(btn) {
    const input = btn.closest('.field-wrap').querySelector('input');
    const icon = btn.querySelector('i');

    if (input.type === 'password') {
        input.type = 'text';
        icon.className = 'bi bi-eye-slash';
    } else {
        input.type = 'password';
        icon.className = 'bi bi-eye';
    }
}

function validateForm() {
    let email = document.getElementById("email").value.trim();
    let password = document.getElementById("password").value.trim();

    let emailError = document.getElementById("emailError");
    let passwordError = document.getElementById("passwordError");

    // clear old messages
    emailError.innerText = "";
    passwordError.innerText = "";

    let valid = true;

    // email check
    if (email === "" || !email.includes("@") || !email.includes(".")) {
        emailError.innerText = "Enter valid email";
        valid = false;
    }

    // password check
    if (password === "" || password.length < 6) {
        passwordError.innerText = "Password must be 6+ characters";
        valid = false;
    }

    return valid;
}
</script>

</body>
</html>