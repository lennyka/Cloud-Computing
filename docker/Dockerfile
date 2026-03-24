FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive 
# this way we tell the system to avoid interactions as much as possible
ENV PATH="/usr/bin:${PATH}"
# ensures /usr/bin is in the path     
ENV LD_LIBRARY_PATH="/usr/lib/x86_64-linux-gnu/openmpi/lib"

# Necessary packages
RUN apt-get update && \
    apt-get install -y \
    hpcc \
    openmpi-bin \
    openmpi-common \
    openmpi-doc \
    sysbench \
    iozone3 \
    iperf3 \
    openssh-server \
    openssh-client \
    sshpass \
    sudo && \
    rm -rf /var/lib/apt/lists/*
RUN mkdir /var/run/sshd && \
    echo 'root:root' | chpasswd && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

COPY setup.sh /setup.sh
RUN sed -i 's/\r//' /setup.sh && chmod +x /setup.sh
CMD ["/setup.sh"]