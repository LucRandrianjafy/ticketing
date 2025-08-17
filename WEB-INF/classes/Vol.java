package model;

import connexion.*;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class Vol {
    private int volId;
    private String volNom;
    private int avionId;
    private String avionModele;
    private int villeDepartId;
    private String villeDepart;
    private int villeArriveeId;
    private String villeArrivee;
    private java.sql.Timestamp dateVol;

    public Vol(int volId, String volNom, int avionId, String avionModele, int villeDepartId, String villeDepart, int villeArriveeId, String villeArrivee, java.sql.Timestamp dateVol) {
        this.volId = volId;
        this.volNom = volNom;
        this.avionId = avionId;
        this.avionModele = avionModele;
        this.villeDepartId = villeDepartId;
        this.villeDepart = villeDepart;
        this.villeArriveeId = villeArriveeId;
        this.villeArrivee = villeArrivee;
        this.dateVol = dateVol;
    }

    public int getVolId() {
        return volId;
    }

    public void setVolId(int volId) {
        this.volId = volId;
    }

    public String getVolNom() {
        return volNom;
    }

    public void setVolNom(String volNom) {
        this.volNom = volNom;
    }

    public int getAvionId() {
        return avionId;
    }

    public void setAvionId(int avionId) {
        this.avionId = avionId;
    }

    public String getAvionModele() {
        return avionModele;
    }

    public void setAvionModele(String avionModele) {
        this.avionModele = avionModele;
    }

    public int getVilleDepartId() {
        return villeDepartId;
    }

    public void setVilleDepartId(int villeDepartId) {
        this.villeDepartId = villeDepartId;
    }

    public String getVilleDepart() {
        return villeDepart;
    }

    public void setVilleDepart(String villeDepart) {
        this.villeDepart = villeDepart;
    }

    public int getVilleArriveeId() {
        return villeArriveeId;
    }

    public void setVilleArriveeId(int villeArriveeId) {
        this.villeArriveeId = villeArriveeId;
    }

    public String getVilleArrivee() {
        return villeArrivee;
    }

    public void setVilleArrivee(String villeArrivee) {
        this.villeArrivee = villeArrivee;
    }

    public java.sql.Timestamp getDateVol() {
        return dateVol;
    }

    public void setDateVol(java.sql.Timestamp dateVol) {
        this.dateVol = dateVol;
    }

    public static List<Vol> getAll() {
        List<Vol> vols = new ArrayList<>();
        String query = "SELECT * FROM v_label_vol ORDER BY vol_id";

        try (Connection connection = Connexion.getConnexion();
             PreparedStatement preparedStatement = connection.prepareStatement(query);
             ResultSet resultSet = preparedStatement.executeQuery()) {

            while (resultSet.next()) {
                Vol vol = new Vol(
                    resultSet.getInt("vol_id"),
                    resultSet.getString("vol_nom"),
                    resultSet.getInt("avion_id"),
                    resultSet.getString("avion_modele"),
                    resultSet.getInt("ville_depart_id"),
                    resultSet.getString("ville_depart"),
                    resultSet.getInt("ville_arrivee_id"),
                    resultSet.getString("ville_arrivee"),
                    resultSet.getTimestamp("date_vol")
                );
                vols.add(vol);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return vols;
    }

    public static Vol getById(int id) {
        Vol vol = null;
        String query = "SELECT * FROM v_label_vol WHERE vol_id = ?";

        try (Connection connection = Connexion.getConnexion();
            PreparedStatement preparedStatement = connection.prepareStatement(query)) {

            preparedStatement.setInt(1, id);
            
            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                if (resultSet.next()) {
                    vol = new Vol(
                        resultSet.getInt("vol_id"),
                        resultSet.getString("vol_nom"),
                        resultSet.getInt("avion_id"),
                        resultSet.getString("avion_modele"),
                        resultSet.getInt("ville_depart_id"),
                        resultSet.getString("ville_depart"),
                        resultSet.getInt("ville_arrivee_id"),
                        resultSet.getString("ville_arrivee"),
                        resultSet.getTimestamp("date_vol")
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return vol;
    }


    public static boolean delete(int id) {
        String query = "DELETE FROM vol WHERE id = ?";
        try (Connection connection = Connexion.getConnexion();
            PreparedStatement preparedStatement = connection.prepareStatement(query)) {
            
            preparedStatement.setInt(1, id);
            int rowsAffected = preparedStatement.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }


        public static boolean modify(int volId, int avionId, 
                                int villeDepart, int villeArrivee, java.sql.Timestamp dateVol) {
            String query = "UPDATE vol_avion SET id_avion = ?, id_ville_depart = ?, " +
                        "id_ville_arrivee = ?, date_depart = ? WHERE id_vol = ?";

            try (Connection connection = Connexion.getConnexion();
                PreparedStatement preparedStatement = connection.prepareStatement(query)) {

                preparedStatement.setInt(1, avionId);
                preparedStatement.setInt(2, villeDepart);
                preparedStatement.setInt(3, villeArrivee);
                preparedStatement.setTimestamp(4, dateVol);
                preparedStatement.setInt(5, volId);

                int rowsAffected = preparedStatement.executeUpdate();
                return rowsAffected > 0;

            } catch (SQLException e) {
                e.printStackTrace();
                return false;
            }
        }

    public static List<Vol> searchByCriteria(int avionId, int villeDepart, int villeArrivee, java.sql.Timestamp dateVol) {
        List<Vol> vols = new ArrayList<>();
        String query = "SELECT * FROM v_label_vol WHERE 1 = 1";

        if (avionId != -1) {
            query += " AND avion_id = ?";
        }
        if (villeDepart != -1) {
            query += " AND ville_depart_id = ?";
        }
        if (villeArrivee != -1) {
            query += " AND ville_arrivee_id = ?";
        }
        if (dateVol != null) {
            query += " AND DATE(date_vol) <= ?";
        }

        try (Connection connection = Connexion.getConnexion();
            PreparedStatement preparedStatement = connection.prepareStatement(query)) {

            int index = 1;
            if (avionId != -1) {
                preparedStatement.setInt(index++, avionId);
            }
            if (villeDepart != -1) {
                preparedStatement.setInt(index++, villeDepart);
            }
            if (villeArrivee != -1) {
                preparedStatement.setInt(index++, villeArrivee);
            }
            if (dateVol != null) {
                preparedStatement.setDate(index++, new java.sql.Date(dateVol.getTime())); // Convertir en `java.sql.Date`
            }

            ResultSet resultSet = preparedStatement.executeQuery();
            while (resultSet.next()) {
                Vol vol = new Vol(
                    resultSet.getInt("vol_id"),
                    resultSet.getString("vol_nom"),
                    resultSet.getInt("avion_id"),
                    resultSet.getString("avion_modele"),
                    resultSet.getInt("ville_depart_id"),
                    resultSet.getString("ville_depart"),
                    resultSet.getInt("ville_arrivee_id"),
                    resultSet.getString("ville_arrivee"),
                    resultSet.getTimestamp("date_vol")
                );
                vols.add(vol);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return vols;
    }



}
