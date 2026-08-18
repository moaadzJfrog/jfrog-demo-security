FROM alpine:3.15.4

CMD ["/bin/sh"]

COPY requirements.txt /
COPY app /app
COPY project-java /project-java
COPY project-one /project-one
COPY project-two /project-two
COPY tmp /tmp
COPY envoy /etc/envoy
COPY etcd /etc/etcd
COPY httpd /etc/httpd
COPY nginx /etc/nginx
COPY prometheus /etc/prometheus
COPY exposures /exposures
COPY glib /examples/glib
COPY libcrypto /examples/libcrypto
COPY minizip /examples/minizip

RUN apk add --no-cache glib minizip python3-dev py3-pip alpine-sdk \
    && pip install -r requirements.txt \
    && apk del alpine-sdk sqlite-libs py3-pip python3-dev sqlite-libs
