#Pull the java jdk from eclipse-temurin with version 17
FROM eclipse-temurin:17

#Define metadata
LABEL mentainer="koravangattu.deepak@gmail.com"

#Create an working dir in the container(whenever we run the container then app dir will get created in the container)
WORKDIR /app

#Copy jar files from our target and copy inside the /app folder in the container as name springboot-docker-demo.jar
COPY target/springboot-docker-demo-0.0.1-SNAPSHOT.jar /app/springboot-docker-demo.jar

#Entrypoint to run the jar file
ENTRYPOINT ["java", "-jar", "springboot-docker-demo.jar"]