# Guía de Instalación Completa

## 📋 Índice
1. [Instalación de Prerrequisitos](#-instalación-de-prerrequisitos)
2. [Configuración del Proyecto](#-configuración-del-proyecto)
3. [Configuración en IntelliJ IDEA](#-configuración-en-intellij-idea)
4. [Ejecución y Testing](#-ejecución-y-testing)
5. [Solución de Problemas](#-solución-de-problemas)

## 🛠️ Instalación de Prerrequisitos

### 1. Java JDK 21

#### En Ubuntu/Debian:
```bash
# Opción 1: OpenJDK
sudo apt update
sudo apt install openjdk-21-jdk

# Opción 2: Oracle JDK (manual)
wget https://download.oracle.com/java/21/latest/jdk-21_linux-x64_bin.tar.gz
sudo tar -xzf jdk-21_linux-x64_bin.tar.gz -C /opt/
sudo update-alternatives --install /usr/bin/java java /opt/jdk-21/bin/java 1
sudo update-alternatives --install /usr/bin/javac javac /opt/jdk-21/bin/javac 1
```

#### En Windows:
1. Descargar desde [Oracle JDK 21](https://www.oracle.com/java/technologies/downloads/#java21)
2. Ejecutar el instalador `.msi`
3. Agregar `JAVA_HOME` a las variables de entorno
4. Agregar `%JAVA_HOME%\bin` al PATH

#### En macOS:
```bash
# Usando Homebrew
brew install openjdk@21

# Agregar al PATH
echo 'export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

### 2. Apache Maven

#### En Ubuntu/Debian:
```bash
sudo apt update
sudo apt install maven
```

#### En Windows:
1. Descargar desde [Apache Maven](https://maven.apache.org/download.cgi)
2. Extraer en `C:\apache-maven-3.9.x`
3. Agregar `MAVEN_HOME` a variables de entorno
4. Agregar `%MAVEN_HOME%\bin` al PATH

#### En macOS:
```bash
brew install maven
```

### 3. Apache Tomcat 10.x

#### Descarga Universal:
```bash
# Ir al directorio de descargas
cd ~/Downloads

# Descargar Tomcat 10.1.x
wget https://downloads.apache.org/tomcat/tomcat-10/v10.1.15/bin/apache-tomcat-10.1.15.tar.gz

# Extraer
tar -xzf apache-tomcat-10.1.15.tar.gz

# Mover a directorio de instalación (Linux/Mac)
sudo mv apache-tomcat-10.1.15 /opt/tomcat

# Dar permisos de ejecución
sudo chmod +x /opt/tomcat/bin/*.sh
```

#### En Windows:
1. Descargar el archivo `.zip` desde [Apache Tomcat](https://tomcat.apache.org/download-10.cgi)
2. Extraer en `C:\apache-tomcat-10.1.15`
3. Agregar `CATALINA_HOME` apuntando a la carpeta de Tomcat

### 4. IntelliJ IDEA

#### Descarga:
- **Community Edition (Gratis)**: Básico, suficiente para el desarrollo
- **Ultimate Edition (Pago/Trial)**: Completo con soporte web avanzado

Descargar desde [JetBrains IntelliJ IDEA](https://www.jetbrains.com/idea/download/)

#### Instalación:
- **Linux**: Usar Snap, flatpak o descargar tarball
- **Windows**: Ejecutar el instalador `.exe`
- **macOS**: Instalar el archivo `.dmg`

## 📋 Verificación de Instalación

```bash
# Verificar Java
java -version
# Debería mostrar: openjdk version "21.x.x"

# Verificar Maven
mvn -version
# Debería mostrar: Apache Maven 3.x.x

# Verificar Tomcat (en el directorio de instalación)
/opt/tomcat/bin/version.sh
# En Windows: C:\apache-tomcat-10.1.15\bin\version.bat
```

## 🚀 Configuración del Proyecto

### 1. Clonar/Descargar el Proyecto

```bash
# Si tienes Git
git clone <URL_DEL_REPOSITORIO>
cd demo2

# O descargar y extraer ZIP
unzip demo2.zip
cd demo2
```

### 2. Compilar el Proyecto

```bash
# Limpiar compilaciones anteriores
mvn clean

# Compilar código fuente
mvn compile

# Ejecutar tests
mvn test

# Generar archivo WAR
mvn package
```

### 3. Verificar Estructura

```bash
# Verificar que exista la estructura correcta
ls -la src/main/java/org/example/demo2/
# Debería mostrar: controller/, model/, service/

ls -la src/main/webapp/
# Debería mostrar: *.jsp, WEB-INF/
```

## 🔧 Configuración en IntelliJ IDEA

### 1. Importar Proyecto

1. **Abrir IntelliJ IDEA**
2. **Welcome Screen** → **Open**
3. Seleccionar la carpeta `demo2` (donde está `pom.xml`)
4. **Open as Project**
5. Esperar a que Maven sincronice dependencias

### 2. Configurar Java SDK

```
File → Project Structure → Project
- Project SDK: Java 21
- Project language level: 21
```

### 3. Configurar Tomcat

```
Run → Edit Configurations → + → Tomcat Server → Local
- Name: Demo2 Tomcat
- Application server: /opt/tomcat (ruta de instalación)
- JRE: Java 21

Tab Deployment:
- + → Artifact → demo2:war exploded
- Application context: /demo2
```

### 4. Configurar Encoding

```
File → Settings → Editor → File Encodings
- Global Encoding: UTF-8
- Project Encoding: UTF-8
```

## ▶️ Ejecución y Testing

### 1. Desde IntelliJ IDEA

1. Seleccionar configuración `Demo2 Tomcat`
2. Clic en **Run** (▶️) o **Shift+F10**
3. Acceder a `http://localhost:8080/demo2`

### 2. Desde Línea de Comandos

```bash
# Generar WAR
mvn clean package

# Copiar a Tomcat
cp target/demo2-1.0-SNAPSHOT.war /opt/tomcat/webapps/demo2.war

# Iniciar Tomcat
/opt/tomcat/bin/startup.sh

# Ver logs
tail -f /opt/tomcat/logs/catalina.out

# Detener Tomcat
/opt/tomcat/bin/shutdown.sh
```

### 3. Testing de Funcionalidad

#### Casuística 1:
```
URL: http://localhost:8080/demo2/casuistica01
Datos de prueba:
- Cuota: 500
- Colegio: Nacional
- Categoría: A
Resultado esperado: 50% descuento = S/250
```

#### Casuística 2:
```
URL: http://localhost:8080/demo2/casuistica02
Datos de prueba:
- Sueldo Base: 2000
- Estado Civil: Casado
- Hijos: 2
Resultado esperado: Bonif. total = S/320
```

#### Casuística 3:
```
URL: http://localhost:8080/demo2/casuistica03
Datos de prueba:
- Prenda: CAMISA
- Unidades: 800
- Categoría: A
Resultado esperado: Bonif. S/250 aplicada
```

## 🚨 Solución de Problemas

### Error: "JAVA_HOME not set"
```bash
# Linux/Mac
export JAVA_HOME=/opt/jdk-21
echo 'export JAVA_HOME=/opt/jdk-21' >> ~/.bashrc

# Windows
setx JAVA_HOME "C:\Program Files\Java\jdk-21"
```

### Error: "Maven not found"
```bash
# Verificar instalación
which mvn

# Si no está instalado, seguir pasos de instalación Maven
```

### Error: "Port 8080 already in use"
```bash
# Linux/Mac
sudo lsof -i :8080
sudo kill -9 <PID>

# Windows
netstat -ano | findstr :8080
taskkill /PID <PID> /F

# O cambiar puerto en server.xml de Tomcat
```

### Error: "Cannot resolve dependencies"
```bash
# Limpiar cache de Maven
mvn dependency:purge-local-repository

# Forzar descarga
mvn clean install -U
```

### Error: "JSP compilation errors"
1. Verificar que Tomcat sea versión 10.x
2. Confirmar que usa Jakarta EE (no Java EE)
3. Limpiar y recompilar proyecto

### Error: "IntelliJ not recognizing project"
1. **File** → **Invalidate Caches and Restart**
2. **File** → **Reload Maven Projects**
3. Verificar configuración de SDK

## 📚 Recursos Adicionales

### Documentación:
- [Maven Getting Started](https://maven.apache.org/guides/getting-started/)
- [Tomcat Documentation](https://tomcat.apache.org/tomcat-10.1-doc/)
- [IntelliJ IDEA Help](https://www.jetbrains.com/help/idea/)

### Comandos Útiles:
```bash
# Ver procesos Java
jps -v

# Ver logs en tiempo real
tail -f /opt/tomcat/logs/catalina.out

# Compilar solo Java
mvn compile

# Saltar tests
mvn package -DskipTests

# Modo verbose Maven
mvn -X package
```

### Variables de Entorno Importantes:
```bash
# Agregar al ~/.bashrc o ~/.zshrc
export JAVA_HOME=/opt/jdk-21
export MAVEN_HOME=/opt/maven
export CATALINA_HOME=/opt/tomcat
export PATH=$JAVA_HOME/bin:$MAVEN_HOME/bin:$CATALINA_HOME/bin:$PATH
```

¡Con esta configuración deberías tener un entorno de desarrollo completamente funcional para el proyecto Demo2!
