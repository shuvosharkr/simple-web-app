# Use official Node.js image as the base
FROM node:14

# Set the working directory in the container
WORKDIR /usr/src/app

# Log the Node.js version
RUN node --version

# Copy the package.json and package-lock.json (if available) to install dependencies
COPY package*.json ./

# Install the app dependencies
RUN npm install

# Copy the rest of the app code
COPY . .

# Expose the port that the app will run on
EXPOSE 3000

# Define the command to run the app
CMD ["node", "app.js"]
