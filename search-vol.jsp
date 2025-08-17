<%@page import="model.Ville" %>
<%@page import="model.Avion" %>
<%@page import="java.util.List" %>
<%@ include file="sidebars-user.html" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recherche de Vols</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        /* Import Google Fonts */
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap');

        /* Reset et styles de base */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            font-size: 16px;
            line-height: 1.6;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            position: relative;
            overflow-x: hidden;
        }

        /* Animation de fond avec nuages */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: 
                radial-gradient(circle at 20% 20%, rgba(255,255,255,0.1) 0%, transparent 50%),
                radial-gradient(circle at 80% 40%, rgba(255,255,255,0.08) 0%, transparent 50%),
                radial-gradient(circle at 40% 80%, rgba(255,255,255,0.06) 0%, transparent 50%);
            animation: cloudMove 20s ease-in-out infinite;
            z-index: 0;
        }

        @keyframes cloudMove {
            0%, 100% { transform: translateX(0) translateY(0); }
            25% { transform: translateX(10px) translateY(-5px); }
            50% { transform: translateX(-5px) translateY(10px); }
            75% { transform: translateX(15px) translateY(-8px); }
        }

        /* Conteneur principal */
        .main-container {
            position: relative;
            z-index: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        /* Formulaire principal */
        .flight-search-form {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 24px;
            padding: 40px;
            width: 100%;
            max-width: 580px;
            box-shadow: 
                0 25px 50px -12px rgba(0, 0, 0, 0.25),
                0 0 0 1px rgba(255, 255, 255, 0.05);
            position: relative;
            overflow: hidden;
        }

        .flight-search-form::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #3b82f6, #06b6d4, #10b981, #f59e0b);
            border-radius: 24px 24px 0 0;
        }

        /* En-tête du formulaire */
        .form-header {
            text-align: center;
            margin-bottom: 32px;
        }

        .form-header h2 {
            color: #1f2937;
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }

        .form-header .plane-icon {
            background: linear-gradient(135deg, #3b82f6, #06b6d4);
            color: white;
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            transform: rotate(-45deg);
            animation: planeFly 3s ease-in-out infinite;
        }

        @keyframes planeFly {
            0%, 100% { transform: rotate(-45deg) translateY(0); }
            50% { transform: rotate(-45deg) translateY(-5px); }
        }

        .form-subtitle {
            color: #6b7280;
            font-size: 16px;
            font-weight: 400;
        }

        /* Champs de formulaire */
        .form-group {
            margin-bottom: 24px;
            position: relative;
        }

        .form-label {
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 8px;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .form-label i {
            color: #3b82f6;
            font-size: 16px;
        }

        .form-select,
        .form-input {
            width: 100%;
            padding: 16px 20px;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 500;
            color: #374151;
            background: white;
            transition: all 0.3s ease;
            outline: none;
            position: relative;
        }

        .form-select:focus,
        .form-input:focus {
            border-color: #3b82f6;
            box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.1);
            transform: translateY(-2px);
        }

        .form-select:hover,
        .form-input:hover {
            border-color: #9ca3af;
        }

        /* Bouton de recherche */
        .search-button {
            width: 100%;
            padding: 18px 24px;
            background: linear-gradient(135deg, #3b82f6, #1d4ed8);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 32px;
            position: relative;
            overflow: hidden;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .search-button:hover {
            background: linear-gradient(135deg, #1d4ed8, #1e40af);
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(59, 130, 246, 0.4);
        }

        .search-button:active {
            transform: translateY(0);
        }

        .search-button::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }

        .search-button:hover::before {
            left: 100%;
        }

        /* Sidebar améliorée */
        .sidebar {
            width: 260px;
            height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            background: linear-gradient(180deg, #1f2937, #111827);
            padding: 24px;
            color: white;
            z-index: 1000;
            box-shadow: 4px 0 20px rgba(0, 0, 0, 0.3);
        }

        .sidebar h2 {
            text-align: center;
            margin-bottom: 32px;
            font-size: 20px;
            color: #f9fafb;
            padding-bottom: 16px;
            border-bottom: 2px solid rgba(59, 130, 246, 0.3);
        }

        .sidebar-nav {
            list-style: none;
        }

        .sidebar-nav li {
            margin: 8px 0;
        }

        .sidebar-nav a {
            text-decoration: none;
            color: #d1d5db;
            font-size: 15px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 14px 16px;
            border-radius: 10px;
            transition: all 0.3s ease;
            position: relative;
        }

        .sidebar-nav a:hover {
            background: rgba(59, 130, 246, 0.15);
            color: #3b82f6;
            transform: translateX(4px);
        }

        .sidebar-nav a::before {
            content: '';
            position: absolute;
            left: 0;
            top: 50%;
            transform: translateY(-50%);
            width: 3px;
            height: 0;
            background: #3b82f6;
            border-radius: 0 3px 3px 0;
            transition: height 0.3s ease;
        }

        .sidebar-nav a:hover::before {
            height: 60%;
        }

        .sidebar-nav i {
            font-size: 18px;
            width: 20px;
            text-align: center;
        }

        /* Responsive design */
        @media (max-width: 768px) {
            .sidebar {
                transform: translateX(-100%);
                transition: transform 0.3s ease;
            }

            .main-container {
                margin-left: 0;
                padding: 16px;
            }

            .flight-search-form {
                padding: 24px;
                margin: 0;
            }

            .form-header h2 {
                font-size: 24px;
            }
        }

        /* Ajustement pour le contenu principal */
        .main-container {
            margin-left: 260px;
            transition: margin-left 0.3s ease;
        }

        /* Animation d'apparition */
        .flight-search-form {
            animation: slideIn 0.8s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Style pour les options de sélection */
        .form-select option {
            padding: 12px;
            font-size: 15px;
        }

        /* Indicateur de chargement pour le bouton */
        .search-button.loading {
            pointer-events: none;
            opacity: 0.8;
        }

        .search-button.loading::after {
            content: '';
            position: absolute;
            width: 20px;
            height: 20px;
            border: 2px solid rgba(255,255,255,0.3);
            border-top: 2px solid white;
            border-radius: 50%;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: translateY(-50%) rotate(0deg); }
            100% { transform: translateY(-50%) rotate(360deg); }
        }
    </style>
</head>
<body>
    <div class="main-container">
        <form action="/Ticketing/vol/search" method="POST" class="flight-search-form">
            <div class="form-header">
                <h2>
                    <div class="plane-icon">
                        <i class="fas fa-plane"></i>
                    </div>
                    Rechercher un Vol
                </h2>
                <p class="form-subtitle">Trouvez le vol parfait pour votre prochaine destination</p>
            </div>

            <!-- Sélection d'un avion -->
            <div class="form-group">
                <label for="avionId" class="form-label">
                    <i class="fas fa-plane-departure"></i>
                    Avion
                </label>
                <select id="avionId" name="avionId" class="form-select" required>
                    <option value="-1">Tous les avions</option>
                    <% 
                        List<Avion> avions = (List<Avion>) request.getAttribute("avions");
                        for (Avion avion : avions) { 
                    %>
                        <option value="<%= avion.getId() %>"><%= avion.getModele() %></option>
                    <% } %>
                </select>
            </div>

            <!-- Sélection de la ville de départ -->
            <div class="form-group">
                <label for="villeDepart" class="form-label">
                    <i class="fas fa-map-marker-alt"></i>
                    Ville de Départ
                </label>
                <select id="villeDepart" name="villeDepart" class="form-select" required>
                    <option value="-1">Toutes les villes</option>
                    <% 
                        List<Ville> villes = (List<Ville>) request.getAttribute("villes");
                        for (Ville ville : villes) { 
                    %>
                        <option value="<%= ville.getId() %>"><%= ville.getNom() %></option>
                    <% } %>
                </select>
            </div>

            <!-- Sélection de la ville d'arrivée -->
            <div class="form-group">
                <label for="villeArrivee" class="form-label">
                    <i class="fas fa-map-pin"></i>
                    Ville d'Arrivée
                </label>
                <select id="villeArrivee" name="villeArrivee" class="form-select" required>
                    <option value="-1">Toutes les villes</option>
                    <% 
                        for (Ville ville : villes) { 
                    %>
                        <option value="<%= ville.getId() %>"><%= ville.getNom() %></option>
                    <% } %>
                </select>
            </div>

            <!-- Sélection de la date du vol -->
            <div class="form-group">
                <label for="dateVol" class="form-label">
                    <i class="fas fa-calendar-alt"></i>
                    Date du Vol
                </label>
                <input type="date" id="dateVol" name="dateVol" class="form-input">
            </div>

            <script>
                // Obtenir la date du jour au format YYYY-MM-DD
                let today = new Date().toISOString().split('T')[0];
                
                // Définir la valeur par défaut sur aujourd'hui
                document.getElementById("dateVol").value = today;

                // Animation du bouton au clic
                document.querySelector('.search-button').addEventListener('click', function(e) {
                    this.classList.add('loading');
                    
                    // Retirer la classe loading après 2 secondes (simuler un chargement)
                    setTimeout(() => {
                        this.classList.remove('loading');
                    }, 2000);
                });

                // Validation des villes (empêcher de sélectionner la même ville de départ et d'arrivée)
                const departSelect = document.getElementById('villeDepart');
                const arriveeSelect = document.getElementById('villeArrivee');

                function validateCities() {
                    if (departSelect.value !== '-1' && arriveeSelect.value !== '-1' && 
                        departSelect.value === arriveeSelect.value) {
                        alert('La ville de départ et d\'arrivée ne peuvent pas être identiques.');
                        arriveeSelect.value = '-1';
                    }
                }

                departSelect.addEventListener('change', validateCities);
                arriveeSelect.addEventListener('change', validateCities);
            </script>

            <button type="submit" class="search-button">
                <i class="fas fa-search"></i>
                Rechercher
            </button>
        </form>
    </div>
</body>
</html>