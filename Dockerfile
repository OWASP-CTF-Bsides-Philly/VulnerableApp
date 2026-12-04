<<<<<<< ours
# Injected into the vulnerableapp fork's root by `ctf-setup org` — vanilla
# SasanLabs/VulnerableApp@2.1.37 ships no root Dockerfile, and the scorer builds
# the app from the PR checkout.
=======
# Contestant-fork build: gradle-build the Spring Boot jar, then run it.
# VulnerableApp forks ship Dockerfile.base + docker-compose (prebuilt images) but
# no single root Dockerfile, so the patched-scores-right gate (which keys on a root
# Dockerfile, like every other target's fork) adds this. It mirrors what the app's
# own image does: bootJar on JDK 17, run on JRE 17, serving :9090/VulnerableApp
# (server.port / server.servlet.context-path in application.properties).
>>>>>>> theirs
FROM eclipse-temurin:17-jdk AS build
WORKDIR /src
COPY . .
RUN ./gradlew --no-daemon -x test -x spotlessCheck -x spotlessJavaCheck clean bootJar

FROM eclipse-temurin:17-jre
WORKDIR /app
<<<<<<< ours
COPY --from=build /src/build/libs/VulnerableApp-*.jar /app/app.jar
=======
COPY --from=build /src/build/libs/VulnerableApp-1.0.0.jar /app/app.jar
>>>>>>> theirs
EXPOSE 9090
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
