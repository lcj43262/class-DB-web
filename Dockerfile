FROM maven:3.9.9-eclipse-temurin-8 AS build
WORKDIR /project
COPY pom.xml ./
RUN mvn -B -ntp dependency:go-offline
COPY src ./src
RUN mvn -B -ntp -DskipTests package

FROM tomcat:9.0-jdk8-temurin
ENV TZ=Asia/Shanghai
COPY --from=build /project/.runtime/build/hospital-1.0-SNAPSHOT.war /usr/local/tomcat/webapps/ggbond.war
RUN mkdir -p /usr/local/tomcat/webapps/ggbond \
    && cd /usr/local/tomcat/webapps/ggbond \
    && jar -xf ../ggbond.war \
    && rm ../ggbond.war \
    && mkdir -p images/uploads
EXPOSE 8080
