package com.emp.dao;

import org.springframework.jdbc.core.JdbcTemplate;

import com.emp.dao.model.Users;

public class UserDao {

    JdbcTemplate template;

    public void setTemplate(JdbcTemplate template) {
        this.template = template;
    }

    // REGISTER
    public int save(Users u) {
        String sql = "insert into users(username,password) values(?,?)";
        return template.update(sql, u.getUsername(), u.getPassword());
    }

    // LOGIN
    public Users login(String username, String password) {
        String sql = "select * from users where username=? and password=?";
        try {
            return template.queryForObject(sql, new Object[]{username, password},
                (rs, rowNum) -> {
                    Users u = new Users();
                    u.setId(rs.getInt("id"));
                    u.setUsername(rs.getString("username"));
                    u.setPassword(rs.getString("password"));
                    return u;
                });
        } catch (Exception e) {
            return null;
        }
    }
}
