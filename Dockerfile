FROM maven:3.8.5-openjdk-17
WORKDIR /app
COPY ./pom.xml /app
COPY ./src /app/src
RUN mvn package
CMD java -jar target/*.jar
EXPOSE 8080