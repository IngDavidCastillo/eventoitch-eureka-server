# eureka-server: imagen para Render (servidor de descubrimiento del equipo)
# Etapa 1: compila el JAR con Maven y Java 21
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn -q -B dependency:go-offline
COPY src ./src
RUN mvn -q -B -DskipTests package

# Etapa 2: solo el JRE y el JAR
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/eureka-server-*.jar app.jar
# Render asigna PORT; en local se usa 8761
EXPOSE 8761
ENV TZ=America/Mexico_City
ENTRYPOINT ["java", "-jar", "app.jar"]