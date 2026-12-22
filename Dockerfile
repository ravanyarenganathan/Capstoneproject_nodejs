
# Stage 1: Base image
FROM node:20-alpine

# Stage 2: Set working directory
WORKDIR /app

# Stage 3: Copy package files
COPY package*.json ./

# Stage 4: Install dependencies
RUN npm ci

# Stage 5: Copy application source code
COPY . .

# Stage 6: Generate Prisma Client
RUN npx prisma generate

# Stage 7: Expose application port
EXPOSE 3000

# Stage 8: Start application
CMD ["npm", "start"]
