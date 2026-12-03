FROM tomcat:8.5-jdk8-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY . /usr/local/tomcat/webapps/ROOT/
COPY docker/ /opt/bookstore/
RUN javac /opt/bookstore/InitDatabase.java && chmod +x /opt/bookstore/start.sh
ENV JAVA_OPTS="-Djava.awt.headless=true -Dderby.system.home=/data"
EXPOSE 8080
CMD ["/opt/bookstore/start.sh"]
