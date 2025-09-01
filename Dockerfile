# FROM baseImage (Pull the base image from Docker Hub)
FROM node:20-alpine

# WORKDIR /the/workdir/path (Set the working directory inside the container)
WORKDIR /app

# COPY source destination (Copy files from host to container)
COPY package*.json .

# RUN command (Run commands inside the container)
RUN npm install

# COPY source destination (Copy files from host to container)
COPY . .

# EXPOSE port (Expose the port the app runs on)
EXPOSE 5173

# CMD ["executable","param1","param2"] (Command to run the application)
CMD [ "npm", "run",  "dev" ]


