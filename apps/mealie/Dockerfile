COPY run.sh /usr/local/bin/mealie-addon-run

RUN sed -i 's/\r$//' /usr/local/bin/mealie-addon-run \
    && sed -i '1s/^\xEF\xBB\xBF//' /usr/local/bin/mealie-addon-run \
    && chmod +x /usr/local/bin/mealie-addon-run

ENTRYPOINT ["/usr/local/bin/mealie-addon-run"]
