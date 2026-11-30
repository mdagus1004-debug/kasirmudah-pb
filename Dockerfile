FROM ghcr.io/pocketbase/pocketbase:latest
EXPOSE 10000
CMD ["./pocketbase", "serve", "--http=0.0.0.0:10000"]
