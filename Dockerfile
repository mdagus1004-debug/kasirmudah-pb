FROM alpine:latest
RUN apk add --no-cache unzip ca-certificates
ADD https://github.com/pocketbase/pocketbase/releases/download/v0.23.0/pocketbase_0.23.0_linux_amd64.zip /tmp/pb.zip
RUN unzip /tmp/pb.zip -d /pb/
EXPOSE 10000
CMD ["/bin/sh", "-c", "/pb/pocketbase superuser upsert --dir=/pb/pb_data mudahkasir@gmail.com warungku123; /pb/pocketbase serve --http=0.0.0.0:10000 --dir=/pb/pb_data"]
