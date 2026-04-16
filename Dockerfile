FROM postgres:16

# Copy initialization scripts
COPY init/ /docker-entrypoint-initdb.d/