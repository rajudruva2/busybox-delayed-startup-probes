FROM busybox:1.36

WORKDIR /app
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh

ENV STARTUP_DELAY=150
EXPOSE 8080

CMD ["/app/start.sh"]
