package controller;

import model.Reservation;
import model.ReservationDetails;
import model.User;
import model.Vol;
import model.Siege;

import connexion.*;

import annotation.*;
import util.*;
import servlet.*;
import session.*;
import model.Ville; 
import model.Avion; 

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

import com.google.gson.Gson;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;

@MyAnnotation("controller")
public class ReservationController{

    @Verb.Post
    @Url("/reservation/form")
    public ModelView form() {
        ModelView mv = new ModelView("../form-reservation.jsp");

        List<User> users = User.getAll();
        List<Vol> vols = Vol.getAll();
        List<Siege> sieges = Siege.getAll();
        mv.add("users", users);
        mv.add("vols", vols);
        mv.add("sieges", sieges);

        return mv;
    }

    @Verb.Post
    @Url("/reservation/insert")
    public ModelView insert(
            @AnnotationParameter(name = "idVol") int idVol,
            @AnnotationParameter(name = "idUser") int idUser,
            @AnnotationParameter(name = "idSiege") int idSiege,
            @AnnotationParameter(name = "quantite") int quantite,
            @AnnotationParameter(name = "qttEnfant") int qttEnfant,
            @AnnotationParameter(name = "dateReservation") String dateReservation,
            @AnnotationParameter(name = "photoCin") FileUpload photoCin
    ) {
        ModelView mv = new ModelView("../form-reservation.jsp");
        Reservation reservation = new Reservation();
        
        try {
            reservation.setIdVol(idVol);
            reservation.setIdUser(idUser);
            reservation.setIdTypeSiege(idSiege);
            reservation.setQuantite(quantite);
            reservation.setQttEnfant(qttEnfant);
            
            LocalDateTime date = LocalDateTime.parse(dateReservation);
            reservation.setDateReservation(date);

            reservation.setPhotoCin(photoCin.getName());

            Reservation.insert(reservation); // Appel qui peut lancer une SQLException
            mv.add("reservationDetails", "Réservation insérée avec succès !");
        } catch (SQLException e) {
            // Capturer l’erreur SQL spécifique du trigger
            String errorMessage = e.getMessage();
            System.out.println("SQL ERROR: " + errorMessage);
            mv.add("reservationDetails", errorMessage); // Message du trigger
        } catch (Exception e) {
            // Capturer d’autres exceptions génériques
            System.out.println("ERROR: " + e.getMessage());
            mv.add("reservationDetails", "Erreur inattendue : " + e.getMessage());
        }

        return mv;
    }


    @Verb.Get
    @Auth(role="admin")
    @Url("/list/reservation")
    public ModelView getAll() {
        List<Reservation> reservations = Reservation.getAll();

        ModelView mv = new ModelView("../list-reservation.jsp");
        mv.add("reservations", reservations);
        return mv;
    }

    @Verb.Get
    @Auth(role="admin")
    @Url("/details/reservation")
    public ModelView getDetails() {
        List<ReservationDetails> reservations = ReservationDetails.getAll();

        ModelView mv = new ModelView("../list-reservation-details.jsp");
        mv.add("reservationsDetails", reservations);
        return mv;
    }

    @Verb.Post
    @Url("/user/reservation")
    public ModelView getByIdUser(MySession session) {
        String idUserStr = (session.getAttribute("id_user") != null) ? session.getAttribute("id_user").toString() : null;

        // Vérifier si l'ID utilisateur est présent et non vide
        if (idUserStr == null || idUserStr.trim().isEmpty()) {
            ModelView errorView = new ModelView("../error.jsp");
            errorView.add("errorMessage", "ID utilisateur introuvable dans la session.");
            return errorView;
        }

        int idUser;
        try {
            idUser = Integer.parseInt(idUserStr);
        } catch (NumberFormatException e) {
            ModelView errorView = new ModelView("../error.jsp");
            errorView.add("errorMessage", "ID utilisateur invalide.");
            return errorView;
        }

        List<Reservation> reservations = Reservation.getByIdUser(idUser);

        ModelView mv = new ModelView("../list-reservation-user.jsp");
        mv.add("reservations", reservations);
        return mv;
    }
    
    @Verb.Post
    @Url("/user/annulerReservation")
    public ModelView deleteReservation(MySession session, @AnnotationParameter(name = "reservationId") String reservationId) {
        // ModelView mv = new ModelView("../list-reservation-user.jsp");
        ModelView mv = getByIdUser(session);
        
        try {
            int id = Integer.parseInt(reservationId);
            Reservation.delete(id); // Appel qui peut lancer une SQLException
            mv.add("annulationMessage", "Réservation annulée avec succès !");
        } catch (SQLException e) {
            // Capturer l’erreur SQL spécifique du trigger
            String errorMessage = e.getMessage();
            System.out.println("SQL ERROR: " + errorMessage);
            mv.add("annulationMessage", errorMessage);
        } catch (Exception e) {
            // Capturer d’autres exceptions (ex. NumberFormatException)
            System.out.println("ERROR: " + e.getMessage());
            mv.add("annulationMessage", "Erreur inattendue lors de l’annulation : " + e.getMessage());
        }

        // UTIL FOR MODELVIEW

        return mv;
    }

    @RestAPI
    @Verb.Get
    @Url("/reservation/getById")
    public Map<String, Object> getById(@AnnotationParameter(name = "id") String id) {
        Map<String, Object> response = new HashMap<>();

        try {
            int reservationId = Integer.parseInt(id);  // Convertir l'ID en entier
            ReservationDetails reservation = ReservationDetails.getById(reservationId);  // Récupérer la réservation par ID

            if (reservation == null) {
                response.put("status", "error");
                response.put("message", "Réservation non trouvée");
                response.put("id", reservationId);
            } else {
                // Si la réservation est trouvée, préparer la réponse avec les détails
                response.put("status", "success");
                response.put("data", reservation);
            }
        } catch (NumberFormatException e) {
            response.put("status", "error");
            response.put("message", "ID invalide");
            response.put("details", e.getMessage());
        } catch (Exception e) {
            response.put("status", "error");
            response.put("message", "Erreur inattendue");
            response.put("details", e.getMessage());
        }

        return response;  // Retourner la réponse sous forme de Map pour une réponse JSON structurée
    }






}