<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.ReservationDetails" %>
<%@ include file="sidebars.html" %>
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
            width: 75%;
            margin-left: 350px;
            background-color: rgba(255, 255, 255, 0.8);
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.1);
            padding: 20px;
        }

        h2 {
            text-align: center;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.1);
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #6c7c87;
            color: white;
            font-size: 16px;
        }

        tr:nth-child(even) {
            background-color: rgba(245, 245, 245, 0.6);
        }

        tr:hover {
            background-color: rgba(200, 200, 200, 0.6);
            transition: background-color 0.3s ease;
        }

        .no-reservations {
            color: #e74c3c;
            text-align: center;
            padding: 20px;
        }
    </style>
</head>
<body>

<div class="reservation-container">
    <h2>Liste des R&eacuteservations</h2>

    <table>
        <thead>
            <tr>
                <th>ID R&eacuteservation</th>
                <th>Vol</th>
                <th>Utilisateur</th>
                <th>Email</th>
                <th>Type Si&egravege</th>
                <th>Adultes</th>
                <th>Enfants</th>
                <th>Date R&eacuteservation</th>
                <th>Prix Total</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<ReservationDetails> reservations = (List<ReservationDetails>) request.getAttribute("reservationsDetails");
                if (reservations != null && !reservations.isEmpty()) {
                    for (ReservationDetails res : reservations) {
            %>
            <tr>
                <td><%= res.getReservationId() %></td>
                <td><%= res.getNomVol() %></td>
                <td><%= res.getNomUser() + " " + res.getPrenomUser() %></td>
                <td><%= res.getEmailUser() %></td>
                <td><%= res.getTypeSiege() %></td>
                <td><%= res.getQuantite() %></td>
                <td><%= res.getQttEnfant() %></td>
                <td><%= res.getDateReservation() %></td>
                <td><%= res.getPrixTotalFinal() %> $</td>
            </tr>
            <% 
                    } 
                } else { 
            %>
            <tr>
                <td colspan="9" class="no-reservations">Aucune réservation trouvée.</td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>

</body>
</html>
