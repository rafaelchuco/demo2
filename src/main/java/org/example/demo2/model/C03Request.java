package org.example.demo2.model;

public class C03Request {
  private String prenda;
  private double tarifaUnidad;
  private int unidades;
  private String categoria;
  private double bonoA, bonoB, bonoC, bonoD;
  public String getPrenda(){ return prenda; }
  public void setPrenda(String s){ prenda=s; }
  public double getTarifaUnidad(){ return tarifaUnidad; }
  public void setTarifaUnidad(double v){ tarifaUnidad=v; }
  public int getUnidades(){ return unidades; }
  public void setUnidades(int v){ unidades=v; }
  public String getCategoria(){ return categoria; }
  public void setCategoria(String s){ categoria=s; }
  public double getBonoA(){ return bonoA; }
  public void setBonoA(double v){ bonoA=v; }
  public double getBonoB(){ return bonoB; }
  public void setBonoB(double v){ bonoB=v; }
  public double getBonoC(){ return bonoC; }
  public void setBonoC(double v){ bonoC=v; }
  public double getBonoD(){ return bonoD; }
  public void setBonoD(double v){ bonoD=v; }
}
