package mx.edu.utez.sistemagestiondepapitoscafe.model.beans;

public class ProductoBean {
    private int id;
    private String nombre;
    private float precio;
    private String img;
    private String desc;
    private boolean activo;
    private String categoria;

    public ProductoBean() {
        this.activo = true;
        this.categoria = "Café";
    }

    public ProductoBean(int id, String nombre, String desc, float precio, String categoria, String img, boolean activo) {
        this.id = id;
        setNombre(nombre);
        setDesc(desc);
        setPrecio(precio);
        setCategoria(categoria);
        setImg(img);
        this.activo = activo;
    }


    public float calcularSubtotal(int cantidad) {
        if (cantidad <= 0) {
            throw new IllegalArgumentException("La cantidad debe ser mayor a 0.");
        }
        return Math.round((this.precio * cantidad) * 100f) / 100f;
    }

    public boolean estaDisponible() {
        return this.activo && this.precio > 0;
    }

    public boolean perteneceACategoria(String cat) {
        if (cat == null || this.categoria == null) return false;
        return this.categoria.trim().equalsIgnoreCase(cat.trim());
    }

    public void activar() {
        this.activo = true;
    }

    public void desactivar() {
        this.activo = false;
    }


    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) {
        if (nombre == null || nombre.trim().isEmpty()) {
            throw new IllegalArgumentException("El nombre del producto es obligatorio.");
        }
        this.nombre = nombre.trim();
    }

    public float getPrecio() { return precio; }
    public void setPrecio(float precio) {
        if (precio <= 0) {
            throw new IllegalArgumentException("El precio debe ser mayor a $0.00.");
        }
        this.precio = Math.round(precio * 100f) / 100f;
    }

    public String getImg() { return img; }
    public void setImg(String img) {
        this.img = (img != null && !img.trim().isEmpty()) ? img.trim() : null;
    }

    public String getDesc() { return desc; }
    public void setDesc(String desc) {
        this.desc = (desc != null) ? desc.trim() : "";
    }

    public boolean isActivo() { return activo; }
    public void setActivo(boolean activo) { this.activo = activo; }

    public String getCategoria() { return categoria; }
    public void setCategoria(String categoria) {
        this.categoria = (categoria != null && !categoria.trim().isEmpty()) ? categoria.trim() : "Café";
    }
}