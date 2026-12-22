# 05. Docker. Volumes, networks, env vars

## Commands used in the demo

Remove all stoppped containers: 
```bash
docker rm $(docker ps -a -q)      
```

Run the container and mount bind mount to nginx root directory
```bash
docker run -v ./code:/usr/share/nginx/html -d -p 8080:80 nginx   
```

Create networks and put containers in them
```bash
docker network create temp1
docker network create temp2
docker network create temp3
docker run --name nginx3 --network temp1 -d nginx 
docker run --name nginx2 --network temp1 -d nginx 
docker run --name nginx1 --network temp1 -d nginx 
docker ps 
docker network ls 
docker network inspect temp1
docker stop $(docker ps -q) 
docker rm $(docker ps -a -q)
docker run --name nginx1 --rm --network temp1 -d nginx 
docker run --name nginx2 --rm --network temp2 -d nginx 
docker run --name nginx3 --rm --network temp3 --network temp2 --network temp1 -d nginx 
docker exec nginx1 curl nginx2
docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' nginx2
docker exec nginx1 curl 172.19.0.2
docker exec nginx3 curl 172.19.0.2
docker exec nginx3 curl nginx2
```

Share same share between 3 containers and check the changes on each one: 
```bash
docker run -v ./code:/usr/share/nginx/html -p 8080:80 --name nginx1 --rm --network temp1 -d nginx
docker run -v ./code:/usr/share/nginx/html -p 8081:80 --name nginx2 --rm --network temp2 -d nginx
docker run -v ./code:/usr/share/nginx/html -p 8082:80 --name nginx3 --rm --network temp3 -d nginx
curl http://localhost:8080
curl http://localhost:8081
curl http://localhost:8082
```

## Docker environment variables

1. Create a directory nodejs. 
2. create app.js in that directory. 
3. populate it with this content: 
```
// Import the express module
const express = require('express');
const app = express();

// Set the port number to 3000 (or use an environment variable)
const port = process.env.PORT || 3000;

// Define the route to display environment variables
app.get('/', (req, res) => {
  const environment = process.env.ENVIRONMENT || 'Not Set';
  const customText = process.env.CUSTOM_TEXT || 'Not Set';
  const currentDate = new Date().toLocaleString(); // Get current date and time

  // Send the environment variables as a response
  res.send(`
    <h1>Environment Variables</h1>
    <p><strong>ENVIRONMENT:</strong> ${environment}</p>
    <p><strong>CUSTOM_TEXT:</strong> ${customText}</p>
    <p><strong>DATE:</strong> ${currentDate}</p>
  `);
});

// Start the server
app.listen(port, () => {
  console.log(`Server running on http://localhost:${port}`);
});
```
4. Install dependencies:
```
docker run -v ./nodejs:/app -w /app node:18 npm install express
```
5. Run the app with environment variables. 
[TIP:] To run nodejs application run 
``` 
node app.js
```

```bash

docker run --rm -p 3000:3000 -v ./code:/app -w /app -e ENVIRONMENT=production node:24 node app.js

curl http://localhost:3000
docker run --rm -p 3000:3000 -v ./code:/app -w /app -e ENVIRONMENT=production -e CUSTOM_TEXT=SOME-RANDOM node:24 node app.js

curl http://localhost:3000

docker run --rm -p 3000:3000 -v ./code:/app -w /app --env-file ./code/.env node:24 node app.js

curl http://localhost:3000
```