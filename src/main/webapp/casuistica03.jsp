<%@ page contentType="text/html; charset=UTF-8" %>
<!doctype html>
<html>
<head>
    <title>Casuística 03 - Nómina Textil</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .container { max-width: 900px; margin: 0 auto; }
        h2 { color: #333; }
        .form-group { margin-bottom: 15px; }
        label { display: inline-block; width: 180px; font-weight: bold; }
        input, select { padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
        button { background-color: #dc3545; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #c82333; }
        .table-container { margin: 20px 0; }
        table { border-collapse: collapse; width: 100%; margin: 10px 0; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: center; }
        th { background-color: #f2f2f2; font-weight: bold; }
        .back-link { margin-top: 20px; }
        .back-link a { color: #007bff; text-decoration: none; }
        .back-link a:hover { text-decoration: underline; }
        .info-box { background-color: #fff3cd; border: 1px solid #ffeaa7; padding: 10px; border-radius: 4px; margin: 15px 0; }
        .tables-row { display: flex; gap: 20px; flex-wrap: wrap; }
        .table-half { flex: 1; min-width: 300px; }
        fieldset { border: 1px solid #ddd; border-radius: 4px; padding: 15px; margin: 15px 0; }
        legend { font-weight: bold; color: #333; }
    </style>
    <script>
        function actualizarTarifa() {
            const prenda = document.querySelector('select[name="prenda"]').value;
            const tarifaInput = document.querySelector('input[name="tarifaUnidad"]');
            
            const tarifas = {
                'POLO': 0.50,
                'CAMISA': 1.00,
                'PANTALON': 1.50
            };
            
            if (tarifas[prenda]) {
                tarifaInput.value = tarifas[prenda].toFixed(2);
            }
        }
        
        function actualizarBonificacion() {
            const categoria = document.querySelector('select[name="categoria"]').value;
            const inputs = {
                'A': document.querySelector('input[name="bonoA"]'),
                'B': document.querySelector('input[name="bonoB"]'),
                'C': document.querySelector('input[name="bonoC"]'),
                'D': document.querySelector('input[name="bonoD"]')
            };
            
            // Resetear todos
            Object.values(inputs).forEach(input => input.value = '0');
            
            // Establecer bonificación según categoría
            const bonificaciones = {
                'A': 250.00,
                'B': 150.00,
                'C': 100.00,
                'D': 50.00
            };
            
            if (bonificaciones[categoria]) {
                inputs[categoria].value = bonificaciones[categoria].toFixed(2);
            }
        }
        
        window.onload = function() {
            document.querySelector('select[name="prenda"]').addEventListener('change', actualizarTarifa);
            document.querySelector('select[name="categoria"]').addEventListener('change', actualizarBonificacion);
            // Inicializar valores por defecto
            actualizarTarifa();
            actualizarBonificacion();
        }
    </script>
</head>
<body>
    <div class="container">
        <h2>👕 Casuística 03 – Nómina Textil (Sueldo a Destajo)</h2>
        
        <div class="tables-row">
            <div class="table-half">
                <h3>Tabla de Tarifas por Prenda:</h3>
                <table>
                    <thead>
                        <tr>
                            <th>TIPO DE PRENDA</th>
                            <th>TARIFA (S/.)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><strong>POLO</strong></td>
                            <td>0.50</td>
                        </tr>
                        <tr>
                            <td><strong>CAMISA</strong></td>
                            <td>1.00</td>
                        </tr>
                        <tr>
                            <td><strong>PANTALON</strong></td>
                            <td>1.50</td>
                        </tr>
                    </tbody>
                </table>
            </div>
            
            <div class="table-half">
                <h3>Tabla de Bonificaciones por Categoría:</h3>
                <table>
                    <thead>
                        <tr>
                            <th>CATEGORÍA</th>
                            <th>BONIFICACIÓN (S/.)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><strong>A</strong></td>
                            <td>250.00</td>
                        </tr>
                        <tr>
                            <td><strong>B</strong></td>
                            <td>150.00</td>
                        </tr>
                        <tr>
                            <td><strong>C</strong></td>
                            <td>100.00</td>
                        </tr>
                        <tr>
                            <td><strong>D</strong></td>
                            <td>50.00</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="info-box">
            <strong>Información importante:</strong>
            <ul>
                <li>La bonificación solo aplica si se producen más de 700 unidades</li>
                <li>Descuentos aplicados: Impuesto (9%), Seguro (2%, máx. S/20), Solidaridad (1%)</li>
            </ul>
        </div>

        <form method="post" action="casuistica03">
            <div class="form-group">
                <label>Tipo de Prenda:</label>
                <select name="prenda" required>
                    <option value="">Seleccionar...</option>
                    <option value="POLO">POLO (S/ 0.50)</option>
                    <option value="CAMISA">CAMISA (S/ 1.00)</option>
                    <option value="PANTALON">PANTALON (S/ 1.50)</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Tarifa por Unidad (S/):</label>
                <input type="number" step="0.01" name="tarifaUnidad" required readonly style="background-color: #f8f9fa;">
            </div>
            
            <div class="form-group">
                <label>Unidades Producidas:</label>
                <input type="number" name="unidades" min="0" required placeholder="Ej: 800">
            </div>
            
            <div class="form-group">
                <label>Categoría del Trabajador:</label>
                <select name="categoria" required>
                    <option value="">Seleccionar...</option>
                    <option value="A">A (S/ 250.00)</option>
                    <option value="B">B (S/ 150.00)</option>
                    <option value="C">C (S/ 100.00)</option>
                    <option value="D">D (S/ 50.00)</option>
                </select>
            </div>
            
            <fieldset>
                <legend>Bonificaciones por Categoría (Solo si &gt; 700 unidades)</legend>
                <div class="form-group">
                    <label>Categoría A (S/):</label>
                    <input type="number" step="0.01" name="bonoA" value="250" readonly style="background-color: #f8f9fa;">
                </div>
                <div class="form-group">
                    <label>Categoría B (S/):</label>
                    <input type="number" step="0.01" name="bonoB" value="150" readonly style="background-color: #f8f9fa;">
                </div>
                <div class="form-group">
                    <label>Categoría C (S/):</label>
                    <input type="number" step="0.01" name="bonoC" value="100" readonly style="background-color: #f8f9fa;">
                </div>
                <div class="form-group">
                    <label>Categoría D (S/):</label>
                    <input type="number" step="0.01" name="bonoD" value="50" readonly style="background-color: #f8f9fa;">
                </div>
            </fieldset>
            
            <button type="submit">Calcular Nómina</button>
        </form>
        
        <div class="back-link">
            <a href="./">← Volver al Inicio</a>
        </div>
    </div>
</body>
</html>
