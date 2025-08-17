<%@ page import="java.util.List" %>
<%@ page import="model.Reservation" %>
<%@ include file="sidebars-user.html" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des R&eacuteservations</title>
    <style>
        body {
            font-family: "Times New Roman", Times, serif;
            background-color: #f4f4f4;
            padding: 20px;
            font-size: 18px;
        }
        .reservation-container {
            width: 85%;
            margin-left: 250px;
            background-color: rgba(255, 255, 255, 0.8);
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.1);
        }
        .reservation-header {
            display: flex;
            background-color: #6c7c87;
            padding: 12px;
            border-radius: 12px 12px 0 0;
            font-size: 16px;
        }
        .header-item {
            flex: 1;
            color: white;
            text-align: left;
            padding: 0 12px;
        }
        .reservation-row {
            display: flex;
            padding: 12px;
            border-bottom: 1px solid #ddd;
            transition: background-color 0.3s ease;
        }
        .reservation-row:hover {
            background-color: rgba(200, 200, 200, 0.6);
        }
        .reservation-row:nth-child(even) {
            background-color: rgba(245, 245, 245, 0.6);
        }
        .reservation-cell {
            flex: 1;
            padding: 12px;
            text-align: center;
            overflow: hidden;
            text-overflow: ellipsis;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .photo-cin-small {
            width: 200px;
            height: auto;
            border-radius: 4px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .photo-cin-small:hover {
            transform: scale(1.05);
            transition: transform 0.3s ease;
        }
        .annuler-btn {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 8px 12px;
            cursor: pointer;
            border-radius: 4px;
        }
        .annuler-btn:hover {
            background-color: #c0392b;
        }
        .message {
            text-align: center;
            margin: 10px 0;
            font-size: 16px;
        }
        .error {
            color: #e74c3c;
        }
        .success {
            color: #2ecc71;
        }
    </style>
</head>
<body>
    <div class="main-content">
        <center><h1>Liste des R&eacuteservations</h1></center>
        
        <!-- Affichage du message d’annulation (succès ou erreur) -->
        <div class="message">
            <% 
            String annulationMessage = (String) request.getAttribute("annulationMessage");
            if (annulationMessage != null && !annulationMessage.isEmpty()) {
                if (annulationMessage.contains("succès")) {
                    out.println("<span class='success'>" + annulationMessage + "</span>");
                } else {
                    out.println("<span class='error'>" + annulationMessage + "</span>");
                }
            }
            %>
        </div>

        <%
        List<Reservation> reservations = (List<Reservation>) request.getAttribute("reservations");
        if (reservations != null && !reservations.isEmpty()) {
        %>
        <div class="reservation-container">
            <!-- En-tête -->
            <div class="reservation-header">
                <div class="header-item">ID</div>
                <div class="header-item">Nom du Vol</div>
                <div class="header-item">Nom de l'Utilisateur</div>
                <div class="header-item">Pr&eacutenom de l'Utilisateur</div>
                <div class="header-item">Type de Si&egravege</div>
                <div class="header-item">Quantit&eacute</div>
                <div class="header-item">Date de R&eacuteservation</div>
                <div class="header-item">Annuler</div>
            </div>

            <!-- Lignes de données -->
            <% for (Reservation reservation : reservations) { %>
            <div class="reservation-row">
                <div class="reservation-cell"><%= reservation.getId() %></div>
                <div class="reservation-cell"><%= reservation.getNomVol() %></div>
                <div class="reservation-cell"><%= reservation.getNomUser() %></div>
                <div class="reservation-cell"><%= reservation.getPrenomUser() %></div>
                <div class="reservation-cell"><%= reservation.getTypeSiege() %></div>
                <div class="reservation-cell"><%= reservation.getQuantite() %></div>
                <div class="reservation-cell"><%= reservation.getDateReservation() %></div>
                <div class="reservation-cell">
                    <form action="/Ticketing/user/annulerReservation" method="post">
                        <input type="hidden" name="reservationId" value="<%= reservation.getId() %>">
                        <button type="submit" class="annuler-btn">Annuler</button>
                    </form>
                </div>
            </div>
            <% } %>
        </div>
        <% } else { %>
        <p class="no-reservations">Aucune r&eacuteservation disponible.</p>
        <% } %>
    </div>
</body>
</html>