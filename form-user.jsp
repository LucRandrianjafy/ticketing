<%@ page import="java.util.Map" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            font-family: 'Arial', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            position: relative;
            overflow: hidden;
        }

        .glass-float {
            position: absolute;
            width: 100px;
            height: 100px;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 50%;
            animation: float 6s ease-in-out infinite;
        }

        @keyframes float {
            0% { transform: translateY(0); }
            50% { transform: translateY(-20px); }
            100% { transform: translateY(0); }
        }

        form {
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 10px;
            padding: 30px;
            width: 300px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            z-index: 1;
            color: #fff;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #fff;
        }

        .input-group {
            width: 100%;
            margin-bottom: 15px;
            position: relative; /* Nécessaire pour positionner les icônes */
        }

        label {
            font-size: 16px;
            margin-bottom: 5px;
            display: block;
            color: #fff;
            text-align: left;
        }

        .input-wrapper {
            position: relative;
            width: 100%;
        }

        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 10px 10px 10px 35px; /* Ajout de padding à gauche pour l'icône */
            margin: 0;
            border: 1px solid rgba(255, 255, 255, 0.5);
            border-radius: 5px;
            background-color: rgba(255, 255, 255, 0.3);
            color: #fff;
            box-sizing: border-box;
        }

        input[type="email"]::placeholder,
        input[type="password"]::placeholder {
            color: rgba(255, 255, 255, 0.7);
        }

        input[type="email"]:focus,
        input[type="password"]:focus {
            border-color: rgba(255, 255, 255, 0.8);
            outline: none;
        }

        .input-wrapper i {
            position: absolute;
            left: 10px;
            top: 50%;
            transform: translateY(-50%);
            color: rgba(255, 255, 255, 0.8);
            font-size: 16px;
        }

        input[type="submit"] {
            width: 100%;
            padding: 10px;
            background-color: rgba(65, 60, 183, 0.5);
            border: 1px solid rgba(255, 255, 255, 0.5);
            border-radius: 5px;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
            box-sizing: border-box;
            transition: background-color 0.3s ease, transform 0.2s;
        }

        input[type="submit"]:hover {
            background-color: rgba(44, 39, 185, 0.7);
            transform: translateY(-2px);
        }

        input[type="submit"]:active {
            transform: translateY(0);
        }

        .error {
            color: #ff6b6b;
            font-size: 14px;
            margin-top: 5px;
            text-align: left;
            width: 100%;
        }

        .user-option {
            text-align: center;
            margin-top: 20px;
            color: #fff;
            width: 100%;
        }

        .user-option a {
            color: #fff;
            text-decoration: underline;
            transition: color 0.3s ease;
        }

        .user-option a:hover {
            color: #e0eafc;
        }
    </style>
</head>
<body>
    <div class="glass-float" style="top: 70%; left: 85%;"></div>
    <div class="glass-float" style="top: 15%; left: 60%;"></div>
    <div class="glass-float" style="top: 70%; left: 20%;"></div>
    <div class="glass-float" style="top: 50%; left: 50%;"></div>

    <% 
        Map<String, String> invalidValues = (Map<String, String>) request.getAttribute("invalidValues");
        Map<String, String> validationErrors = (Map<String, String>) request.getAttribute("validationErrors");
    %>
    <form action="/Ticketing/login/user" method="post">
        <h2>Utilisateur</h2>
        <% String errorMessage = request.getParameter("error"); %>
        <% if (errorMessage != null) { %>
            <p class="error"><%= errorMessage %></p>
        <% } %>

        <!-- Champ Email -->
        <div class="input-group">
            <label for="email">Email :</label>
            <div class="input-wrapper">
                <i class="fa fa-envelope"></i>
                <input type="email" id="email" name="email" 
                       value="<%= invalidValues != null ? invalidValues.getOrDefault("email", "") : "" %>">
            </div>
            <%= validationErrors != null && validationErrors.get("email") != null ? 
                "<p class='error'>" + validationErrors.get("email") + "</p>" : "" %>
        </div>

        <!-- Champ Mot de passe -->
        <div class="input-group">
            <label for="password">Mot de passe :</label>
            <div class="input-wrapper">
                <i class="fa fa-lock"></i>
                <input type="password" id="password" name="password">
            </div>
            <%= validationErrors != null && validationErrors.get("password") != null ? 
                "<p class='error'>" + validationErrors.get("password") + "</p>" : "" %>
        </div>

        <input type="submit" value="Se connecter">

        <!-- Option pour connexion administrateur -->
        <p class="user-option">
            <a href="/Ticketing/login/form">Se connecter en tant qu'admin</a>
        </p>
    </form>
</body>
</html>