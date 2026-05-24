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

@WebServlet(name = "AtraparServlet", urlPatterns = {"/AtraparServlet"})
public class AtraparServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        String pokeId = request.getParameter("pokeId");
        String nombrePoke = request.getParameter("nombrePoke");
        
        HttpSession session = request.getSession(false);
        Integer usuarioId = (session != null) ? (Integer) session.getAttribute("userId") : null;

        if (usuarioId != null && pokeId != null) {
            try (Connection con = config.Conexion.getConexion()) {
                String sql = "INSERT INTO equipo (usuario_id, poke_id, nombre_poke) VALUES (?, ?, ?)";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, usuarioId);
                ps.setInt(2, Integer.parseInt(pokeId));
                ps.setString(3, nombrePoke);
                
                ps.executeUpdate();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        // Volvemos al listado principal de forma invisible
        response.sendRedirect("PokemonServlet");
    }
}