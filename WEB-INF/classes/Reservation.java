package model;

import connexion.*;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import java.time.LocalDateTime;

public class Reservation {
    private int id;
    private int idVol;
    private String nomVol;
    private int idUser;
    private String nomUser;
    private String prenomUser;
    private int idTypeSiege;
    private String typeSiege;
    private int quantite;
    private int qttEnfant;
    private LocalDateTime dateReservation;
    private String photoCin;

    public Reservation() {}

    public Reservation(int id, int idVol, String nomVol, int idUser, String nomUser, String prenomUser, 
                       int idTypeSiege, String typeSiege, int quantite, int qttEnfant, LocalDateTime dateReservation, String photoCin) {
        this.id = id;
        this.idVol = idVol;
        this.nomVol = nomVol;
        this.idUser = idUser;
        this.nomUser = nomUser;
        this.prenomUser = prenomUser;
        this.idTypeSiege = idTypeSiege;
        this.typeSiege = typeSiege;
        this.quantite = quantite;
        this.qttEnfant = qttEnfant;
        this.dateReservation = dateReservation;
        this.photoCin = photoCin;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getIdVol() { return idVol; }
    public void setIdVol(int idVol) { this.idVol = idVol; }

    public String getNomVol() { return nomVol; }
    public void setNomVol(String nomVol) { this.nomVol = nomVol; }

    public int getIdUser() { return idUser; }
    public void setIdUser(int idUser) { this.idUser = idUser; }

    public String getNomUser() { return nomUser; }
    public void setNomUser(String nomUser) { this.nomUser = nomUser; }

    public String getPrenomUser() { return prenomUser; }
    public void setPrenomUser(String prenomUser) { this.prenomUser = prenomUser; }

    public int getIdTypeSiege() { return idTypeSiege; }
    public void setIdTypeSiege(int idTypeSiege) { this.idTypeSiege = idTypeSiege; }

    public String getTypeSiege() { return typeSiege; }
    public void setTypeSiege(String typeSiege) { this.typeSiege = typeSiege; }

    public int getQuantite() { return quantite; }
    public void setQuantite(int quantite) { this.quantite = quantite; }
    
    public int getQttEnfant() { return qttEnfant; }
    public void setQttEnfant(int qttEnfant) { this.qttEnfant = qttEnfant; }

    public LocalDateTime getDateReservation() { return dateReservation; }
    public void setDateReservation(LocalDateTime dateReservation) { this.dateReservation = dateReservation; }

    public String getPhotoCin() { return photoCin; }
    public void setPhotoCin(String photoCin) { this.photoCin = photoCin; }

    public static List<Reservation> getAll() {
        List<Reservation> reservations = new ArrayList<>();
        String sql = "SELECT * FROM v_label_reservation";

        try (Connection connection = Connexion.getConnexion();
             Statement statement = connection.createStatement();
             ResultSet resultSet = statement.executeQuery(sql)) {

            while (resultSet.next()) {
                Reservation reservation = new Reservation(
                        resultSet.getInt("id_reservation"),
                        resultSet.getInt("id_vol"),
                        resultSet.getString("nom_vol"),
                        resultSet.getInt("id_user"),
                        resultSet.getString("nom_user"),
                        resultSet.getString("prenom_user"),
                        resultSet.getInt("id_type_siege"),
                        resultSet.getString("type_siege"),
                        resultSet.getInt("quantite"),
                        resultSet.getInt("qtt_enfant"),
                        resultSet.getTimestamp("date_reservation").toLocalDateTime(),
                        resultSet.getString("photo_cin")
                );
                reservations.add(reservation);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reservations;
    }

    public static Reservation getById(int id) {
        String sql = "SELECT * FROM v_label_reservation WHERE id_reservation = ?";
        try (Connection connection = Connexion.getConnexion();
            PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            preparedStatement.setInt(1, id);
            ResultSet resultSet = preparedStatement.executeQuery();
            if (resultSet.next()) {
                return new Reservation(
                    resultSet.getInt("id_reservation"),
                    resultSet.getInt("id_vol"),
                    resultSet.getString("nom_vol"),
                    resultSet.getInt("id_user"),
                    resultSet.getString("nom_user"),
                    resultSet.getString("prenom_user"),
                    resultSet.getInt("id_type_siege"),
                    resultSet.getString("type_siege"),
                    resultSet.getInt("quantite"),
                    resultSet.getInt("qtt_enfant"),
                    resultSet.getTimestamp("date_reservation").toLocalDateTime(),
                    resultSet.getString("photo_cin")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }


    public static List<Reservation> getByIdUser(int idUser) {
        List<Reservation> reservations = new ArrayList<>();
        String sql = "SELECT * FROM v_label_reservation WHERE id_user = ?";

        try (Connection connection = Connexion.getConnexion();
            PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setInt(1, idUser);
            ResultSet resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                Reservation reservation = new Reservation(
                        resultSet.getInt("id_reservation"),
                        resultSet.getInt("id_vol"),
                        resultSet.getString("nom_vol"),
                        resultSet.getInt("id_user"),
                        resultSet.getString("nom_user"),
                        resultSet.getString("prenom_user"),
                        resultSet.getInt("id_type_siege"),
                        resultSet.getString("type_siege"),
                        resultSet.getInt("quantite"),
                        resultSet.getInt("qtt_enfant"),
                        resultSet.getTimestamp("date_reservation").toLocalDateTime(),
                        resultSet.getString("photo_cin")
                );
                reservations.add(reservation);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reservations;
    }


    public static void insert(Reservation reservation) throws SQLException {
        String sql = "INSERT INTO reservation (id_vol, id_user, id_type_siege, quantite, qtt_enfant, date_reservation, photo_cin) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection connection = Connexion.getConnexion();
            PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setInt(1, reservation.getIdVol());
            preparedStatement.setInt(2, reservation.getIdUser());
            preparedStatement.setInt(3, reservation.getIdTypeSiege());
            preparedStatement.setInt(4, reservation.getQuantite());
            preparedStatement.setInt(5, reservation.getQttEnfant());
            preparedStatement.setTimestamp(6, Timestamp.valueOf(reservation.getDateReservation()));
            preparedStatement.setString(7, reservation.getPhotoCin());

            int rowsInserted = preparedStatement.executeUpdate();
            if (rowsInserted <= 0) {
                throw new SQLException("L'insertion de la réservation a échoué : aucune ligne affectée.");
            }
        } catch (SQLException e) {
            throw e; // Relancer l’exception pour qu’elle soit capturée par le contrôleur
        }
    }

   public static void delete(int reservationId) throws SQLException {
        String sql = "DELETE FROM reservation WHERE id = ?";
        try (Connection connection = Connexion.getConnexion();
            PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            preparedStatement.setInt(1, reservationId);
            int rowsDeleted = preparedStatement.executeUpdate();
            if (rowsDeleted <= 0) {
                throw new SQLException("Aucune réservation trouvée avec l’ID " + reservationId);
            }
        } catch (SQLException e) {
            throw e; // Relancer l’exception pour qu’elle soit capturée par le contrôleur
        }
    }
}