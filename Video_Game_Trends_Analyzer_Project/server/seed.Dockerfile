FROM node
WORKDIR /server
RUN npm install
ENTRYPOINT ["node", "utils/seed.js"]