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

@WebServlet(name = "ReviewServlet", urlPatterns = {"/ReviewServlet"})
public class ReviewServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Recogemos los datos ocultos y los del formulario
        String pokeIdStr = request.getParameter("pokeId");
        String nombrePoke = request.getParameter("nombrePoke");
        String comentario = request.getParameter("comentario");
        String estrellasStr = request.getParameter("estrellas");

        // 2. Comprobamos quién es el usuario logueado en la sesión
        HttpSession session = request.getSession(false);
        Integer usuarioId = null;
        if (session != null && session.getAttribute("userId") != null) {
            usuarioId = (Integer) session.getAttribute("userId");
        }

        // 3. Si todo está correcto, guardamos en la base de datos local
        if (usuarioId != null && pokeIdStr != null && estrellasStr != null) {
            try {
                int pokeId = Integer.parseInt(pokeIdStr);
                int estrellas = Integer.parseInt(estrellasStr);

                // Conectamos usando tu clase de configuración
                try (Connection con = config.Conexion.getConexion()) {
                    String sql = "INSERT INTO reseñas (poke_id, nombre_poke, comentario, estrellas, usuario_id) VALUES (?, ?, ?, ?, ?)";
                    PreparedStatement ps = con.prepareStatement(sql);
                    
                    ps.setInt(1, pokeId);
                    ps.setString(2, nombrePoke);
                    ps.setString(3, comentario);
                    ps.setInt(4, estrellas);
                    ps.setInt(5, usuarioId);
                    
                    // Ejecutamos el guardado
                    ps.executeUpdate();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // 4. Te devolvemos automáticamente a la ficha del Pokémon que estabas viendo
        response.sendRedirect("PokemonServlet?id=" + pokeIdStr);
    }
}