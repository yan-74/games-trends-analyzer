FROM node

WORKDIR /app

#copy client
COPY client ./client
WORKDIR /app/client
RUN npm install
RUN npm run build

#copy server
WORKDIR /app
COPY server ./server
WORKDIR /app/server
RUN npm install

ENTRYPOINT ["node", "bin/www"]