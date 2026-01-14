FROM postgres:18

# Copia o script SQL para a pasta de inicialização do Postgres
COPY script.sql /docker-entrypoint-initdb.d/

# Garante permissão de leitura (boa prática)
RUN chmod 644 /docker-entrypoint-initdb.d/script.sql
