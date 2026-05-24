package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "EliminarServlet", urlPatterns = {"/EliminarServlet"})
public class EliminarServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Recogemos el ID de la fila que queremos borrar
        String registroIdStr = request.getParameter("registroId");
        
        // 2. Validamos la sesión del usuario por seguridad
        HttpSession session = request.getSession(false);
        Integer usuarioId = (session != null) ? (Integer) session.getAttribute("userId") : null;

        if (usuarioId != null && registroIdStr != null) {
            try (Connection con = config.Conexion.getConexion()) {
                // Sentencia SQL Delete (Filtramos por ID de registro y por ID de usuario para evitar hackeos)
                String sql = "DELETE FROM equipo WHERE id = ? AND usuario_id = ?";
                PreparedStatement ps = con.prepareStatement(sql);
                
                ps.setInt(1, Integer.parseInt(registroIdStr));
                ps.setInt(2, usuarioId);
                
                // Ejecutamos la eliminación en XAMPP
                ps.executeUpdate();
                
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        // 3. Redirigimos de vuelta al EquipoServlet para refrescar la pantalla al instante
        response.sendRedirect("EquipoServlet");
    }
}