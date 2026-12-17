FROM eclipse-temurin:21-jdk AS build
WORKDIR /app
COPY HW.java .
RUN javac -Xlint:all -Werror HW.java

FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/HW.class .
CMD ["java", "HW"]
