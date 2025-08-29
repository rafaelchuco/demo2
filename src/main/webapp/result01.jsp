<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="org.example.demo2.model.C01Result" %>
<%
  C01Result r = (C01Result) request.getAttribute("result");
%>
<!doctype html>
<html><head><title>Resultado C01</title></head>
<body>
<h2>Resultado – Casuística 01</h2>
<ul>
  <li>Cuota: S/ <%= r.getCuotaFmt() %></li>
  <li>Colegio: <%= r.getColegio() %></li>
  <li>Categoría: <%= r.getCategoria() %></li>
  <li>Porcentaje aplicado: <%= r.getPorcentajeFmt() %> %</li>
  <li>Descuento: S/ <%= r.getDescuentoFmt() %></li>
  <li><strong>Total a pagar: S/ <%= r.getTotalFmt() %></strong></li>
</ul>
<p><a href="casuistica01">Nuevo cálculo</a> | <a href="./">Inicio</a></p>
</body></html>
