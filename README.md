# eureka-server (EventoITCH)

Servidor de descubrimiento del equipo: cada microservicio se registra aquí con su nombre (`MS-AGENDA`, `MS-ESPACIOS`, …) y los demás lo buscan por ese nombre en lugar de escribir su dirección a mano.

## En tu PC

Run As › Spring Boot App (o `mvnw spring-boot:run`). El tablero queda en http://localhost:8761 y los micros usan `EUREKA_URL=http://IP-DE-ESTA-PC:8761/eureka`.

## En la nube (Render, con Docker)

1. Render › New › Web Service › repositorio `eventoitch-eureka-server` (rama `main`). Render detecta el `Dockerfile`.
2. Health Check Path: `/eureka/apps`. No necesita base de datos ni variables (Render pone `PORT` solo).
3. La URL que da Render (ej. `https://eventoitch-eureka.onrender.com`) es la del equipo. En **todos** los microservicios de la nube:

| Variable | Valor |
| --- | --- |
| `EUREKA_ENABLED` | `true` |
| `EUREKA_URL` | `https://eventoitch-eureka.onrender.com/eureka` |
| `EUREKA_PREFER_IP` | `false` |
| `EUREKA_HOSTNAME` | el nombre público del propio micro, sin `https://` (ej. `ms-espacios.onrender.com`) |
| `EUREKA_HTTP` / `EUREKA_HTTPS` | `false` / `true` |

Así cada micro se registra con su nombre público y `https` (puerto 443) y los demás pueden llamarlo. Si un micro se registra con su IP interna de la nube, nadie lo va a poder alcanzar.

Si el micro de una compañera no usa esas variables, en su `application.properties` van estas líneas:

```properties
eureka.client.service-url.defaultZone=${EUREKA_URL:http://localhost:8761/eureka}
eureka.instance.prefer-ip-address=${EUREKA_PREFER_IP:true}
eureka.instance.hostname=${EUREKA_HOSTNAME:${spring.cloud.client.hostname}}
eureka.instance.non-secure-port-enabled=${EUREKA_HTTP:true}
eureka.instance.secure-port-enabled=${EUREKA_HTTPS:false}
eureka.instance.secure-port=443
```

`EUREKA_AUTOPRESERVACION` (por defecto `true`): si muchos servicios dejan de mandar su latido a la vez (planes gratis que se duermen), Eureka no los borra del registro.

Ojo: el tablero de Eureka es público (cualquiera con la URL ve qué servicios hay). No tiene datos privados.