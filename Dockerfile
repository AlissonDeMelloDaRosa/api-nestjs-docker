# Usar imagem oficial do Node.js
FROM node:18-alpine

# Instalar NestJS CLI globalmente
RUN npm install -g @nestjs/cli

# Definir diretório de trabalho
WORKDIR /app

# Copiar arquivos de dependências
COPY package*.json ./

# Instalar dependências
RUN npm install

# Copiar código da aplicação
COPY . .

# Compilar a aplicação
RUN npm run build

# Expor porta
EXPOSE 3000

# Comando para iniciar em produção
CMD ["npm", "run", "start:prod"]