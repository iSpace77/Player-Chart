FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run build

RUN mkdir -p data

ENV PORT=3001
EXPOSE 3001

CMD ["npm", "start"]
