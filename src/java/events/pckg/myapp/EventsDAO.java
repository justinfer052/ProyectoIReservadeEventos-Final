/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package events.pckg.myapp;

import database.pckg.myapp.Database;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.pckg.myapp.Event;
import java.math.BigDecimal;

public class EventsDAO {

    public List<Event> getAllEvents() {
        try {
            List<Event> list = new ArrayList<>();
            Database db = new Database();
            Connection conn = db.getConnection();

            PreparedStatement ps = conn.prepareStatement("SELECT * FROM Eventos ORDER BY fecha ASC;");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Event e = map(rs);
                list.add(e);
            }

            db.Close();
            return list;

        } catch (SQLException ex) {
            System.getLogger(EventsDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            return null;
        }
    }

    public Event getEventById(int id) {
        try {
            Database db = new Database();
            Connection conn = db.getConnection();

            PreparedStatement ps = conn.prepareStatement("SELECT * FROM Eventos WHERE id_evento=?;");
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Event e = map(rs);
                db.Close();
                return e;
            }

            db.Close();
            return null;

        } catch (SQLException ex) {
            System.getLogger(EventsDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            return null;
        }
    }

    public void insertEvent(Event e) {
        try {
            Database db = new Database();
            Connection conn = db.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                    "INSERT INTO Eventos(nombre, descripcion, fecha, foto, ubicacion, entradas_totales, entradas_disponibles, precio) "
                    + "VALUES(?,?,?,?,?,?,?,?);"
            );
            ps.setString(1, e.getNombre());
            ps.setString(2, e.getDescripcion());
            ps.setTimestamp(3, e.getFecha());
            ps.setString(4, e.getFoto());
            ps.setString(5, e.getUbicacion());
            ps.setInt(6, e.getEntradasTotales());
            ps.setInt(7, e.getEntradasTotales()); 
            ps.setBigDecimal(8, e.getPrecio());

            ps.executeUpdate();
            db.Close();

        } catch (SQLException ex) {
            System.getLogger(EventsDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public void updateEvent(Event e) {
        try {
            Database db = new Database();
            Connection conn = db.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                    "UPDATE Eventos SET nombre=?, descripcion=?, fecha=?, foto=?, ubicacion=?, entradas_totales=?, entradas_disponibles=?, precio=? "
                    + "WHERE id_evento=?;"
            );
            ps.setString(1, e.getNombre());
            ps.setString(2, e.getDescripcion());
            ps.setTimestamp(3, e.getFecha());
            ps.setString(4, e.getFoto());
            ps.setString(5, e.getUbicacion());
            ps.setInt(6, e.getEntradasTotales());
            ps.setInt(7, e.getEntradasDisponibles());
            ps.setBigDecimal(8, e.getPrecio());
            ps.setInt(9, e.getId());

            ps.executeUpdate();
            db.Close();

        } catch (SQLException ex) {
            System.getLogger(EventsDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public void deleteEvent(int id) {
        try {
            Database db = new Database();
            Connection conn = db.getConnection();

            PreparedStatement ps = conn.prepareStatement("DELETE FROM Eventos WHERE id_evento=?;");
            ps.setInt(1, id);
            ps.executeUpdate();

            db.Close();

        } catch (SQLException ex) {
            System.getLogger(EventsDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    private Event map(ResultSet rs) throws SQLException {
        Event e = new Event();
        e.setId(rs.getInt("id_evento"));
        e.setNombre(rs.getString("nombre"));
        e.setDescripcion(rs.getString("descripcion"));
        e.setFecha(rs.getTimestamp("fecha"));
        e.setFoto(rs.getString("foto"));
        e.setUbicacion(rs.getString("ubicacion"));
        e.setEntradasTotales(rs.getInt("entradas_totales"));
        e.setEntradasDisponibles(rs.getInt("entradas_disponibles"));
        e.setPrecio(rs.getBigDecimal("precio") == null ? new BigDecimal("0.00") : rs.getBigDecimal("precio"));
        return e;
    }
}
