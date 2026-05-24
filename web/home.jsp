<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Pokedex - Listado</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="pokedex.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4 mb-5">
        <div class="pokedex-screen">
            <div class="d-flex justify-content-between align-items-center mb-4 border-bottom pb-3 border-danger">
                <h1 class="m-0">Pokédex Nacional</h1>
                <div class="d-flex gap-2">
                    <span class="pokedex-data px-3 py-1">Entrenador: ${username}</span>
                    <a href="login.jsp" class="btn btn-outline-danger btn-sm">Cerrar Sesión</a>
                </div>
            </div>
            
            <div class="mb-4">
                <input type="text" id="buscador" class="form-control bg-dark text-white border-success" 
                       placeholder="🔍 Escribe para buscar un Pokémon..." onkeyup="filtrarPokemon()">
            </div>
            
            <div id="lista" class="row"></div>
        </div>
    </div>

    <script>
        const rawData = '${jsonResponse}';
        
        // Autopiloto de redirección
        if (!rawData || rawData === "" || rawData === "null") {
            window.location.href = "PokemonServlet";
        } else {
            try {
                const data = JSON.parse(rawData);
                const lista = document.getElementById('lista');
                let htmlContenido = "";

                // Generar tarjetas con imágenes
                data.results.forEach((poke) => {
                    const urlParts = poke.url.split('/');
                    const id = urlParts[urlParts.length - 2]; 
                    const spriteUrl = "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/" + id + ".png";

                    htmlContenido += `
                        <div class="col-md-3 mb-4 poke-item">
                            <div class="poke-card p-3 shadow-sm text-center">
                                <img src="` + spriteUrl + `" width="80" class="mb-2">
                                <h5 class="card-title text-capitalize mb-2 pokedex-id nombre-poke" style="color: #e74c3c; font-size: 1rem;">#` + id + ` ` + poke.name + `</h5>
                                
                                <div class="d-flex gap-1 mt-2">
                                    <a href="PokemonServlet?id=` + id + `" class="btn btn-primary btn-sm w-50" style="font-size: 0.7rem;">Datos</a>
                                    
                                    <form action="AtraparServlet" method="POST" class="w-50">
                                        <input type="hidden" name="pokeId" value="` + id + `">
                                        <input type="hidden" name="nombrePoke" value="` + poke.name + `">
                                        <button type="submit" class="btn btn-success btn-sm w-100" style="font-size: 0.7rem;">Atrapar</button>
                                    </form>
                                </div>
                            </div>
                        </div>`;
                });

                // Añadimos las tarjetas al HTML
                lista.innerHTML = htmlContenido;

                // Controles de Paginación y Equipo
                let offsetActual = ${currentOffset != null ? currentOffset : 0};
                let prev = offsetActual - 20;
                let next = offsetActual + 20;
                let btnPrevClass = (offsetActual <= 0) ? "disabled" : "";

                lista.innerHTML += `
                    <div class="col-12 d-flex justify-content-between mt-4 border-top border-danger pt-3">
                        <a href="PokemonServlet?offset=` + prev + `" class="btn btn-outline-light ` + btnPrevClass + `">⬅️ Anterior</a>
                        <a href="EquipoServlet" class="btn btn-warning fw-bold text-dark">🎒 Ver Mi Equipo</a>
                        <a href="PokemonServlet?offset=` + next + `" class="btn btn-outline-light">Siguiente ➡️</a>
                    </div>`;

            } catch (error) {
                console.error("Error parseando JSON: ", error);
            }
        }

        // LÓGICA DEL BUSCADOR EN TIEMPO REAL
        function filtrarPokemon() {
            let input = document.getElementById('buscador').value.toLowerCase();
            let items = document.getElementsByClassName('poke-item');
            
            for (let i = 0; i < items.length; i++) {
                let nombre = items[i].getElementsByClassName('nombre-poke')[0].innerText.toLowerCase();
                if (nombre.includes(input)) {
                    items[i].style.display = ""; 
                } else {
                    items[i].style.display = "none"; 
                }
            }
        }
    </script>
</body>
</html>