FROM node:25-alpine3.22

# Set working directory
WORKDIR /app/client

# Copy only package files first for caching
COPY Video_Game_Trends_Analyzer_Project/client/package*.json ./
#install dependencies
RUN npm ci
# Copy the rest of the client app
COPY Video_Game_Trends_Analyzer_Project/client/ ./
# vite dev server default
EXPOSE 5173

# listen on 0.0.0.0 inside container bc Vite listens only on localhost
# inside the container and I cant open it from browser
# -- tells everything after this goes to the script, not to npm
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0", "--port", "5173"]