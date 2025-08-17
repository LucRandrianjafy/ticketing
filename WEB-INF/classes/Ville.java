package model;

import connexion.*;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class Ville {
    private int id;
    private String nom;

    public Ville() {
    }

    public Ville(int id, String nom) {
        this.id = id;
        this.nom = nom;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public static List<Ville> getAll() {
        List<Ville> villes = new ArrayList<>();
        String query = "SELECT * FROM ville";

        try (Connection connection = Connexion.getConnexion();
             Statement statement = connection.createStatement();
             ResultSet resultSet = statement.executeQuery(query)) {

            while (resultSet.next()) {
                Ville ville = new Ville(
                        resultSet.getInt("id"),
                        resultSet.getString("nom")
                );
                villes.add(ville);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return villes;
    }

    public static Ville getById(int id) {
        Ville ville = null;
        String query = "SELECT * FROM ville WHERE id = ?";

        try (Connection connection = Connexion.getConnexion();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {
            preparedStatement.setInt(1, id);

            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                if (resultSet.next()) {
                    ville = new Ville(
                            resultSet.getInt("id"),
                            resultSet.getString("nom")
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return ville;
    }

    @Override
    public String toString() {
        return "Ville [id=" + id + ", nom=" + nom + "]";
    }
}
