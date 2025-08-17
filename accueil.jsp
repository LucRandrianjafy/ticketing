<%@page import="java.util.List" %>
<%@page import="model.Vol" %>
<%@ include file="sidebars.html" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des vols</title>
    <style>
        body {
            background-color: #f7f7f7;
            color: #333;
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            font-family: "Times New Roman", Times, serif;
            font-size: 20px;
        }

        h2 {
            text-align: center;
            color: #4a90e2;
        }

        table {
            width: 75%;
            border-collapse: collapse;
            margin-left: 350px;
            background-color: rgba(255, 255, 255, 0.8);
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.1);
        }

        th {
            background-color: #6c7c87;
            color: white;
            padding: 12px;
            text-align: left;
            font-size: 16px;
        }

        td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }

        tr:nth-child(even) {
            background-color: rgba(245, 245, 245, 0.6);
        }

        tr:hover {
            background-color: rgba(200, 200, 200, 0.6);
        }

        p {
            color: #e74c3c;
            text-align: center;
        }

        button {
            background-color: rgba(255, 255, 255, 0.3);
            color: #fff;
            border: none;
            padding: 10px 20px;
            cursor: pointer;
            border-radius: 8px;
            font-size: 14px;
            backdrop-filter: blur(5px);
            box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }

        button.modify {
            background-color: rgba(60, 179, 113, 0.6);
        }

        button.delete {
            background-color: rgba(231, 76, 60, 0.6);
        }

        button.modify:hover {
            background-color: rgba(60, 179, 113, 0.8);
            transform: translateY(-3px);
        }

        button.delete:hover {
            background-color: rgba(231, 76, 60, 0.8);
            transform: translateY(-3px);
        }


        form {
            display: inline;
        }

        td, th {
            padding: 10px;
        }
    </style>
</head>
<body>
    <% String error = (String) request.getAttribute("error"); %>
    <% if (error != null) { %>
        <p><%= error %></p>
    <% } %>

    <h2>Liste des vols</h2>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nom</th>
                <th>ID Avion</th>
                <th>Modele Avion</th>
                <th>Ville Depart</th>
                <th>Ville Arrivee</th>
                <th>Date</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<Vol> vols = (List<Vol>) request.getAttribute("vols");
                if (vols != null) {
                    for (Vol vol : vols) {
            %>
            <tr>
                <td><%= vol.getVolId() %></td>
                <td><%= vol.getVolNom() %></td>
                <td><%= vol.getAvionId() %></td>
                <td><%= vol.getAvionModele() %></td>
                <td><%= vol.getVilleDepart() %></td>
                <td><%= vol.getVilleArrivee() %></td>
                <td><%= vol.getDateVol() %></td>
                <td>
                    <form action="/Ticketing/vol/modify" method="GET">
                        <input type="hidden" name="id" value="<%= vol.getVolId() %>">
                        <button type="submit" class="modify">Modifier</button>
                    </form>
                    <form action="/Ticketing/vol/delete" method="POST">
                        <input type="hidden" name="id" value="<%= vol.getVolId() %>">
                        <button type="submit" class="delete" onclick="return confirm('Voulez-vous vraiment supprimer ce vol ?');">Supprimer</button>
                    </form>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="10">Aucun vol disponible.</td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
</body>
</html>
