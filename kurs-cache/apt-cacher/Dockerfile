FROM debian:trixie-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends apt-cacher-ng ca-certificates && \
    rm -rf /var/lib/apt/lists/* && \
    sed -i 's/^# *PassThroughPattern:.*$/PassThroughPattern: .*/' /etc/apt-cacher-ng/acng.conf && \
    sed -i 's/^#* *ExThreshold:.*$/ExThreshold: 30/' /etc/apt-cacher-ng/acng.conf

EXPOSE 3142
VOLUME ["/var/cache/apt-cacher-ng"]

CMD ["sh", "-c", "mkdir -p /var/cache/apt-cacher-ng /var/log/apt-cacher-ng && chown -R apt-cacher-ng:apt-cacher-ng /var/cache/apt-cacher-ng /var/log/apt-cacher-ng && exec /usr/sbin/apt-cacher-ng -c /etc/apt-cacher-ng ForeGround=1"]
