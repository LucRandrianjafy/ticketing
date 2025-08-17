<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@page import="model.Vol" %>
<%@page import="model.Ville" %>
<%@page import="model.Avion" %>
<%@page import="java.util.List" %>
<%@ include file="sidebars.html" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier un vol</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            padding: 20px;
        }
        h2 {
            text-align: center;
        }
        form {
            max-width: 600px;
            margin: 0 auto;
            background: #ffffff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
        }
        label {
            font-size: 16px;
            margin-bottom: 10px;
            display: block;
        }
        input[type="text"],
        input[type="number"],
        input[readonly],
        input[type="datetime-local"],
        select {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 16px;
            box-sizing: border-box;
        }
        select {
            -webkit-appearance: none;
            -moz-appearance: none;
            appearance: none;
            background-color: #ffffff;
            background-image: url('data:image/svg+xml,%3Csvg xmlns="http://www.w3.org/2000/svg" width="10" height="10" viewBox="0 0 10 10"%3E%3Cpath fill="%23000" d="M1 1l4 4 4-4z"/%3E%3C/svg%3E');
            background-repeat: no-repeat;
            background-position: right 10px center;
            background-size: 10px;
        }
        select:focus {
            border-color: #4CAF50;
            outline: none;
        }
        input[type="submit"] {
            width: 100%;
            padding: 10px;
            background-color: rgba(60, 179, 113, 0.6);
            border: none;
            border-radius: 5px;
            color: white;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        input[type="submit"]:hover {
            background-color: rgba(60, 179, 113, 0.8);
        }

    </style>
</head>
<body>

    <h2>Modifier le vol</h2>

    <form action="/Ticketing/apply/modify" method="POST">
        <input type="hidden" name="id" value="<%= ((Vol) request.getAttribute("vol")).getVolId() %>">
        
        <label for="volNom">Nom du vol :</label>
        <input readonly id="volNom" name="volNom" value="<%= ((Vol) request.getAttribute("vol")).getVolNom() %>" required>
        
        <label for="avionModele">Modèle de l'avion :</label>
        <select id="avionModele" name="avionModele" required>
            <%
                List<Avion> avions = (List<Avion>) request.getAttribute("avions");
                int avionId = ((Vol) request.getAttribute("vol")).getAvionId();
                for (Avion avion : avions) {
            %>
                <option value="<%= avion.getId() %>" <%= (avion.getId() == avionId) ? "selected" : "" %> >
                    <%= avion.getModele() %>
                </option>
            <% } %>
        </select>

        
        <label for="villeDepart">Ville de départ :</label>
        <select id="villeDepart" name="villeDepart" required>
            <% 
                List<Ville> villes = (List<Ville>) request.getAttribute("villes");
                int villeDepartId = ((Vol) request.getAttribute("vol")).getVilleDepartId(); 
                for (Ville ville : villes) { 
            %>
                <option value="<%= ville.getId() %>" <%= (ville.getId() == villeDepartId) ? "selected" : "" %> >
                    <%= ville.getNom() %>
                </option>
            <% } %>
        </select>

        <label for="villeArrivee">Ville d'arrivée :</label>
        <select id="villeArrivee" name="villeArrivee" required>
            <% 
                int villeArriveeId = ((Vol) request.getAttribute("vol")).getVilleArriveeId(); 
                for (Ville ville : villes) { 
            %>
                <option value="<%= ville.getId() %>" <%= (ville.getId() == villeArriveeId) ? "selected" : "" %> >
                    <%= ville.getNom() %>
                </option>
            <% } %>
        </select>
        
        <label for="dateVol">Date du vol :</label>
        <input type="datetime-local" id="dateVol" name="dateVol" 
               value="<%= ((Vol) request.getAttribute("vol")).getDateVol().toLocalDateTime().toString().substring(0, 16) %>" required>
        
        <input type="submit" value="Modifier">
    </form>

</body>
</html>
