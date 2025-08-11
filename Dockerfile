# Força a build para ARM v7
FROM --platform=linux/arm/v7 node:18-bullseye

# Configura diretório
WORKDIR /app

# Copia arquivos do Easypanel (se for clonar do GitHub)
RUN apt-get update && apt-get install -y git
RUN git clone https://github.com/easypanel-io/easypanel.git .
RUN npm install
RUN npm run build

# Porta do painel
EXPOSE 3000

# Comando padrão
CMD ["npm", "start"]
