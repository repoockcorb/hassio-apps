FROM ghcr.io/mealie-recipes/mealie:v3.33.0

USER root

ENV DB_ENGINE=sqlite \
    DATA_DIR=/data/mealie \
    ALLOW_SIGNUP=false

COPY run.sh /usr/local/bin/mealie-addon-run

RUN sed -i 's/\r$//' /usr/local/bin/mealie-addon-run \
    && sed -i '1s/^\xEF\xBB\xBF//' /usr/local/bin/mealie-addon-run \
    && chmod 0755 /usr/local/bin/mealie-addon-run \
    && od -An -tx1 -N32 /usr/local/bin/mealie-addon-run \
    && /bin/sh -n /usr/local/bin/mealie-addon-run

ENTRYPOINT ["/bin/sh", "/usr/local/bin/mealie-addon-run"]
