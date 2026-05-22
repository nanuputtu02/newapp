FROM eclipse-temurin:17-jdk
WORKDIR /newapp
COPY . /newapp
RUN javac Hello.java
CMD ["java","Hello.java"]