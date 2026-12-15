FROM gcr.io/distroless/java25-debian13:nonroot@sha256:1824306a43ade0e23658a606e8b6bd4422778a5e5d437cfc7c4035dce32396ca
WORKDIR /deployments
COPY target/asag-*-SNAPSHOT.jar asag.jar
ENTRYPOINT [ "java", "-Xmx1500m", "-Dfile.encoding=UTF-8", "-jar", "asag.jar" ]
