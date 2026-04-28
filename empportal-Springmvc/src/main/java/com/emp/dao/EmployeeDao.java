package com.emp.dao;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;

import com.emp.model.Employee;

public class EmployeeDao {

    JdbcTemplate template;

    public void setTemplate(JdbcTemplate template) {
        this.template = template;
    }

    // CREATE
    public int save(Employee e) {
        String sql = "insert into employee67 values(?,?,?,?,?,?)";
        return template.update(sql,
                e.getEmpid(),
                e.getFirstname(),
                e.getLastname(),
                e.getAge(),
                e.getSalary(),
                e.getPhone());
    }

    // READ
    public List<Employee> getEmployees() {
        return template.query("select * from employee67",
                (rs, rowNum) -> {
                    Employee e = new Employee();
                    e.setEmpid(rs.getInt("empid"));
                    e.setFirstname(rs.getString("firstname"));
                    e.setLastname(rs.getString("lastname"));
                    e.setAge(rs.getInt("age"));
                    e.setSalary(rs.getDouble("salary"));
                    e.setPhone(rs.getLong("phone"));
                    return e;
                });
    }

    // DELETE
    public int delete(int id) {
        return template.update("delete from employee67 where empid=?", id);
    }

    // GET BY ID
    public Employee getEmpById(int id) {
        return template.queryForObject(
                "select * from employee67 where empid=?",
                new Object[]{id},
                (rs, rowNum) -> {
                    Employee e = new Employee();
                    e.setEmpid(rs.getInt("empid"));
                    e.setFirstname(rs.getString("firstname"));
                    e.setLastname(rs.getString("lastname"));
                    e.setAge(rs.getInt("age"));
                    e.setSalary(rs.getDouble("salary"));
                    e.setPhone(rs.getLong("phone"));
                    return e;
                });
    }

    // UPDATE
    public int update(Employee e) {
        String sql = "update employee67 set firstname=?,lastname=?,age=?,salary=?,phone=? where empid=?";
        return template.update(sql,
                e.getFirstname(),
                e.getLastname(),
                e.getAge(),
                e.getSalary(),
                e.getPhone(),
                e.getEmpid());

    }

 }