# "docker build" - creates an image, not a container.
# You won’t see a container until you run the image using - "docker run".
# Docker Desktop has separate tabs for:
# Images → shows built images like sample-node-app
# Containers → shows running or stopped containers
# Each instruction in a Dockerfile creates a new layer in the image.
# Layers help with caching and reusability, making builds faster and more efficient.


# use official Node.js image as the base image (like choosing Ubuntu with Node.js pre-installed (sets the base image))
FROM node:18-alpine

# set the working directory in the container 
# (like saying "cd /usr/src/app" in the terminal inside the container once it's running  before running any commands like npm install or copying files  into the container etc. This helps to keep things organized and ensures that all subsequent commands are run in the correct context inside the container)
WORKDIR /usr/src/app

# copy package.json and package-lock.json to the working directory (better layer caching)
COPY package*.json ./

# install dependencies
RUN npm install

# copy the rest of the application code to the working directory
COPY . .

# expose the port the app runs on (adjust if needed)
EXPOSE 3000

# start the application
CMD ["node", "app.js"]

#If asked to explain a Dockerfile in an interview, structure your answer like this:
# - Purpose: “It defines how to package and run the app in a container.”
# - Steps: “We choose a base image, install dependencies, copy code, expose ports, and define the startup command.”
# - Optimization: “We can use multi-stage builds, cache layers, and slim images for production.”


# Note: If you are using a process manager like PM2, adjust the CMD accordingly.
# For example, if using PM2, you might use:
# CMD ["npx", "pm2-runtime", "start", "app.js"] 
# Make sure to install PM2 in your package.json dependencies if you choose this option.
# Also, ensure that your application listens on the port specified in the EXPOSE instruction.

# To build the Docker image, run:
# docker build -t sample-node-app . 
# To run the Docker container, use:
# docker run -p 3000:3000 sample-node-app
# docker run -d -p 3000:3000 sample-node-app (for detached mode)
# Detached mode runs containers in the background, freeing the terminal for other tasks, while attached mode keeps the container output visible in the terminal for real-time monitoring or debugging.
# Adjust the port mapping as necessary based on your application's configuration.
# Ensure that your application has a proper start script defined in package.json if you plan to use npm start.

# Example package.json snippet for start script:
# "scripts": {
#   "start": "node app.js"
# }
# This Dockerfile assumes that your main application file is named app.js. Adjust as necessary.
# Make sure to test the Docker container locally before deploying it to production.
# Also, consider adding a .dockerignore file to exclude unnecessary files from the Docker build context.
# Example .dockerignore content:
# node_modules
# npm-debug.log
# .git
# .env
# logs
# *.log
# This helps to keep the Docker image size smaller and build times faster.
# Finally, ensure that your application handles graceful shutdowns and other production best practices.
# For more advanced setups, consider using multi-stage builds to optimize the final image size.
# For example, you can use a build stage to compile assets and then copy only the necessary
# files to the final image.
# This is especially useful for frontend applications or when using TypeScript.
# Example multi-stage build snippet:
# FROM node:18-alpine AS build
# WORKDIR /usr/src/app
# COPY package*.json ./
# RUN npm install

# COPY . .
# RUN npm run build # if you have a build step

# FROM node:18-alpine
# WORKDIR /usr/src/app
# COPY --from=build /usr/src/app .
# RUN npm install --only=production
# EXPOSE 3000
# CMD ["node", "app.js"]
# This multi-stage build first creates a build environment, installs all dependencies,
# and runs any build scripts. The final image only contains the production dependencies and
# the built application, resulting in a smaller and more secure image.
# Adjust the multi-stage build steps according to your application's requirements.
# Always refer to the official Docker and Node.js documentation for best practices and updates.

# For security, consider running the application as a non-root user inside the container.
# Example of adding a non-root user:
# RUN addgroup -S appgroup && adduser -S appuser -G appgroup
# USER appuser
# This helps to mitigate potential security risks associated with running applications as root.
# Ensure that any files or directories your application needs to write to have the appropriate permissions.
# Finally, keep your Docker images up to date with the latest security patches by regularly rebuilding them.
# You can automate this process using CI/CD pipelines to ensure that your deployments always use the latest
# base images and dependencies.
# Always monitor your application and container for performance and security issues in a production environment.
# Consider using tools like Docker Bench for Security to audit your Docker configurations.
# Additionally, you can use Docker Compose for managing multi-container applications, especially if your
# application relies on other services like databases or caches.
# Example docker-compose.yml snippet:
# version: '3'
# services:
#   app:
#     build: .
#     ports:
#       - "3000:3000"
#     environment:
#       - NODE_ENV=production
#   db:
#     image: mongo:latest
#     ports:
#       - "27017:27017"
# This setup allows you to define and manage multiple services in a single file, making it easier
# to start and stop your entire application stack.
# Remember to adapt the Dockerfile and related configurations to fit the specific needs of your application.
# Always test your Docker setup in a staging environment before deploying to production.
# For more information, refer to the official Docker documentation: https://docs.docker.com/
# And the Node.js Docker image documentation: https://hub.docker.com/_/node
# Happy Dockering!
# Note: The comments in this Dockerfile are for guidance and can be removed in a production-ready Dockerfile.
# Ensure to keep the Dockerfile clean and concise for better readability and maintenance.
# This Dockerfile is a template and may require adjustments based on your specific application structure and requirements.
# Always follow best practices for Docker and Node.js applications to ensure optimal performance and security.
# For example, consider using environment variables for configuration settings instead of hardcoding them.
# You can use the ENV instruction in the Dockerfile or pass them at runtime using the -
# e flag with docker run.
# Example:
# ENV NODE_ENV=production
# Or at runtime:
# docker run -e NODE_ENV=production -p 3000:3000 sample-node-app
# This allows for greater flexibility and security in managing application configurations.

# Ensure that your application has proper logging and error handling mechanisms in place.
# This is crucial for diagnosing issues in a production environment.
# Consider using a logging library like Winston or Morgan for better log management.
# Additionally, monitor your application's performance and resource usage using tools like Prometheus or Grafana.
# This helps to ensure that your application runs smoothly and can handle the expected load.
# Finally, always keep your dependencies up to date to benefit from the latest features and security patches
# Use tools like npm-check-updates to help with this process.
# Regularly audit your dependencies for vulnerabilities using tools like npm audit or Snyk.
# Stay informed about best practices and updates in the Node.js and Docker communities to ensure your application
# remains secure and efficient.
# Thank you for using this Dockerfile template! If you have any questions or need further assistance
# feel free to reach out to the community or consult the official documentation.
# Happy coding and deploying!