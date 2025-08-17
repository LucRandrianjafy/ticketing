package controller;

import model.Vol; 
import model.Ville; 
import model.Avion; 

import annotation.*;
import util.*;
import session.*;

import java.util.ArrayList;
import java.util.List;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

@MyAnnotation("controller")
public class VolController{

    @Verb.Post
    @Auth(role="admin")
    @Url("/vol/delete")
    public ModelView deleteVol(@AnnotationParameter(name = "id") String id) {
        boolean isDeleted = Vol.delete(Integer.parseInt(id));
        String error = isDeleted ? null : "Erreur lors de la suppression du vol.";

        ModelView mv = new ModelView("../accueil.jsp");
        mv.add("error", error);

        List<Vol> vols = Vol.getAll();
        mv.add("vols", vols);

        return mv;
    }

    @Verb.Get
    @Url("/vol/read")
    public ModelView getAll() {
        List<Ville> villes = Ville.getAll();
        List<Avion> avions = Avion.getAll();

        ModelView mv = new ModelView("../search-vol.jsp");
        mv.add("villes", villes);
        mv.add("avions", avions);

        return mv;
    }

    @Verb.Get
    @Url("/vol/modify")
    public ModelView modifyVol(@AnnotationParameter(name = "id") String id) {
        Vol vol = Vol.getById(Integer.parseInt(id));
        List<Ville> villes = Ville.getAll();
        List<Avion> avions = Avion.getAll();

        ModelView mv = new ModelView("../modification.jsp");
        mv.add("vol", vol);
        mv.add("villes", villes);
        mv.add("avions", avions);

        return mv;
    }

    @Verb.Post
    @Auth(role="admin")
    @Url("/apply/modify")
    public ModelView applyModif(@AnnotationParameter(name = "id") String id, 
                                @AnnotationParameter(name = "volNom") String volNom, 
                                @AnnotationParameter(name = "avionModele") int avionId,   
                                @AnnotationParameter(name = "villeDepart") String villeDepartStr,   
                                @AnnotationParameter(name = "villeArrivee") String villeArriveeStr,   
                                @AnnotationParameter(name = "dateVol") String dateVol) throws Exception {

        try {

            // Conversion des valeurs
            LocalDateTime localDateTime = LocalDateTime.parse(dateVol, DateTimeFormatter.ISO_LOCAL_DATE_TIME);
            Timestamp timestampDateVol = Timestamp.valueOf(localDateTime);

            int volId = Integer.parseInt(id);
            int villeDepart = Integer.parseInt(villeDepartStr);
            int villeArrivee = Integer.parseInt(villeArriveeStr);

            // Affichage après conversion
            System.out.println("Date du vol (Timestamp) : " + timestampDateVol);

            // Modification du vol
            boolean isModified = Vol.modify(volId, avionId, villeDepart, villeArrivee, timestampDateVol);

            if (isModified) {
                ModelView mv = new ModelView("../accueil.jsp");
                List<Vol> vols = Vol.getAll();
                mv.add("vols", vols);
                return mv;
            } else {
                throw new Exception("La modification du vol a échoué");
            }
        } catch (Exception e) {
            throw new Exception("Erreur lors de la modification : " + e.getMessage(), e);
        }
    }

    @Verb.Post
    @Url("/vol/search")
    public ModelView search(@AnnotationParameter(name = "avionId") int avionId,   
                            @AnnotationParameter(name = "villeDepart") String villeDepartStr,   
                            @AnnotationParameter(name = "villeArrivee") String villeArriveeStr,   
                            @AnnotationParameter(name = "dateVol") String dateVol) throws Exception {
        try {
            // Conversion de la date
            LocalDate localDate = LocalDate.parse(dateVol, DateTimeFormatter.ISO_LOCAL_DATE);
            Timestamp timestampDateVol = Timestamp.valueOf(localDate.atStartOfDay()); // Date avec heure 00:00:00

            int villeDepart = Integer.parseInt(villeDepartStr);
            int villeArrivee = Integer.parseInt(villeArriveeStr);

            // Affichage après conversion
            System.out.println("Date du vol (Timestamp à minuit) : " + timestampDateVol);

            // Recherche des vols
            List<Vol> vols = Vol.searchByCriteria(avionId, villeDepart, villeArrivee, timestampDateVol);

            // Vérification si des vols ont été trouvés
            ModelView mv = new ModelView("../accueil-user.jsp");
            mv.add("vols", vols);

            return mv;

        } catch (NumberFormatException e) {
            throw new Exception("Erreur de conversion des villes en entier : " + e.getMessage(), e);
        } catch (Exception e) {
            throw new Exception("Erreur lors de la recherche : " + e.getMessage(), e);
        }
    }



}