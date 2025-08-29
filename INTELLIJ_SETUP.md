# Guía de Configuración para IntelliJ IDEA

## 📋 Configuración Paso a Paso

### 1. Importar el Proyecto

1. **Abrir IntelliJ IDEA**
2. **File** → **Open** (o usar **Open or Import** en la pantalla de bienvenida)
3. Navegar hasta la carpeta `demo2` y seleccionar el archivo `pom.xml`
4. Hacer clic en **Open as Project**
5. Esperar a que Maven descargue todas las dependencias

### 2. Configurar Java SDK

1. **File** → **Project Structure** (Ctrl+Alt+Shift+S)
2. En **Project Settings** → **Project**:
   - **Project SDK**: Seleccionar Java 21 (o agregar si no está disponible)
   - **Project language level**: 21 - Pattern matching for instanceof, records

### 3. Configurar Maven

1. En **Project Structure** → **Modules**:
   - Verificar que `demo2` aparezca como módulo
   - En la pestaña **Sources**, verificar que:
     - `src/main/java` esté marcado como **Sources**
     - `src/main/resources` esté marcado como **Resources**
     - `src/test/java` esté marcado como **Test Sources**

### 4. Configurar Tomcat

#### Descargar e Instalar Tomcat
```bash
# Descargar Tomcat 10.1.x desde https://tomcat.apache.org/download-10.cgi
# Extraer en una ubicación como /opt/tomcat o C:\tomcat

# En Linux/Mac:
sudo tar -xzf apache-tomcat-10.1.15.tar.gz -C /opt/
sudo mv /opt/apache-tomcat-10.1.15 /opt/tomcat

# En Windows:
# Extraer en C:\apache-tomcat-10.1.15
```

#### Configurar en IntelliJ
1. **Run** → **Edit Configurations**
2. Hacer clic en **+** → **Tomcat Server** → **Local**
3. **Configuración básica:**
   - **Name**: `Demo2 Tomcat`
   - **Application server**: Seleccionar la ruta donde instalaste Tomcat
   - **JRE**: Java 21

4. **Pestaña Deployment:**
   - Hacer clic en **+** → **Artifact**
   - Seleccionar `demo2:war exploded`
   - **Application context**: `/demo2`

5. **Configuración avanzada (opcional):**
   - **VM options**: `-Xmx512m -Dfile.encoding=UTF-8`
   - **Port**: 8080 (por defecto)

### 5. Configurar Artifacts

1. **File** → **Project Structure** → **Artifacts**
2. Verificar que existan dos artifacts:
   - `demo2:war` - Para generar archivo WAR
   - `demo2:war exploded` - Para desarrollo rápido

Si no existen, crear:
1. Hacer clic en **+** → **Web Application: Archive** → **From modules with dependencies**
2. Seleccionar el módulo `demo2`

### 6. Configuración de Encoding

1. **File** → **Settings** (Ctrl+Alt+S)
2. **Editor** → **File Encodings**:
   - **Global Encoding**: UTF-8
   - **Project Encoding**: UTF-8
   - **Default encoding for properties files**: UTF-8

## 🚀 Ejecutar la Aplicación

### Método 1: Usando la Configuración de Tomcat
1. Seleccionar la configuración `Demo2 Tomcat` en la barra superior
2. Hacer clic en **Run** (▶️) o presionar **Shift+F10**
3. IntelliJ compilará automáticamente y desplegará en Tomcat
4. Se abrirá el navegador en `http://localhost:8080/demo2`

### Método 2: Debug Mode
1. Hacer clic en **Debug** (🐛) o presionar **Shift+F9**
2. Esto permite usar breakpoints para depuración

### Método 3: Maven Goal
1. **View** → **Tool Windows** → **Maven**
2. Expandir **demo2** → **Lifecycle**
3. Doble clic en **clean** y luego en **package**
4. El archivo WAR se generará en `target/demo2-1.0-SNAPSHOT.war`

## 🔧 Configuraciones Útiles

### Hot Swap (Recarga Rápida)
1. En la configuración de Tomcat:
   - **On 'Update' action**: Update classes and resources
   - **On frame deactivation**: Update classes and resources
2. Esto permite ver cambios sin reiniciar el servidor

### Live Templates (Snippets)
Crear snippets para código JSP y Servlet:
1. **File** → **Settings** → **Editor** → **Live Templates**
2. Crear grupo "Java Web"
3. Agregar templates útiles

### Plugins Recomendados
- **Smart Tomcat**: Para manejo avanzado de Tomcat
- **Maven Helper**: Para mejor manejo de dependencias
- **String Manipulation**: Para manipulación de strings
- **Generate Setter/Getter**: Para generar código automáticamente

## 📁 Estructura de Archivos en IntelliJ

```
demo2/
├── .idea/                      # Configuración de IntelliJ
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── org.example.demo2/
│   │   ├── resources/
│   │   └── webapp/
│   └── test/
├── target/                     # Archivos compilados
├── pom.xml
└── README.md
```

## 🐛 Solución de Problemas Comunes

### Error: "Cannot resolve symbol 'jakarta'"
**Solución**: 
1. **File** → **Invalidate Caches and Restart**
2. Verificar que Maven haya descargado las dependencias
3. **View** → **Tool Windows** → **Maven** → Clic en refresh

### Error: "Tomcat not configured"
**Solución**:
1. Verificar que Tomcat esté instalado correctamente
2. En configuración de run, verificar la ruta del Application Server
3. Asegurarse de usar Tomcat 10.x (compatible con Jakarta EE)

### Error: "Port 8080 already in use"
**Solución**:
```bash
# En Linux/Mac:
sudo lsof -i :8080
sudo kill -9 <PID>

# En Windows:
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

### Error: "JSP compilation error"
**Solución**:
1. Verificar que el artifact incluya todas las bibliotecas
2. **File** → **Project Structure** → **Artifacts** → Verificar contenido
3. Limpiar y recompilar: **Build** → **Rebuild Project**

### Cambios no se reflejan
**Solución**:
1. **Build** → **Build Project** (Ctrl+F9)
2. **Run** → **Update Application** (Ctrl+F10)
3. Reiniciar Tomcat si es necesario

## ⚡ Atajos de Teclado Útiles

- **Shift+F10**: Ejecutar aplicación
- **Shift+F9**: Debug mode
- **Ctrl+F9**: Build project
- **Ctrl+F10**: Update application
- **Ctrl+Alt+S**: Settings
- **Ctrl+Alt+Shift+S**: Project Structure
- **Alt+1**: Tool window Project
- **Alt+9**: Tool window Version Control

## 📝 Tips de Productividad

### 1. Code Generation
- **Alt+Insert**: Generar constructores, getters, setters
- **Ctrl+I**: Implementar métodos
- **Ctrl+O**: Override métodos

### 2. Navigation
- **Ctrl+N**: Buscar clase
- **Ctrl+Shift+N**: Buscar archivo
- **Ctrl+B**: Ir a declaración
- **Ctrl+Alt+B**: Ir a implementación

### 3. Refactoring
- **Shift+F6**: Rename
- **Ctrl+Alt+M**: Extract method
- **Ctrl+Alt+V**: Extract variable

Esta configuración te permitirá desarrollar eficientemente con IntelliJ IDEA y tener un entorno de desarrollo completo para aplicaciones Java Web.
