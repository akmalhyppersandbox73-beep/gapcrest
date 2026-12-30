FROM node:20-alpine
WORKDIR /app
COPY gapcrest.zip .
RUN unzip gapcrest.zip && rm gapcrest.zip && npm install --omit=dev
ENV PORT=3000
EXPOSE 3000
USER node
CMD ["node","server/server.js"]
