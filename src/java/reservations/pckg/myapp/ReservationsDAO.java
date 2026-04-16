package reservations.pckg.myapp;

import database.pckg.myapp.Database;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.pckg.myapp.Reservation;

public class ReservationsDAO {

    public String createReservation(int userId, int eventId, int qty) {
        Database db = new Database();
        Connection conn = db.getConnection();

        try {
            conn.setAutoCommit(false);

            PreparedStatement ps1 = conn.prepareStatement(
                    "SELECT entradas_disponibles FROM Eventos WHERE id_evento=? FOR UPDATE;"
            );
            ps1.setInt(1, eventId);
            ResultSet rs = ps1.executeQuery();

            if (!rs.next()) {
                conn.rollback();
                db.Close();
                return null;
            }

            int disponibles = rs.getInt("entradas_disponibles");
            if (qty <= 0 || qty > disponibles) {
                conn.rollback();
                db.Close();
                return null;
            }

            PreparedStatement ps2 = conn.prepareStatement(
                    "UPDATE Eventos SET entradas_disponibles = entradas_disponibles - ? WHERE id_evento=?;"
            );
            ps2.setInt(1, qty);
            ps2.setInt(2, eventId);
            ps2.executeUpdate();

            String code = java.util.UUID.randomUUID().toString();

            PreparedStatement ps3 = conn.prepareStatement(
                    "INSERT INTO Reservas(id_usuario, id_evento, cantidad, codigo_confirmacion) VALUES(?,?,?,?);"
            );
            ps3.setInt(1, userId);
            ps3.setInt(2, eventId);
            ps3.setInt(3, qty);
            ps3.setString(4, code);
            ps3.executeUpdate();

            conn.commit();
            db.Close();
            return code;

        } catch (SQLException ex) {
            try {
                conn.rollback();
            } catch (SQLException ignored) {
            }
            System.getLogger(ReservationsDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            db.Close();
            return null;
        }
    }

    public void deleteReservation(int reservaId) {
        Database db = new Database();
        Connection conn = db.getConnection();

        try {
            conn.setAutoCommit(false);

            PreparedStatement ps = conn.prepareStatement(
                    "SELECT r.id_evento, r.cantidad "
                    + "FROM Reservas r "
                    + "WHERE r.id_reserva=? FOR UPDATE;"
            );
            ps.setInt(1, reservaId);
            ResultSet rs = ps.executeQuery();

            if (!rs.next()) {
                conn.rollback();
                db.Close();
                return;
            }

            int eventId = rs.getInt("id_evento");
            int qty = rs.getInt("cantidad");

            PreparedStatement ps2 = conn.prepareStatement(
                    "UPDATE Eventos SET entradas_disponibles = entradas_disponibles + ? WHERE id_evento=?;"
            );
            ps2.setInt(1, qty);
            ps2.setInt(2, eventId);
            ps2.executeUpdate();

            PreparedStatement ps3 = conn.prepareStatement(
                    "DELETE FROM Reservas WHERE id_reserva=?;"
            );
            ps3.setInt(1, reservaId);
            ps3.executeUpdate();

            conn.commit();
            db.Close();

        } catch (SQLException ex) {
            try {
                conn.rollback();
            } catch (SQLException ignored) {
            }
            System.getLogger(ReservationsDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            db.Close();
        }
    }

    public boolean updateReservationQty(int reservaId, int userId, int newQty) {
        Database db = new Database();
        Connection conn = db.getConnection();

        try {
            conn.setAutoCommit(false);

            PreparedStatement ps = conn.prepareStatement(
                    "SELECT r.id_evento, r.cantidad, e.entradas_disponibles, e.fecha "
                    + "FROM Reservas r INNER JOIN Eventos e ON e.id_evento = r.id_evento "
                    + "WHERE r.id_reserva=? AND r.id_usuario=? FOR UPDATE;"
            );
            ps.setInt(1, reservaId);
            ps.setInt(2, userId);

            ResultSet rs = ps.executeQuery();
            if (!rs.next()) {
                conn.rollback();
                db.Close();
                return false;
            }

            Timestamp fechaEvento = rs.getTimestamp("fecha");
            if (fechaEvento.before(new Timestamp(System.currentTimeMillis()))) {
                conn.rollback();
                db.Close();
                return false;
            }

            int eventId = rs.getInt("id_evento");
            int oldQty = rs.getInt("cantidad");
            int disponibles = rs.getInt("entradas_disponibles");

            int diff = newQty - oldQty;
            if (newQty <= 0 || diff > disponibles) {
                conn.rollback();
                db.Close();
                return false;
            }

            if (diff > 0) {
                PreparedStatement ps2 = conn.prepareStatement(
                        "UPDATE Eventos SET entradas_disponibles = entradas_disponibles - ? WHERE id_evento=?;"
                );
                ps2.setInt(1, diff);
                ps2.setInt(2, eventId);
                ps2.executeUpdate();
            } else if (diff < 0) {
                PreparedStatement ps2 = conn.prepareStatement(
                        "UPDATE Eventos SET entradas_disponibles = entradas_disponibles + ? WHERE id_evento=?;"
                );
                ps2.setInt(1, Math.abs(diff));
                ps2.setInt(2, eventId);
                ps2.executeUpdate();
            }

            PreparedStatement ps3 = conn.prepareStatement(
                    "UPDATE Reservas SET cantidad=? WHERE id_reserva=? AND id_usuario=?;"
            );
            ps3.setInt(1, newQty);
            ps3.setInt(2, reservaId);
            ps3.setInt(3, userId);
            ps3.executeUpdate();

            conn.commit();
            db.Close();
            return true;

        } catch (SQLException ex) {
            try {
                conn.rollback();
            } catch (SQLException ignored) {
            }
            System.getLogger(ReservationsDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            db.Close();
            return false;
        }
    }

    public List<Reservation> getReservationsByUser(int userId) {
        try {
            List<Reservation> list = new ArrayList<>();
            Database db = new Database();
            Connection conn = db.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                    "SELECT r.*, e.nombre AS nombreEvento, e.fecha AS fechaEvento "
                    + "FROM Reservas r INNER JOIN Eventos e ON e.id_evento = r.id_evento "
                    + "WHERE r.id_usuario=? ORDER BY r.fecha_reserva DESC;"
            );
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Reservation r = new Reservation();
                r.setId(rs.getInt("id_reserva"));
                r.setIdUsuario(rs.getInt("id_usuario"));
                r.setIdEvento(rs.getInt("id_evento"));
                r.setCantidad(rs.getInt("cantidad"));
                r.setFechaReserva(rs.getTimestamp("fecha_reserva"));
                r.setCodigoConfirmacion(rs.getString("codigo_confirmacion"));
                r.setNombreEvento(rs.getString("nombreEvento"));
                r.setFechaEvento(rs.getTimestamp("fechaEvento"));
                list.add(r);
            }

            db.Close();
            return list;

        } catch (SQLException ex) {
            System.getLogger(ReservationsDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            return new ArrayList<>();
        }
    }

    public List<Reservation> getAllReservations() {
        try {
            List<Reservation> list = new ArrayList<>();
            Database db = new Database();
            Connection conn = db.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                    "SELECT r.*, e.nombre AS nombreEvento, e.fecha AS fechaEvento, u.correo AS correoUsuario "
                    + "FROM Reservas r "
                    + "INNER JOIN Eventos e ON e.id_evento = r.id_evento "
                    + "INNER JOIN Usuarios u ON u.id_usuario = r.id_usuario "
                    + "ORDER BY r.fecha_reserva DESC;"
            );

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Reservation r = new Reservation();
                r.setId(rs.getInt("id_reserva"));
                r.setIdUsuario(rs.getInt("id_usuario"));
                r.setIdEvento(rs.getInt("id_evento"));
                r.setCantidad(rs.getInt("cantidad"));
                r.setFechaReserva(rs.getTimestamp("fecha_reserva"));
                r.setCodigoConfirmacion(rs.getString("codigo_confirmacion"));
                r.setNombreEvento(rs.getString("nombreEvento"));
                r.setFechaEvento(rs.getTimestamp("fechaEvento"));
                r.setCorreoUsuario(rs.getString("correoUsuario"));
                list.add(r);
            }

            db.Close();
            return list;

        } catch (SQLException ex) {
            System.getLogger(ReservationsDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            return new ArrayList<>();
        }
    }

    public void cancelReservation(int reservaId, int userId) {
        Database db = new Database();
        Connection conn = db.getConnection();

        try {
            conn.setAutoCommit(false);

            PreparedStatement ps = conn.prepareStatement(
                    "SELECT r.id_evento, r.cantidad, e.fecha "
                    + "FROM Reservas r INNER JOIN Eventos e ON e.id_evento = r.id_evento "
                    + "WHERE r.id_reserva=? AND r.id_usuario=? FOR UPDATE;"
            );
            ps.setInt(1, reservaId);
            ps.setInt(2, userId);
            ResultSet rs = ps.executeQuery();

            if (!rs.next()) {
                conn.rollback();
                db.Close();
                return;
            }

            int eventId = rs.getInt("id_evento");
            int qty = rs.getInt("cantidad");

            PreparedStatement ps2 = conn.prepareStatement(
                    "UPDATE Eventos SET entradas_disponibles = entradas_disponibles + ? WHERE id_evento=?;"
            );
            ps2.setInt(1, qty);
            ps2.setInt(2, eventId);
            ps2.executeUpdate();

            PreparedStatement ps3 = conn.prepareStatement(
                    "DELETE FROM Reservas WHERE id_reserva=?;"
            );
            ps3.setInt(1, reservaId);
            ps3.executeUpdate();

            conn.commit();
            db.Close();

        } catch (SQLException ex) {
            try {
                conn.rollback();
            } catch (SQLException ignored) {
            }
            System.getLogger(ReservationsDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            db.Close();
        }
    }
}
