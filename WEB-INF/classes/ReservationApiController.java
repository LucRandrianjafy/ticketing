package controller;

import model.*;
import annotation.*;
import java.util.List;
import com.google.gson.Gson;
import com.google.gson.JsonObject;
import com.google.gson.JsonArray;
import java.util.Map;
import java.util.HashMap;
import java.util.List;

@MyAnnotation("controller")
public class ReservationApiController {

    @RestAPI
    @Verb.Get
    @Url("/api/reservations")
    public Map<String, Object> getAll() {
        Map<String, Object> response = new HashMap<>();

        try {
            List<ReservationDetails> reservations = ReservationDetails.getAll();

            response.put("data", reservations);
            response.put("status", "success");
            response.put("count", reservations.size());

        } catch (Exception e) {
            response.put("status", "error");
            response.put("message", "Erreur lors de la récupération des réservations");
            response.put("details", e.getMessage());
        }

        return response;
    }

}
