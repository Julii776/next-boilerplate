FROM node:20-alpine AS builder

WORKDIR /app

COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Stage 2: Create final image (copy only production build)
FROM node:20-alpine

WORKDIR /app

# Copy only production build and node_modules
COPY --from=builder /app/.next ./.next
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/package.json ./package.json
COPY --from=builder /app/public ./public

# Expose port for Next.js server
EXPOSE 3000

# Start the Next.js server (production mode)
CMD [ "npm", "start" ]