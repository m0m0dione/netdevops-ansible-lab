FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    frr \
    frr-pythontools \
    openssh-server \
    iproute2 \
    iputils-ping \
    && rm -rf /var/lib/apt/lists/*

RUN sed -i 's/ospfd=no/ospfd=yes/' /etc/frr/daemons

RUN mkdir -p /var/run/sshd && \
    echo 'root:netdevops' | chpasswd && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

COPY entrypoint.sh /entrypoint.sh
EXPOSE 22
CMD ["/entrypoint.sh"]
