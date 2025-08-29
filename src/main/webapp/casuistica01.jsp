<%@ page contentType="text/html; charset=UTF-8" %>
<!doctype html>
<html>
<head>
    <title>Casuística 01 - Descuentos Educativos</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .container { max-width: 800px; margin: 0 auto; }
        h2 { color: #333; }
        .form-group { margin-bottom: 15px; }
        label { display: inline-block; width: 120px; font-weight: bold; }
        input, select { padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
        button { background-color: #007bff; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #0056b3; }
        .table-container { margin: 20px 0; }
        table { border-collapse: collapse; width: 100%; margin: 10px 0; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: center; }
        th { background-color: #f2f2f2; font-weight: bold; }
        .back-link { margin-top: 20px; }
        .back-link a { color: #007bff; text-decoration: none; }
        .back-link a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Casuística 01 – Descuentos Educativos</h2>
        
        <div class="table-container">
            <h3>Tabla de Descuentos:</h3>
            <table>
                <thead>
                    <tr>
                        <th>COLEGIO</th>
                        <th>CATEGORÍA A</th>
                        <th>CATEGORÍA B</th>
                        <th>CATEGORÍA C</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>Nacional</strong></td>
                        <td>50%</td>
                        <td>40%</td>
                        <td>30%</td>
                    </tr>
                    <tr>
                        <td><strong>Particular</strong></td>
                        <td>25%</td>
                        <td>20%</td>
                        <td>15%</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <form method="post" action="casuistica01">
            <div class="form-group">
                <label>Cuota (S/):</label>
                <input type="number" step="0.01" name="cuota" required placeholder="Ej: 500.00">
            </div>
            
            <div class="form-group">
                <label>Colegio:</label>
                <select name="colegio" required>
                    <option value="">Seleccionar...</option>
                    <option value="Nacional">Nacional</option>
                    <option value="Particular">Particular</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Categoría:</label>
                <select name="categoria" required>
                    <option value="">Seleccionar...</option>
                    <option value="A">A</option>
                    <option value="B">B</option>
                    <option value="C">C</option>
                </select>
            </div>
            
            <button type="submit">Calcular Descuento</button>
        </form>
        
        <div class="back-link">
            <a href="./">← Volver al Inicio</a>
        </div>
    </div>
</body>
</html>
