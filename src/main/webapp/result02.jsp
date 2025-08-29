<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="org.example.demo2.model.C02Result" %>
<%
  C02Result r = (C02Result) request.getAttribute("result");
%>
<!doctype html>
<html><head><title>Resultado C02</title></head>
<body>
<h2>Resultado – Casuística 02</h2>
<ul>
  <li>Sueldo base: S/ <%= r.getSueldoBaseFmt() %></li>
  <li>Estado civil: <%= r.getEstadoCivil() %></li>
  <li>Hijos: <%= r.getHijos() %> (1.5% c/u, máx 6)</li>
  <li>Bonificación estado: S/ <%= r.getBonifEstadoFmt() %></li>
  <li>Bonificación hijos: S/ <%= r.getBonifHijosFmt() %></li>
  <li><strong>Neto a cobrar: S/ <%= r.getNetoFmt() %></strong></li>
</ul>
<p><a href="casuistica02">Nuevo cálculo</a> | <a href="./">Inicio</a></p>
</body></html>
