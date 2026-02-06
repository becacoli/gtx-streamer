FROM restreamio/gstreamer:latest-prod-dbg

# Instalar MediaMTX (versão mais recente)
RUN apt-get update && \
    apt-get install -y wget curl jq && \
    LATEST_VERSION=$(curl -s https://api.github.com/repos/bluenviron/mediamtx/releases/latest | jq -r '.tag_name') && \
    echo "Installing MediaMTX ${LATEST_VERSION}..." && \
    wget https://github.com/bluenviron/mediamtx/releases/download/${LATEST_VERSION}/mediamtx_${LATEST_VERSION}_linux_amd64.tar.gz && \
    tar -xzf mediamtx_${LATEST_VERSION}_linux_amd64.tar.gz && \
    mv mediamtx /usr/local/bin/ && \
    chmod +x /usr/local/bin/mediamtx && \
    rm mediamtx_${LATEST_VERSION}_linux_amd64.tar.gz && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Instalar FFmpeg para MediaMTX runOnDemand
RUN apt-get update && \
    apt-get install -y ffmpeg && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY mediamtx.yml /mediamtx.yml
COPY run_streams.sh /usr/local/bin/
COPY entrypoint.sh /usr/local/bin/
COPY video/ /videos/

RUN chmod +x /usr/local/bin/run_streams.sh /usr/local/bin/entrypoint.sh

EXPOSE 8554 1935 8888

CMD ["/bin/bash", "/usr/local/bin/entrypoint.sh"]