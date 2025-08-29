<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="org.example.demo2.model.C03Result" %>
<%
  C03Result r = (C03Result) request.getAttribute("result");
%>
<!doctype html>
<html><head><title>Resultado C03</title></head>
<body>
<h2>Resultado – Casuística 03</h2>
<ul>
  <li>Prenda: <%= r.getPrenda() %></li>
  <li>Unidades: <%= r.getUnidades() %> @ S/ <%= r.getTarifaFmt() %></li>
  <li>Ingreso bruto: S/ <%= r.getIngresoBrutoFmt() %></li>
  <li>Bonificación: S/ <%= r.getBonificacionFmt() %> (<%= r.getDetalleBono() %>)</li>
  <li>Impuesto 9%: S/ <%= r.getImpuestoFmt() %></li>
  <li>Seguro 2% (tope S/20): S/ <%= r.getSeguroFmt() %></li>
  <li>Solidaridad 1%: S/ <%= r.getSolidaridadFmt() %></li>
  <li><strong>Neto a cobrar: S/ <%= r.getNetoFmt() %></strong></li>
</ul>
<p><a href="casuistica03">Nuevo cálculo</a> | <a href="./">Inicio</a></p>
</body></html>
