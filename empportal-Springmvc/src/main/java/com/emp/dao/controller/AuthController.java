package com.emp.dao.controller;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.emp.dao.UserDao;
import com.emp.dao.model.Users;

@Controller
public class AuthController {

    @Autowired
    UserDao userDao;



    @RequestMapping("/")
    public String home() {
        return "redirect:/login";
    }

    // SHOW REGISTER PAGE
    @RequestMapping("/register")
    public String showRegister(Model m) {
        m.addAttribute("user", new Users());
        return "register";
    }

    // SAVE USER
    @RequestMapping(value = "/saveUser", method = RequestMethod.POST)
    public String save(@ModelAttribute Users user) {
        userDao.save(user);
        return "redirect:/login";
    }

    // SHOW LOGIN PAGE
    @RequestMapping("/login")
    public String showLogin() {
        return "login";
    }

    // LOGIN CHECK
    @RequestMapping(value = "/doLogin", method = RequestMethod.POST)
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        HttpSession session,
                        Model m) {

        Users user = userDao.login(username, password);

        if (user != null) {
        	session.setAttribute("user", user);
            return "redirect:/index";
        } else {
            m.addAttribute("error", "Invalid Username or Password");
            return "login";
        }
    }
}