FROM node:25-alpine3.22

# Set working directory
WORKDIR /app/server

# Copy only package files first for caching
COPY Video_Game_Trends_Analyzer_Project/server/package*.json ./
#install dependencies
RUN npm ci
# Copy the rest of the server source
COPY Video_Game_Trends_Analyzer_Project/server/ ./

EXPOSE 3000

# no npm, express runs w node ./bin/www
ENTRYPOINT ["node", "./bin/www"]
