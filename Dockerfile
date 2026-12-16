# Render Web Service Dockerfile for Java (JSP + Servlets) on Apache Tomcat 9
FROM tomcat:9.0-jdk21-temurin

# Remove default Tomcat root app
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Copy webapp static files, JSPs, and WEB-INF
COPY src/main/webapp /usr/local/tomcat/webapps/ROOT

# Copy and compile Java Servlets & Models into WEB-INF/classes
COPY src/main/java /tmp/java-src
RUN mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF/classes /usr/local/tomcat/webapps/ROOT/WEB-INF/lib && \
    javac -cp "/usr/local/tomcat/lib/servlet-api.jar" \
          -d /usr/local/tomcat/webapps/ROOT/WEB-INF/classes \
          $(find /tmp/java-src -name "*.java") && \
    rm -rf /tmp/java-src

# Include PostgreSQL & MySQL JDBC drivers so DB_URL works out of the box on Render
RUN curl -fsSL -o /usr/local/tomcat/webapps/ROOT/WEB-INF/lib/postgresql-42.7.3.jar \
      https://repo1.maven.org/maven2/org/postgresql/postgresql/42.7.3/postgresql-42.7.3.jar && \
    curl -fsSL -o /usr/local/tomcat/webapps/ROOT/WEB-INF/lib/mysql-connector-j-8.4.0.jar \
      https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/8.4.0/mysql-connector-j-8.4.0.jar

# Render provides PORT env var (defaults to 8080 locally); disable shutdown port 8005 in container
EXPOSE 8080
CMD ["sh", "-c", "sed -i 's/port=\"8005\"/port=\"-1\"/' /usr/local/tomcat/conf/server.xml && sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-8080}\\\"/\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]
