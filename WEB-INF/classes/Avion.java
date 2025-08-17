package model;

import connexion.*;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class Avion {
    private int id;
    private String modele;
    private Date dateFabrication;

    public Avion(int id, String modele, Date dateFabrication) {
        this.id = id;
        this.modele = modele;
        this.dateFabrication = dateFabrication;
    }

    public int getId() {
        return id;
    }

    public String getModele() {
        return modele;
    }

    public Date getDateFabrication() {
        return dateFabrication;
    }

    public static List<Avion> getAll() {
        List<Avion> avions = new ArrayList<>();
        String query = "SELECT * FROM avion";

        try (Connection connection = Connexion.getConnexion();
             PreparedStatement preparedStatement = connection.prepareStatement(query);
             ResultSet resultSet = preparedStatement.executeQuery()) {

            while (resultSet.next()) {
                Avion avion = new Avion(
                    resultSet.getInt("id"),
                    resultSet.getString("modele"),
                    resultSet.getDate("date_fabrication")
                );
                avions.add(avion);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return avions;
    }

    public static Avion getById(int id) {
        String query = "SELECT * FROM avion WHERE id = ?";
        try (Connection connection = Connexion.getConnexion();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {

            preparedStatement.setInt(1, id);
            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                if (resultSet.next()) {
                    return new Avion(
                        resultSet.getInt("id"),
                        resultSet.getString("modele"),
                        resultSet.getDate("date_fabrication")
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
