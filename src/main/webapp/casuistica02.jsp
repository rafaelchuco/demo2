<%@ page contentType="text/html; charset=UTF-8" %>
<!doctype html>
<html>
<head>
    <title>Casuística 02 - Bonificaciones Salariales</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .container { max-width: 800px; margin: 0 auto; }
        h2 { color: #333; }
        .form-group { margin-bottom: 15px; }
        label { display: inline-block; width: 200px; font-weight: bold; }
        input, select { padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
        button { background-color: #28a745; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #218838; }
        .table-container { margin: 20px 0; }
        table { border-collapse: collapse; width: 100%; margin: 10px 0; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: center; }
        th { background-color: #f2f2f2; font-weight: bold; }
        .back-link { margin-top: 20px; }
        .back-link a { color: #007bff; text-decoration: none; }
        .back-link a:hover { text-decoration: underline; }
        .info-box { background-color: #e7f3ff; border: 1px solid #b8daff; padding: 10px; border-radius: 4px; margin: 15px 0; }
    </style>
    <script>
        function calcularBonificacion() {
            const estadoCivil = document.querySelector('select[name="estadoCivil"]').value;
            const sueldoBase = parseFloat(document.querySelector('input[name="sueldoBase"]').value) || 0;
            const bonifEstadoInput = document.querySelector('input[name="bonifEstado"]');
            
            let porcentaje = 0;
            switch(estadoCivil) {
                case 'CASADO': porcentaje = 13; break;
                case 'VIUDO': porcentaje = 15; break;
                case 'SOLTERO': porcentaje = 5; break;
                default: porcentaje = 0;
            }
            
            const bonificacion = sueldoBase * (porcentaje / 100);
            bonifEstadoInput.value = bonificacion.toFixed(2);
        }
        
        window.onload = function() {
            document.querySelector('select[name="estadoCivil"]').addEventListener('change', calcularBonificacion);
            document.querySelector('input[name="sueldoBase"]').addEventListener('input', calcularBonificacion);
        }
    </script>
</head>
<body>
    <div class="container">
        <h2>💰 Casuística 02 – Bonificaciones Salariales</h2>
        
        <div class="table-container">
            <h3>Tabla de Bonificaciones por Estado Civil:</h3>
            <table>
                <thead>
                    <tr>
                        <th>ESTADO CIVIL</th>
                        <th>PORCENTAJE</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>Casado</strong></td>
                        <td>13%</td>
                    </tr>
                    <tr>
                        <td><strong>Viudo</strong></td>
                        <td>15%</td>
                    </tr>
                    <tr>
                        <td><strong>Soltero</strong></td>
                        <td>5%</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="info-box">
            <strong>Información adicional:</strong>
            <ul>
                <li>Bonificación por hijos: 1.5% del sueldo base por hijo (máximo 6 hijos)</li>
                <li>La bonificación por estado civil se calcula automáticamente</li>
            </ul>
        </div>

        <form method="post" action="casuistica02">
            <div class="form-group">
                <label>Sueldo Base (S/):</label>
                <input type="number" step="0.01" name="sueldoBase" required placeholder="Ej: 2000.00">
            </div>
            
            <div class="form-group">
                <label>Estado Civil:</label>
                <select name="estadoCivil" required>
                    <option value="">Seleccionar...</option>
                    <option value="SOLTERO">Soltero (5%)</option>
                    <option value="CASADO">Casado (13%)</option>
                    <option value="VIUDO">Viudo (15%)</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Número de Hijos:</label>
                <input type="number" name="hijos" min="0" max="20" required placeholder="Ej: 2" value="0">
            </div>
            
            <div class="form-group">
                <label>Bonificación por Estado Civil (S/):</label>
                <input type="number" step="0.01" name="bonifEstado" value="0" readonly style="background-color: #f8f9fa;">
            </div>
            
            <button type="submit">Calcular Bonificaciones</button>
        </form>
        
        <div class="back-link">
            <a href="./">← Volver al Inicio</a>
        </div>
    </div>
</body>
</html>
