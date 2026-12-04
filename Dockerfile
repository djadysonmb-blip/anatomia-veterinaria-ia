FROM node:22-alpine
WORKDIR /app
COPY package.json server.mjs ./
COPY JOGO_ANATOMIA_VETERINARIA_EDICAO_5_10_ASSISTENTE_IA_ANDROID.html ./
ENV NODE_ENV=production
EXPOSE 4173
CMD ["npm", "start"]
