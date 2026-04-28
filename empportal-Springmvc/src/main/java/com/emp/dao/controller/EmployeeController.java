package com.emp.dao.controller;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.emp.dao.EmployeeDao;
import com.emp.model.Employee;

@Controller
public class EmployeeController {

    @Autowired
    EmployeeDao dao;

//    // READ
//    @RequestMapping("/index")
//    public String view(Model m) {
//        List<Employee> list = dao.getEmployees();
//        m.addAttribute("list", list);
//        return "index";
//    }

    // CREATE FORM
    @RequestMapping("/empform")
    public String showForm(Model model) {
        model.addAttribute("employee", new Employee());
        return "add_emp";
    }

    // SAVE
    @RequestMapping(value = "/add", method = RequestMethod.POST)
    public String save(@ModelAttribute("employee") Employee emp) {
        dao.save(emp);
        return "redirect:/index";
    }

    // DELETE
    @RequestMapping("/deleteemp/{id}")
    public String delete(@PathVariable int id) {
        dao.delete(id);
        return "redirect:/index";
    }

    // EDIT FORM
    @RequestMapping("/editEmpForm/{id}")
    public String edit(@PathVariable int id, Model m) {
        Employee e = dao.getEmpById(id);
        m.addAttribute("employee", e);
        return "edit_emp";
    }

    // UPDATE
    @RequestMapping(value = "/update", method = RequestMethod.POST)
    public String update(@ModelAttribute("employee") Employee e) {
        dao.update(e);
        return "redirect:/index";
    }

    @RequestMapping("/index")
    public String index(HttpSession session, Model m) {

        if (session.getAttribute("user") == null) {
            return "redirect:/login";   // 🚨 block direct access
        }

        List<Employee> list = dao.getEmployees();
        m.addAttribute("list", list);
        return "index";
    }

    @RequestMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}