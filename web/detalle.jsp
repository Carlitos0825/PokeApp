<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Pokedex - Datos de Pokémon</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="pokedex.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5 mb-5">
        <div class="pokedex-screen">
            <div class="mb-4">
                <a href="home.jsp" class="btn btn-outline-light btn-sm">&lt; Volver al Listado</a>
            </div>

            <div id="detalle" class="row align-items-center mb-4">
                </div>

            <hr class="border-danger">

            <div class="review-panel mt-4">
                <h4 class="text-success mb-3">Mi Valoración Local</h4>
                
                <form action="ReviewServlet" method="POST">
                    <input type="hidden" name="pokeId" id="pokeIdInput">
                    <input type="hidden" name="nombrePoke" id="pokeNameInput">
                    <input type="hidden" name="usuarioId" value="${sessionScope.userId}">

                    <div class="row g-3">
                        <div class="col-md-9">
                            <textarea name="comentario" class="form-control" placeholder="Añade tu comentario sobre este Pokémon..." required></textarea>
                        </div>
                        <div class="col-md-3">
                            <select name="estrellas" class="form-select" required>
                                <option value="" disabled selected>Puntuación</option>
                                <option value="5">⭐⭐⭐⭐⭐ (Imprescindible)</option>
                                <option value="4">⭐⭐⭐⭐ (Muy Bueno)</option>
                                <option value="3">⭐⭐⭐ (Normal)</option>
                                <option value="2">⭐⭐ (Pobre)</option>
                                <option value="1">⭐ (Malo)</option>
                            </select>
                        </div>
                        <div class="col-12 text-end mt-3">
                            <button type="submit" class="btn btn-success">Guardar Valoración Local</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        const rawData = '${jsonResponse}';
        
        if (rawData && rawData !== "") {
            try {
                const poke = JSON.parse(rawData);
                
                // Llenamos los campos ocultos del formulario local
                document.getElementById('pokeIdInput').value = poke.id;
                document.getElementById('pokeNameInput').value = poke.name;

                // Pintamos la ficha de datos de la API
                document.getElementById('detalle').innerHTML = `
                    <div class="col-md-4 text-center">
                        <img src="` + poke.sprites.front_default + `" width="200" class="img-fluid border border-danger bg-white rounded">
                    </div>
                    <div class="col-md-8">
                        <h1 class="text-capitalize pokedex-id mb-3 text-danger">#` + poke.id + ` ` + poke.name + `</h1>
                        <div class="pokedex-data p-3">
                            <p><strong>Altura:</strong> ` + (poke.height / 10) + ` m</p>
                            <p><strong>Peso:</strong> ` + (poke.weight / 10) + ` kg</p>
                            <p class="text-capitalize"><strong>Habilidad:</strong> ` + poke.abilities[0].ability.name + `</p>
                        </div>
                    </div>
                `;
            } catch (error) {
                console.error("Error parseando JSON detalle: ", error);
            }
        }
    </script>
</body>
</html>