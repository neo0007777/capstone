FROM node:18-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./
COPY prisma ./prisma/

# Install dependencies (including Prisma CLI)
RUN npm ci

# Generate Prisma Client
RUN npx prisma generate

# Copy application files
COPY . .

# Run database migrations (if using migrations)
# RUN npx prisma migrate deploy

# Expose port
EXPOSE 5000

# Start the application
CMD ["node", "server.js"]

