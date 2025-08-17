<%@ page import="model.Reservation" %>
<%@ page import="model.User" %>
<%@ page import="model.Vol" %>
<%@ page import="model.Siege" %>
<%@ page import="java.util.List" %>
<%@ include file="sidebars-user.html" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Insertion d'une Réservation</title>
    <style>
        body {
            font-family: "Times New Roman", Times, serif;
            background-color: #f4f4f4;
            padding: 20px;
        }
        .container {
            max-width: 600px;
            margin: 0 auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        h1 {
            text-align: center;
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin: 10px 0 5px;
            font-weight: bold;
        }
        input, select {
            width: 100%;
            padding: 10px;
            margin: 10px 0 20px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        button {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 4px;
        }
        button:hover {
            background-color: #45a049;
        }
        .error {
            color: #e74c3c;
            font-size: 14px;
            margin-top: 10px;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Ajouter une R&eacuteservation</h1>
        <!-- Affichage des détails d'erreur si présents -->
        <div class="error">
            <% 
            String reservationDetails = (String) request.getAttribute("reservationDetails");
            if (reservationDetails != null && !reservationDetails.isEmpty()) {
                out.println(reservationDetails);
            }
            %>
        </div>
        <!-- Formulaire d'insertion -->
        <form action="/Ticketing/reservation/insert" method="POST" enctype="multipart/form-data">
            <label for="idVol">Vol</label>
            <select id="idVol" name="idVol" required>
                <% 
                List<Vol> vols = (List<Vol>) request.getAttribute("vols");
                if(vols != null) {
                    for(Vol vol : vols) {
                %>
                    <option value="<%= vol.getVolId() %>"><%= vol.getVolNom() %></option>
                <% 
                    }
                }
                %>
            </select>

            <label for="idUser">Utilisateur</label>
            <select id="idUser" name="idUser" required>
                <% 
                List<User> users = (List<User>) request.getAttribute("users");
                if(users != null) {
                    for(User user : users) {
                %>
                    <option value="<%= user.getId() %>"><%= user.getNom() %> <%= user.getPrenom() %></option>
                <% 
                    }
                }
                %>
            </select>

            <label for="idSiege">Type de Si&egravege</label>
            <select id="idSiege" name="idSiege" required>
                <% 
                List<Siege> sieges = (List<Siege>) request.getAttribute("sieges");
                if(sieges != null) {
                    for(Siege siege : sieges) {
                %>
                    <option value="<%= siege.getId() %>"><%= siege.getNom() %></option>
                <% 
                    }
                }
                %>
            </select>

            <label for="quantite">Quantit&eacute</label>
            <input type="number" id="quantite" name="quantite" min="1" required>

            <label for="qttEnfant">Quantit&eacute d'enfant</label>
            <input type="number" id="qttEnfant" name="qttEnfant" min="0" required>

            <label for="dateReservation">Date de R&eacuteservation</label>
            <input type="datetime-local" id="dateReservation" name="dateReservation" required>

            <label for="photoCin">Photo CIN</label>
            <input type="file" id="photoCin" name="photoCin" required>

            <center><button type="submit">Valider</button></center>
        </form>

        
    </div>
</body>
</html>