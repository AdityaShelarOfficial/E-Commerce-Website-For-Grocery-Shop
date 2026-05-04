<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - FreshGrocery</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&family=Fraunces:wght@700;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <!-- CHECK THIS PATH -->
    <link rel="stylesheet" href="css/register.css">
</head>

<body>

<div class="register-page">

    <div class="auth-card">

        <a class="brand-link" href="index.jsp">
            <span class="brand-icon">🌿</span>
            <span class="brand-name">Fresh<span>Grocery</span></span>
        </a>

        <div class="auth-card-head">
            <h2>Create Account</h2>
            <p>Fill in your details to get started</p>
        </div>

        <form action="RegisterServlet" method="post" onsubmit="return validateForm()">

            <div class="field-group">
                <label class="field-label">Full Name *</label>
                <div class="field-wrap">
                    <i class="bi bi-person field-icon"></i>
                    <input type="text" id="name" name="name" class="form-input" required>
                </div>
                <small id="nameError" class="error-text"></small>
            </div>

            <div class="field-group">
                <label class="field-label">Email *</label>
                <div class="field-wrap">
                    <i class="bi bi-envelope field-icon"></i>
                    <input type="email" id="email" name="email" class="form-input" required>
                </div>
                <small id="emailError" class="error-text"></small>
            </div>

            <div class="field-group">
                <label class="field-label">Password *</label>
                <div class="field-wrap">
                    <i class="bi bi-lock field-icon"></i>
                    <input type="password" id="password" name="password"
                           class="form-input" oninput="checkStrength(this.value)" required>

                    <button type="button" class="pw-toggle" onclick="togglePw(this)">
                        <i class="bi bi-eye"></i>
                    </button>
                </div>

                <div class="strength-bar" id="strengthBar">
                    <span></span><span></span><span></span><span></span>
                </div>

                <small id="passwordError" class="error-text"></small>
            </div>

            <div class="terms-row">
                <input type="checkbox" required>
                <label>I agree to Terms</label>
            </div>

            <button type="submit" class="btn-auth">Create Account</button>

        </form>

        <div class="auth-footer">
            Already have an account? <a href="login.jsp">Login</a>
        </div>

    </div>

</div>

<script>
function togglePw(btn) {
    let input = btn.parentElement.querySelector("input");
    let icon = btn.querySelector("i");

    if (input.type === "password") {
        input.type = "text";
        icon.className = "bi bi-eye-slash";
    } else {
        input.type = "password";
        icon.className = "bi bi-eye";
    }
}

function checkStrength(val) {
    let bar = document.getElementById("strengthBar");
    let score = 0;

    if (val.length >= 6) score++;
    if (val.length >= 8) score++;
    if (/[A-Z]/.test(val) || /[0-9]/.test(val)) score++;
    if (/[^A-Za-z0-9]/.test(val)) score++;

    bar.className = "strength-bar s" + score;
}

function validateForm() {
    let name = document.getElementById("name").value.trim();
    let email = document.getElementById("email").value.trim();
    let password = document.getElementById("password").value.trim();

    let valid = true;

    document.getElementById("nameError").innerText = "";
    document.getElementById("emailError").innerText = "";
    document.getElementById("passwordError").innerText = "";

    if (name.length < 3) {
        document.getElementById("nameError").innerText = "Enter valid name";
        valid = false;
    }

    if (!email.includes("@") || !email.includes(".")) {
        document.getElementById("emailError").innerText = "Enter valid email";
        valid = false;
    }

    if (password.length < 6) {
        document.getElementById("passwordError").innerText = "Min 6 characters";
        valid = false;
    }

    return valid;
}
</script>

</body>
</html>