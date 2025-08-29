package org.example.demo2.model;

import java.util.Locale;

public class C01Result {
  private double cuota, descuento, total;
  private String colegio, categoria;
  private double porcentaje;

  public static String fmt(double v){ return String.format(Locale.US,"%.2f", v); }

  public double getCuota(){ return cuota; }
  public void setCuota(double v){ cuota=v; }
  public double getDescuento(){ return descuento; }
  public void setDescuento(double v){ descuento=v; }
  public double getTotal(){ return total; }
  public void setTotal(double v){ total=v; }
  public String getColegio(){ return colegio; }
  public void setColegio(String s){ colegio=s; }
  public String getCategoria(){ return categoria; }
  public void setCategoria(String s){ categoria=s; }
  public double getPorcentaje(){ return porcentaje; }
  public void setPorcentaje(double p){ porcentaje=p; }

  public String getCuotaFmt(){ return fmt(cuota); }
  public String getDescuentoFmt(){ return fmt(descuento); }
  public String getTotalFmt(){ return fmt(total); }
  public String getPorcentajeFmt(){ return fmt(porcentaje); }
}
