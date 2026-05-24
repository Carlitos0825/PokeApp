<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Mi Equipo Pokémon</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="pokedex.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <div class="pokedex-screen">
            <h1 class="text-warning mb-4 border-bottom border-warning pb-2">🎒 Mi Equipo Atrapado</h1>
            <div class="row">
                <% 
                ResultSet rs = (ResultSet) request.getAttribute("listaEquipo");
                if (rs != null) {
                    while (rs.next()) {
                        int registroId = rs.getInt("id"); // ID de la fila en la tabla equipo
                        String id = rs.getString("poke_id"); // ID del Pokémon (ej: 1 para Bulbasaur)
                        String nombre = rs.getString("nombre_poke");
                %>
                <div class="col-md-3 mb-4">
                    <div class="poke-card p-3 text-center border-warning">
                        <img src="https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/<%=id%>.png" width="100">
                        <h5 class="text-capitalize text-white mb-3">#<%=id%> <%=nombre%></h5>
                        
                        <form action="EliminarServlet" method="POST">
                            <input type="hidden" name="registroId" value="<%=registroId%>">
                            <button type="submit" class="btn btn-outline-danger btn-sm w-100" 
                                    onclick="return confirm('¿Seguro que quieres liberar a <%=nombre.toUpperCase()%>?')">
                                ❌ Liberar Pokémon
                            </button>
                        </form>
                    </div>
                </div>
                <% 
                    }
                } 
                %>
            </div>
            <div class="mt-4 border-top border-danger pt-3">
                <a href="PokemonServlet" class="btn btn-pokedex text-white">Volver a la Pokedex</a>
            </div>
        </div>
    </div>
</body>
</html>