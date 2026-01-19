# 1. Define a imagem base solicitada
FROM node:18-bullseye

# 2. Define o diretório de trabalho dentro do container
WORKDIR /app

# 3. Otimização de Cache (Layer Caching)
# Copiamos APENAS os arquivos de dependência primeiro.
# Se você mudar seu código, mas não instalar nada novo, o Docker 
# pula o 'npm install' e usa o cache, deixando o build muito rápido.
COPY package*.json ./

# 4. Instala as dependências
#RUN npm install

# 5. Copia o restante do código da pasta local (/api) para o container
COPY . .

# 6. Segurança (Best Practice)
# A imagem Node vem com um usuário 'node'. É mais seguro usar ele 
# do que rodar sua API como 'root'.
RUN chown -R node:node /app
# USER node

# 7. Documenta a porta (apenas informativo)
EXPOSE 3000

# 8. Comando padrão para iniciar
# Certifique-se que você tem um script "start" no seu package.json
CMD ["npm", "run", "start"]
