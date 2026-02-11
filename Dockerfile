FROM alpine:3.19
RUN apk add --no-cache \
    bash tcpdump iproute2 iputils net-tools curl \
    build-base openssl-dev ncurses-dev libpcap-dev \
    git cmake g++ make
WORKDIR /src
RUN git clone https://github.com/SIPp/sipp.git && \
    cd sipp && \
    cmake . -DUSE_SSL=1 -DUSE_PCAP=1 && \
    make && \
    cp sipp /usr/local/bin/
RUN rm -rf /src
WORKDIR /root
CMD ["/bin/bash"]
