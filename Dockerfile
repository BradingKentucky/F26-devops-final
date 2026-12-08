# 1. Base image
FROM node:20-alpine

# 2. Working directory inside container
WORKDIR /usr/src/app

# 3. Copy necessary application files
COPY package*.json ./
COPY . .

# 4. Install dependencies 
RUN npm ci --omit=dev


# 5. Document port the app listens to
EXPOSE 3000

# 6. Command that starts the application
CMD ["node", "server.js"]
