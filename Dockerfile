# Render Web Service Dockerfile for Java (JSP + Servlets) on Apache Tomcat 9
FROM tomcat:9.0-jdk21-temurin

# Remove default Tomcat root app
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Copy webapp static files, JSPs, and WEB-INF
COPY src/main/webapp /usr/local/tomcat/webapps/ROOT

# Compile Java Servlets & Models into WEB-INF/classes
RUN mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF/classes && \
    javac -cp "/usr/local/tomcat/lib/servlet-api.jar" \
          -d /usr/local/tomcat/webapps/ROOT/WEB-INF/classes \
          $(find /usr/local/tomcat/webapps/ROOT/../../.. -name "*.java" 2>/dev/null || true)

# Copy and compile Java source cleanly
COPY src/main/java /tmp/java-src
RUN javac -cp "/usr/local/tomcat/lib/servlet-api.jar" \
          -d /usr/local/tomcat/webapps/ROOT/WEB-INF/classes \
          $(find /tmp/java-src -name "*.java") && \
    rm -rf /tmp/java-src

# Render provides PORT env var (defaults to 8080 locally)
EXPOSE 8080
CMD ["sh", "-c", "sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-8080}\\\"/\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]
