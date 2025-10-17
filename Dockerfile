FROM node:23

WORKDIR /app

# Copy package.json and package-lock.json first (for caching)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the project files
COPY . .

# Expose Vite dev server port
EXPOSE 5172

# Start the dev server
CMD ["npm", "run", "dev"]