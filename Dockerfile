FROM alpine:latest
RUN apk add --no-cache unzip ca-certificates
ADD https://github.com/pocketbase/pocketbase/releases/download/v0.23.0/pocketbase_0.23.0_linux_amd64.zip /tmp/pb.zip
RUN unzip /tmp/pb.zip -d /pb/
EXPOSE 10000
CMD ["/pb/pocketbase", "serve", "--http=0.0.0.0:10000", "--dir=/pb/pb_data"]
