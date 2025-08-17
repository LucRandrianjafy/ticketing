package controller;

import dao.AdminDAO; 
import model.Vol; 

import annotation.*;
import util.*;
import session.*;

import java.util.ArrayList;
import java.util.List;

@MyAnnotation("controller")
public class LoginController {

    @Verb.Post
    @Url("/login/admin")
    public ModelView verifyAdmin(
        @Validation.Email(message = "Email is invalid") @AnnotationParameter(name = "email") String email, 
        @Validation.NotNull(message = "Password cannot be null") @AnnotationParameter(name = "password") String password,
        MySession session) {

        ModelView mv;
        String adminId = AdminDAO.verifyAdmin(email, password);
        boolean isAdminValid = (adminId != null && !adminId.isEmpty());

        if (isAdminValid) {
            session.addAttribute("user_role", "admin");
            session.addAttribute("id_admin", adminId);
        }

        String redirectPage = isAdminValid ? "../accueil.jsp" : "../form.jsp?error=Invalid User";
        System.out.println(redirectPage);

        mv = new ModelView(redirectPage);
        mv.add("vols", Vol.getAll());

        return mv;
    }

    @Verb.Post
    @Url("/disconnect/admin")
    public ModelView disconnectAdmin(MySession session) {
        session.removeAttribute("user_role");
        return new ModelView("../form.jsp");
    }

    @Verb.Post
    @Url("/login/user")
    public ModelView verifyUser(
        @Validation.Email(message = "Email is invalid") @AnnotationParameter(name = "email") String email, 
        @Validation.NotNull(message = "Password cannot be null") @AnnotationParameter(name = "password") String password,
        MySession session) {

        ModelView mv;
        String userId = AdminDAO.verifyUser(email, password);
        boolean isUserValid = (userId != null && !userId.isEmpty());
        if( isUserValid ){
            session.addAttribute("id_user", userId);
        }

        String redirectPage = isUserValid ? "../accueil-user.jsp" : "../form-user.jsp?error=Invalid User";
        System.out.println(redirectPage);

        mv = new ModelView(redirectPage);
        mv.add("vols", Vol.getAll());

        return mv;
    }

}
