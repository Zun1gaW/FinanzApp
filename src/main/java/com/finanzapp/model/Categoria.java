package com.finanzapp.model;

import jakarta.persistence.*;

@Entity
@Table(name = "categorias")
public class Categoria {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 80)
    private String nombre;

    @Column(nullable = false, unique = true, length = 80)
    private String slug;

    @Column(length = 255)
    private String descripcion;

    @Column(length = 10)
    private String icono;

    @Column(length = 7)
    private String color;

    public Categoria() {}

    public Long getId()           { return id; }
    public String getNombre()     { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public String getSlug()       { return slug; }
    public void setSlug(String slug) { this.slug = slug; }
    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }
    public String getIcono()      { return icono; }
    public void setIcono(String icono) { this.icono = icono; }
    public String getColor()      { return color; }
    public void setColor(String color) { this.color = color; }
}