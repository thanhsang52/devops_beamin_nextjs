FROM node:20
WORKDIR /beamin_nextjs
COPY package.json .
RUN npm config set fetch-timeout 300000
RUN npm install --legacy-peer-deps
COPY . .
RUN npm run build
EXPOSE 3000
CMD ["npm", "start"]
#docker build . -t img-next-beamin
#docker run -d -p 3002:3000 --name cons-next-beamin img-next-beamin