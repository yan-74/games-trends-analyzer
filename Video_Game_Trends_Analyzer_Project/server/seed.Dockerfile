FROM node:20

WORKDIR /app

# install dependencies
COPY package.json package-lock.json ./
RUN npm ci

# copy the rest of the server code
COPY . .

CMD ["node", "utils/seed.js"]
