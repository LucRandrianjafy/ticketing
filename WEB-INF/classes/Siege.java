package model;

import connexion.*;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class Siege {

    private int id;
    private String nom;

    public Siege(int id, String nom) {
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

    public static List<Siege> getAll() {
        List<Siege> sieges = new ArrayList<>();
        String query = "SELECT * FROM siege";
        
        try (Connection conn = Connexion.getConnexion(); 
             PreparedStatement stmt = conn.prepareStatement(query);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                int id = rs.getInt("id");
                String nom = rs.getString("nom");

                Siege siege = new Siege(id, nom);
                sieges.add(siege);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return sieges;
    }
}
