<%@page import="java.util.List" %>
<%@page import="model.Vol" %>
<%@ include file="sidebars-user.html" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des vols</title>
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
            color: #1f2937;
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
            margin-left: 260px;
            padding: 40px 30px;
            position: relative;
            z-index: 1;
            min-height: 100vh;
        }

        /* En-tête de la page */
        .page-header {
            text-align: center;
            margin-bottom: 40px;
            animation: slideDown 0.8s ease-out;
        }

        .page-header h2 {
            color: white;
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 16px;
            text-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
        }

        .header-icon {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            width: 56px;
            height: 56px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.2);
            animation: pulse 2s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }

        .page-subtitle {
            color: rgba(255, 255, 255, 0.9);
            font-size: 18px;
            font-weight: 400;
        }

        /* Message d'erreur */
        .error-message {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            color: white;
            padding: 16px 24px;
            border-radius: 12px;
            margin-bottom: 24px;
            text-align: center;
            font-weight: 500;
            box-shadow: 0 8px 20px rgba(239, 68, 68, 0.3);
            animation: slideIn 0.5s ease-out;
        }

        .error-message i {
            margin-right: 8px;
        }

        /* Conteneur du tableau */
        .table-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 
                0 25px 50px -12px rgba(0, 0, 0, 0.25),
                0 0 0 1px rgba(255, 255, 255, 0.05);
            animation: slideUp 0.8s ease-out;
        }

        /* Tableau principal */
        .flights-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 15px;
        }

        .flights-table thead {
            background: linear-gradient(135deg, #3b82f6, #1d4ed8);
            color: white;
        }

        .flights-table th {
            padding: 20px 16px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border: none;
            position: relative;
        }

        .flights-table th::before {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 2px;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
        }

        .flights-table th i {
            margin-right: 8px;
            opacity: 0.8;
        }

        .flights-table tbody tr {
            transition: all 0.3s ease;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
        }

        .flights-table tbody tr:nth-child(even) {
            background-color: rgba(59, 130, 246, 0.02);
        }

        .flights-table tbody tr:hover {
            background: linear-gradient(135deg, rgba(59, 130, 246, 0.1), rgba(29, 78, 216, 0.05));
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        }

        .flights-table td {
            padding: 18px 16px;
            border: none;
            color: #374151;
            font-weight: 500;
        }

        /* Cellules spécifiques */
        .flight-id {
            font-weight: 700;
            color: #3b82f6;
            background: rgba(59, 130, 246, 0.1);
            border-radius: 8px;
            padding: 4px 12px !important;
            text-align: center;
            min-width: 60px;
            font-family: 'Monaco', monospace;
        }

        .flight-name {
            font-weight: 600;
            color: #1f2937;
            font-size: 16px;
        }

        .flight-route {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #6b7280;
        }

        .route-arrow {
            color: #3b82f6;
            font-size: 12px;
        }

        .flight-date {
            background: rgba(16, 185, 129, 0.1);
            color: #059669;
            padding: 6px 12px;
            border-radius: 20px;
            font-weight: 600;
            text-align: center;
        }

        .aircraft-model {
            background: rgba(245, 158, 11, 0.1);
            color: #d97706;
            padding: 6px 12px;
            border-radius: 8px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        /* Message aucun vol */
        .no-flights {
            text-align: center;
            padding: 60px 20px;
            color: #6b7280;
        }

        .no-flights i {
            font-size: 64px;
            color: #d1d5db;
            margin-bottom: 16px;
        }

        .no-flights h3 {
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #374151;
        }

        .no-flights p {
            font-size: 16px;
            color: #6b7280;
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

        /* Statistiques en haut */
        .stats-container {
            display: flex;
            gap: 20px;
            margin-bottom: 32px;
            animation: slideIn 0.8s ease-out;
        }

        .stat-card {
            flex: 1;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 24px;
            border-radius: 16px;
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.2);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 12px;
            font-size: 20px;
            color: white;
        }

        .stat-departures .stat-icon {
            background: linear-gradient(135deg, #10b981, #059669);
        }

        .stat-arrivals .stat-icon {
            background: linear-gradient(135deg, #3b82f6, #1d4ed8);
        }

        .stat-aircraft .stat-icon {
            background: linear-gradient(135deg, #f59e0b, #d97706);
        }

        .stat-number {
            font-size: 24px;
            font-weight: 700;
            color: #1f2937;
            margin-bottom: 4px;
        }

        .stat-label {
            color: #6b7280;
            font-size: 14px;
            font-weight: 500;
        }

        /* Responsive design */
        @media (max-width: 1024px) {
            .main-container {
                margin-left: 0;
                padding: 20px;
            }

            .sidebar {
                transform: translateX(-100%);
                transition: transform 0.3s ease;
            }

            .flights-table {
                font-size: 14px;
            }

            .stats-container {
                flex-direction: column;
                gap: 12px;
            }
        }

        @media (max-width: 768px) {
            .page-header h2 {
                font-size: 24px;
                flex-direction: column;
                gap: 12px;
            }

            .flights-table th,
            .flights-table td {
                padding: 12px 8px;
                font-size: 13px;
            }

            .table-container {
                margin: 0 -10px;
                border-radius: 12px;
            }
        }

        /* Animations */
        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(-30px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        /* Scrollbar personnalisée */
        ::-webkit-scrollbar {
            width: 8px;
        }

        ::-webkit-scrollbar-track {
            background: rgba(0, 0, 0, 0.1);
            border-radius: 4px;
        }

        ::-webkit-scrollbar-thumb {
            background: rgba(59, 130, 246, 0.5);
            border-radius: 4px;
        }

        ::-webkit-scrollbar-thumb:hover {
            background: rgba(59, 130, 246, 0.7);
        }
    </style>
</head>
<body>
    <div class="main-container">
        <!-- Gestion des erreurs -->
        <% String error = (String) request.getAttribute("error"); %>
        <% if (error != null) { %>
            <div class="error-message">
                <i class="fas fa-exclamation-triangle"></i>
                <%= error %>
            </div>
        <% } %>

        <!-- Statistiques -->
        <div class="stats-container">
            <%
                List<Vol> vols = (List<Vol>) request.getAttribute("vols");
                int totalVols = (vols != null) ? vols.size() : 0;
                // Calculer les statistiques
                java.util.Set<String> villesDepart = new java.util.HashSet<>();
                java.util.Set<String> villesArrivee = new java.util.HashSet<>();
                java.util.Set<String> avions = new java.util.HashSet<>();
                if (vols != null) {
                    for (Vol vol : vols) {
                        if (vol.getVilleDepart() != null) villesDepart.add(vol.getVilleDepart());
                        if (vol.getVilleArrivee() != null) villesArrivee.add(vol.getVilleArrivee());
                        if (vol.getAvionModele() != null) avions.add(vol.getAvionModele());
                    }
                }
            %>
            <div class="stat-card stat-departures">
                <div class="stat-icon">
                    <i class="fas fa-plane-departure"></i>
                </div>
                <div class="stat-number"><%= totalVols %></div>
                <div class="stat-label">Vols Total</div>
            </div>
            <div class="stat-card stat-arrivals">
                <div class="stat-icon">
                    <i class="fas fa-map-marker-alt"></i>
                </div>
                <div class="stat-number"><%= villesDepart.size() + villesArrivee.size() %></div>
                <div class="stat-label">Destinations</div>
            </div>
            <div class="stat-card stat-aircraft">
                <div class="stat-icon">
                    <i class="fas fa-plane"></i>
                </div>
                <div class="stat-number"><%= avions.size() %></div>
                <div class="stat-label">Avions</div>
            </div>
        </div>

        <!-- Tableau des vols -->
        <div class="table-container">
            <table class="flights-table">
                <thead>
                    <tr>
                        <th><i class="fas fa-hashtag"></i>ID</th>
                        <th><i class="fas fa-plane"></i>Nom du Vol</th>
                        <th><i class="fas fa-jet-fighter"></i>Mod&egravele Avion</th>
                        <th><i class="fas fa-map-marker-alt"></i>D&eacutepart - Arriv&eacutee</th>
                        <th><i class="fas fa-calendar-alt"></i>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (vols != null && !vols.isEmpty()) {
                            for (Vol vol : vols) {
                    %>
                    <tr>
                        <td class="flight-id"><%= vol.getVolId() %></td>
                        <td class="flight-name"><%= vol.getVolNom() %></td>
                        <td>
                            <div class="aircraft-model">
                                <i class="fas fa-plane"></i>
                                <%= vol.getAvionModele() %>
                            </div>
                        </td>
                        <td class="flight-route">
                            <i class="fas fa-plane-departure"></i>
                            <%= vol.getVilleDepart() %>
                        </td>
                        <td class="flight-route">
                            <i class="fas fa-plane-arrival"></i>
                            <%= vol.getVilleArrivee() %>
                        </td>
                        <td>
                            <div class="flight-date">
                                <i class="fas fa-calendar"></i>
                                <%= vol.getDateVol() %>
                            </div>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="6" class="no-flights">
                            <i class="fas fa-plane-slash"></i>
                            <h3>Aucun vol disponible</h3>
                            <p>Il n'y a actuellement aucun vol qui correspond à vos critères.</p>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>

    <script>
        // Animation d'apparition des lignes du tableau
        const tableRows = document.querySelectorAll('.flights-table tbody tr');
        tableRows.forEach((row, index) => {
            row.style.animationDelay = `${index * 0.1}s`;
            row.style.animation = 'slideUp 0.6s ease-out forwards';
            row.style.opacity = '0';
            row.style.transform = 'translateY(20px)';
        });

        // Effet de compteur pour les statistiques
        function animateCounter(element, target) {
            let current = 0;
            const increment = target / 50;
            const timer = setInterval(() => {
                current += increment;
                if (current >= target) {
                    element.textContent = target;
                    clearInterval(timer);
                } else {
                    element.textContent = Math.floor(current);
                }
            }, 20);
        }

        // Animer les compteurs au chargement
        document.addEventListener('DOMContentLoaded', () => {
            const counters = document.querySelectorAll('.stat-number');
            counters.forEach(counter => {
                const target = parseInt(counter.textContent);
                counter.textContent = '0';
                setTimeout(() => animateCounter(counter, target), 500);
            });
        });

        // Recherche en temps réel dans le tableau
        function addSearchFunctionality() {
            // Vous pouvez ajouter une barre de recherche ici si nécessaire
        }
    </script>
</body>
</html>