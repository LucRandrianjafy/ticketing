package dao;

import connexion.*;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;


public class AdminDAO{
    public static String verifyAdmin(String email, String mdp) {
        Connection connection = Connexion.getConnexion();

        if (connection != null) {
            String query = "SELECT * FROM admin WHERE email = ?";
            
            try (PreparedStatement stmt = connection.prepareStatement(query)) {
                stmt.setString(1, email);
                ResultSet resultSet = stmt.executeQuery();

                if (resultSet.next()) {
                    String storedPassword = resultSet.getString("password");

                    if (storedPassword.equals(mdp)) {
                        String id = resultSet.getString("id");
                        return id;
                    } else {
                        System.out.println("Mot de passe incorrect.");
                        return "";
                    }
                } else {
                    System.out.println("Aucun utilisateur trouvé avec cet email.");
                    return "";
                }

            } catch (SQLException e) {
                System.err.println("Erreur lors de la vérification de l'admin.");
                e.printStackTrace();
                return "";
            } finally {
                try {
                    if (connection != null) {
                        connection.close();
                    }
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        } else {
            System.err.println("Impossible de se connecter à la base de données.");
            return "";
        }
    }

    public static String verifyUser(String email, String mdp) {
        Connection connection = Connexion.getConnexion();

        if (connection != null) {
            String query = "SELECT * FROM \"user\" WHERE email = ?";
            
            try (PreparedStatement stmt = connection.prepareStatement(query)) {
                stmt.setString(1, email);
                ResultSet resultSet = stmt.executeQuery();

                if (resultSet.next()) {
                    String storedPassword = resultSet.getString("password");

                    if (storedPassword.equals(mdp)) {
                        String id = resultSet.getString("id");
                        return id;
                    } else {
                        System.out.println("Mot de passe incorrect.");
                        return "";
                    }
                } else {
                    System.out.println("Aucun utilisateur trouvé avec cet email.");
                    return "";
                }

            } catch (SQLException e) {
                System.err.println("Erreur lors de la vérification de l'admin.");
                e.printStackTrace();
                return "";
            } finally {
                try {
                    if (connection != null) {
                        connection.close();
                    }
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        } else {
            System.err.println("Impossible de se connecter à la base de données.");
            return "";
        }
    }

}