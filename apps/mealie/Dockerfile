FROM ghcr.io/mealie-recipes/mealie:v3.33.0

USER root

ENV PUID=911 \
    PGID=911 \
    DATA_DIR=/data/mealie

COPY run.sh /usr/local/bin/mealie-addon-run

RUN sed -i 's/\r$//' /usr/local/bin/mealie-addon-run \
    && sed -i '1s/^\xEF\xBB\xBF//' /usr/local/bin/mealie-addon-run \
    && chmod +x /usr/local/bin/mealie-addon-run


RUN od -An -tx1 -N32 /usr/local/bin/mealie-addon-run

RUN /bin/sh -n /usr/local/bin/mealie-addon-run

EXPOSE 9000

ENTRYPOINT ["/bin/sh", "/usr/local/bin/mealie-addon-run"]
