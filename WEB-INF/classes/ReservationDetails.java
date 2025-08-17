package model;

import connexion.*;

import java.util.Date;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class ReservationDetails {
    private int reservationId;
    private int idVol;
    private String nomVol;
    private int idUser;
    private String nomUser;
    private String prenomUser;
    private String emailUser;
    private int idTypeSiege;
    private String typeSiege;
    private String imageCIN;
    private int quantite;
    private int qttEnfant;
    private Date dateReservation;
    private int siegesAdultesEnPromotion;
    private int siegesEnfantsEnPromotion;
    private int siegesAdultesSansPromotion;
    private int siegesEnfantsSansPromotion;
    private double pourcentagePromotion;
    private double enfantPourcentage;
    private double prixUnitaire;
    private double prixTotalFinal;

    // Constructeur
    public ReservationDetails() {}

    // Getters
    public int getReservationId() { return reservationId; }
    public int getIdVol() { return idVol; }
    public String getNomVol() { return nomVol; }
    public int getIdUser() { return idUser; }
    public String getNomUser() { return nomUser; }
    public String getPrenomUser() { return prenomUser; }
    public String getEmailUser() { return emailUser; }
    public int getIdTypeSiege() { return idTypeSiege; }
    public String getTypeSiege() { return typeSiege; }
    public String getImageCIN() { return imageCIN; }
    public int getQuantite() { return quantite; }
    public int getQttEnfant() { return qttEnfant; }
    public Date getDateReservation() { return dateReservation; }
    public int getSiegesAdultesEnPromotion() { return siegesAdultesEnPromotion; }
    public int getSiegesEnfantsEnPromotion() { return siegesEnfantsEnPromotion; }
    public int getSiegesAdultesSansPromotion() { return siegesAdultesSansPromotion; }
    public int getSiegesEnfantsSansPromotion() { return siegesEnfantsSansPromotion; }
    public double getPourcentagePromotion() { return pourcentagePromotion; }
    public double getEnfantPourcentage() { return enfantPourcentage; }
    public double getPrixUnitaire() { return prixUnitaire; }
    public double getPrixTotalFinal() { return prixTotalFinal; }

    // Setters
    public void setReservationId(int reservationId) { this.reservationId = reservationId; }
    public void setIdVol(int idVol) { this.idVol = idVol; }
    public void setNomVol(String nomVol) { this.nomVol = nomVol; }
    public void setIdUser(int idUser) { this.idUser = idUser; }
    public void setNomUser(String nomUser) { this.nomUser = nomUser; }
    public void setPrenomUser(String prenomUser) { this.prenomUser = prenomUser; }
    public void setEmailUser(String emailUser) { this.emailUser = emailUser; }
    public void setIdTypeSiege(int idTypeSiege) { this.idTypeSiege = idTypeSiege; }
    public void setTypeSiege(String typeSiege) { this.typeSiege = typeSiege; }
    public void setImageCIN(String imageCIN) { this.imageCIN = imageCIN; }
    public void setQuantite(int quantite) { this.quantite = quantite; }
    public void setQttEnfant(int qttEnfant) { this.qttEnfant = qttEnfant; }
    public void setDateReservation(Date dateReservation) { this.dateReservation = dateReservation; }
    public void setSiegesAdultesEnPromotion(int siegesAdultesEnPromotion) { 
        this.siegesAdultesEnPromotion = siegesAdultesEnPromotion; 
    }
    public void setSiegesEnfantsEnPromotion(int siegesEnfantsEnPromotion) { 
        this.siegesEnfantsEnPromotion = siegesEnfantsEnPromotion; 
    }
    public void setSiegesAdultesSansPromotion(int siegesAdultesSansPromotion) { 
        this.siegesAdultesSansPromotion = siegesAdultesSansPromotion; 
    }
    public void setSiegesEnfantsSansPromotion(int siegesEnfantsSansPromotion) { 
        this.siegesEnfantsSansPromotion = siegesEnfantsSansPromotion; 
    }
    public void setPourcentagePromotion(double pourcentagePromotion) { 
        this.pourcentagePromotion = pourcentagePromotion; 
    }
    public void setEnfantPourcentage(double enfantPourcentage) { 
        this.enfantPourcentage = enfantPourcentage; 
    }
    public void setPrixUnitaire(double prixUnitaire) { this.prixUnitaire = prixUnitaire; }
    public void setPrixTotalFinal(double prixTotalFinal) { this.prixTotalFinal = prixTotalFinal; }

    public static List<ReservationDetails> getAll() {
        List<ReservationDetails> reservations = new ArrayList<>();
        try (Connection connection = Connexion.getConnexion()) {
            PreparedStatement statement = connection.prepareStatement(
                "SELECT * FROM reservation_details_view ORDER BY id_vol, date_reservation"
            );
            ResultSet resultSet = statement.executeQuery();
            
            while (resultSet.next()) {
                ReservationDetails reservation = new ReservationDetails();
                reservation.setReservationId(resultSet.getInt("reservation_id"));
                reservation.setIdVol(resultSet.getInt("id_vol"));
                reservation.setNomVol(resultSet.getString("nom_vol"));
                reservation.setIdUser(resultSet.getInt("id_user"));
                reservation.setNomUser(resultSet.getString("nom_user"));
                reservation.setPrenomUser(resultSet.getString("prenom_user"));
                reservation.setEmailUser(resultSet.getString("email_user"));
                reservation.setIdTypeSiege(resultSet.getInt("id_type_siege"));
                reservation.setTypeSiege(resultSet.getString("type_siege"));
                reservation.setImageCIN(resultSet.getString("photo_cin"));
                reservation.setQuantite(resultSet.getInt("quantite"));
                reservation.setQttEnfant(resultSet.getInt("qtt_enfant"));
                reservation.setDateReservation(resultSet.getDate("date_reservation"));
                reservation.setSiegesAdultesEnPromotion(resultSet.getInt("sieges_adultes_en_promotion"));
                reservation.setSiegesEnfantsEnPromotion(resultSet.getInt("sieges_enfants_en_promotion"));
                reservation.setSiegesAdultesSansPromotion(resultSet.getInt("sieges_adultes_sans_promotion"));
                reservation.setSiegesEnfantsSansPromotion(resultSet.getInt("sieges_enfants_sans_promotion"));
                reservation.setPourcentagePromotion(resultSet.getDouble("pourcentage_promotion"));
                reservation.setEnfantPourcentage(resultSet.getDouble("enfant_pourcentage"));
                reservation.setPrixUnitaire(resultSet.getDouble("prix_unitaire"));
                reservation.setPrixTotalFinal(resultSet.getDouble("prix_total_final"));
                reservations.add(reservation);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return reservations;
    }

    public static ReservationDetails getById(int reservationId) {
        ReservationDetails reservation = null;
        try (Connection connection = Connexion.getConnexion()) {
            PreparedStatement statement = connection.prepareStatement(
                "SELECT * FROM reservation_details_view WHERE reservation_id = ?"
            );
            statement.setInt(1, reservationId);
            ResultSet resultSet = statement.executeQuery();
            
            if (resultSet.next()) {
                reservation = new ReservationDetails();
                reservation.setReservationId(resultSet.getInt("reservation_id"));
                reservation.setIdVol(resultSet.getInt("id_vol"));
                reservation.setNomVol(resultSet.getString("nom_vol"));
                reservation.setIdUser(resultSet.getInt("id_user"));
                reservation.setNomUser(resultSet.getString("nom_user"));
                reservation.setPrenomUser(resultSet.getString("prenom_user"));
                reservation.setEmailUser(resultSet.getString("email_user"));
                reservation.setIdTypeSiege(resultSet.getInt("id_type_siege"));
                reservation.setTypeSiege(resultSet.getString("type_siege"));
                reservation.setQuantite(resultSet.getInt("quantite"));
                reservation.setQttEnfant(resultSet.getInt("qtt_enfant"));
                reservation.setImageCIN(resultSet.getString("photo_cin"));
                reservation.setDateReservation(resultSet.getDate("date_reservation"));
                reservation.setSiegesAdultesEnPromotion(resultSet.getInt("sieges_adultes_en_promotion"));
                reservation.setSiegesEnfantsEnPromotion(resultSet.getInt("sieges_enfants_en_promotion"));
                reservation.setSiegesAdultesSansPromotion(resultSet.getInt("sieges_adultes_sans_promotion"));
                reservation.setSiegesEnfantsSansPromotion(resultSet.getInt("sieges_enfants_sans_promotion"));
                reservation.setPourcentagePromotion(resultSet.getDouble("pourcentage_promotion"));
                reservation.setEnfantPourcentage(resultSet.getDouble("enfant_pourcentage"));
                reservation.setPrixUnitaire(resultSet.getDouble("prix_unitaire"));
                reservation.setPrixTotalFinal(resultSet.getDouble("prix_total_final"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reservation;
    }

}