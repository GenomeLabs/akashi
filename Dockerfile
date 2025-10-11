FROM ubuntu:noble

RUN apt-get update && apt-get install -y \
    build-essential cmake qt6-base-dev qt6-base-dev-tools libqt6websockets6-dev

WORKDIR /build
COPY . .
RUN mkdir build && cd build && cmake .. -DCMAKE_BUILD_TYPE=Release && make -j$(nproc)

WORKDIR /app
RUN cp -r /build/bin/* /app
COPY ./docker-entrypoint.sh /app
RUN chmod +x /app/docker-entrypoint.sh

ENTRYPOINT [ "bash" ]
CMD ["-c", "./docker-entrypoint.sh"]
