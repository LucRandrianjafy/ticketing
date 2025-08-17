package controller;

import dao.AdminDAO; 
import model.Vol; 

import annotation.*;
import util.*;
import session.*;

import java.util.ArrayList;
import java.util.List;

@MyAnnotation("controller")
public class RouteController {
    @Verb.Get
    @Url("/login/form")
    public ModelView loginAdminForm(){
        return new ModelView("../form.jsp");     
    }

    @Verb.Get
    @Url("/login/form-user")
    public ModelView loginForm(){  
        return new ModelView("../form-user.jsp");  
    }

    @Verb.Get
    @Url("/list/vol")
    public ModelView listVol(){
        ModelView mv = new ModelView("../accueil.jsp");        
        mv.add("vols", Vol.getAll());
        return mv;
    }

    @Verb.Get
    @Url("/list/volUser")
    public ModelView listVolUser(){
        ModelView mv = new ModelView("../accueil-user.jsp");        
        mv.add("vols", Vol.getAll());
        return mv;
    }

    @Verb.Get
    @Url("/test/test")
    public ModelView test(){
        return new ModelView("../test.jsp");  
    }
}
