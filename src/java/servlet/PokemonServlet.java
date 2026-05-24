package servlet;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "PokemonServlet", urlPatterns = {"/PokemonServlet"})
public class PokemonServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    String id = request.getParameter("id");
    String offset = request.getParameter("offset");
    if (offset == null) offset = "0"; // Por defecto empezamos en el 0

    // Si no hay ID, pedimos una lista de 20 empezando desde el offset
    String url = (id == null) 
        ? "https://pokeapi.co/api/v2/pokemon?limit=20&offset=" + offset 
        : "https://pokeapi.co/api/v2/pokemon/" + id;

    HttpClient client = HttpClient.newHttpClient();
    HttpRequest req = HttpRequest.newBuilder().uri(URI.create(url)).GET().build();
    
    try {
        HttpResponse<String> resp = client.send(req, HttpResponse.BodyHandlers.ofString());
        request.setAttribute("jsonResponse", resp.body());
        request.setAttribute("currentOffset", Integer.parseInt(offset)); // Guardamos el offset actual

        if (id == null) {
            request.getRequestDispatcher("home.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("detalle.jsp").forward(request, response);
        }
    } catch (Exception e) { e.printStackTrace(); }
}
}