/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package users.pckg.myapp;

import database.pckg.myapp.Database;
import java.sql.*;
import model.pckg.myapp.User;

/**
 *
 * @author justi
 */
public class UsersDAO {

    public boolean emailExists(String email) {
        try {
            Database db = new Database();
            Connection conn = db.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                    "SELECT 1 FROM Usuarios WHERE correo = ? LIMIT 1;"
            );
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            boolean exists = rs.next();
            db.Close();
            return exists;
        } catch (SQLException ex) {
            System.getLogger(UsersDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            return true;
        }
    }

    public void insertUser(User u) {
        try {
            Database db = new Database();
            Connection conn = db.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                    "INSERT INTO Usuarios(nombre, correo, contrasena, rol) VALUES(?,?,?,?);"
            );
            ps.setString(1, u.getNombre());
            ps.setString(2, u.getCorreo());
            ps.setString(3, u.getContrasena());
            ps.setString(4, u.getRol());
            ps.executeUpdate();
            db.Close();
        } catch (SQLException ex) {
            System.getLogger(UsersDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public User login(String correo, String contrasena) {
        try {
            Database db = new Database();
            Connection conn = db.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                    "SELECT * FROM Usuarios WHERE correo=? AND contrasena=? LIMIT 1;"
            );
            ps.setString(1, correo);
            ps.setString(2, contrasena);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                User u = new User();
                u.setId(rs.getInt("id_usuario"));
                u.setNombre(rs.getString("nombre"));
                u.setCorreo(rs.getString("correo"));
                u.setRol(rs.getString("rol"));
                db.Close();
                return u;
            }
            db.Close();
            return null;
        } catch (SQLException ex) {
            System.getLogger(UsersDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            return null;
        }
    }

}