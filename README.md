# Running client and server with Docker Compose

## 1. Start
docker compose up --build

## 2. Frontend
Open http://localhost:5173

## 3. API test
curl http://localhost:3000/api/docs.json

## 4. Service logs
docker compose logs client
docker compose logs server

## 5. Stop
docker compose down

---

# Running with Docker Compose - Local Mongodb

## 1. Create a .env file in project root
Docker Compose reads environment variables from a .env file located in the same folder as compose.yaml.

1. Create a file named `.env` in the project root.
    > example:
    >> ```text
        ATLAS_URI=mongodb://root:rootpass@mongo:27017/Video_Game_Trends_Analyzer_Production?authSource=admin
        DB=Video_Game_Trends_Analyzer_Production
        VG_COLLECTION=game_sales
        TRENDS_COLLECTION=trends
        PORT=3000
        ```
    
    > ATLAS_URI: This is the MongoDB connection string. Instead of MongoDB Atlas, connect to the local Mongo container. The hostname mongo works because Docker Compose create a shared network and allows services to reach each other by service name.
    > DB: Database name used by the app
    > VG_COLLECTION / TRENDS_COLLECTION: Collection names used in the API.
    > PORT: The port the Express server listens on inside the container

## 2. Start services
docker compose up --build

> This starts MongoDB, Mongo Express, Express API server

## 3. Verify API works
curl http://localhost:3000/api/sales/years
curl http://localhost:3000/api/sales/global/2006

## 4. Verify it is using local MongoDB

1. Start services
    > docker compose up -d
2. Test an endpoint
    > curl http://localhost:3000/api/sales/global/2006
3. Stop Mongo container
    > docker compose stop mongo
4. Restart server
    > docker compose restart server
5. Test again
    > curl http://localhost:3000/api/sales/global/2006
    > The request should now fail, confirming the server is querying the local Mongo container.

## 4. Mongo admin UI
Open http://localhost:8081
Login with the mongo-express basic auth values from compose.yaml

## 4. Stop services
docker compose down

---

# Running with Docker - Seed the database

## 1. Build and Seed the Database

1) From the project root, run this: `docker compose -f Video_Game_Trends_Analyzer_Project/server/seed.compose.yaml up --build`
2) Check the status with: `docker compose -f Video_Game_Trends_Analyzer_Project/server/seed.compose.yaml ps -a`

## 2. Verify the Data

1) Connect to mongo: `docker exec -it server-mongotemp-1 mongosh -u root -p rootpass --authenticationDatabase admin`
2) Then run this and check if ccollections exist and document counts above 0: 
    ```text
    use Video_Game_Trends_Analyzer_Production
    show collections
    db.game_sales.countDocuments()
    db.trends.countDocuments()
    ```

## 3. Confirm the Data is Stored in a Docker Volume

1) List volumes: `docker volume ls`
2) Check disk usage under Local Volumes space usage, you should see the project volume and the storage size it is using: `docker system df -v`

## 4. Stop and Remove Containers

1) Stop containers but keep the volume: `docker compose -f server/seed.compose.yaml down`
2) Remove containers and delete the volume -reset database: `docker compose -f server/seed.compose.yaml down -v --remove-orphans`

---

# 520-Project-Huang-Ng-Kim

**Team:** Jennifer Huang, Yan Chi Ng, Sungeun Kim  
**Course:** 420-520-DW Web Development IV  
**Section:** 02
**Semester:** Fall 2025

## Overview

- This web app aims to display data taken from two large datasets — one of global video game sales and another of Google search interest trends — we transform and load the data into MongoDB, then serve it through a Node/Express REST API and visualize it with React through data charts and forms. 
- Our goal with this project is to explore the connection between pop culture search trends and video game sales performances for a given year from 2001 - 2006 and see if there is a correlation, perhaps related to global events or something that happened in a specific region/country. 

## Introduction UI
![UI screenshot 1](./screenshots/ui%20screenshot%201.png)
## View 1 (Bar Chart) UI
![UI screenshot 2](./screenshots/ui%20screenshot%202.png)
## View 2 (Map Chart) UI
![UI screenshot 3](./screenshots/ui%20screenshot%203.png)
## View 3 (Line Chart) UI
![UI screenshot 4](./screenshots/ui%20screenshot%204.png)

## Structure
- Planning directory (wireframes, proposal)
- Project itself, with a client directory for front-end React components and server directory for back-end express routes and mongoDB setup
- Performance directory containing evidence of the 6 performance enhancements we made
- gitlab-ci.yml file

## Technologies Used

**Backend/API** - Node.js and Express : REST API endpoints
**Database** - MongoDB Atlas : Stores aggregated sales & interest collections
**Frontend** - React (Vite build) : Interactive visualizations and filters
**Version Control/CI** - GitLab (Protected Branch workflow) : Collaboration

## Project Setup

First, clone the git repository using SSH/HTTPS

### MongoDB Setup

- Create a MongoDB account if you don't already have one and login
- Create a new database cluster: https://www.mongodb.com/resources/products/fundamentals/mongodb-cluster-setup 
- Click connect -> Drivers -> copy the connection string given

In VSCode: 
- Install the MongoDB for VS Code extension
- Connect to your cluster using the connection string, replacing it with your own password

In Video_Game_Trends_Analyzer_Project:
- cd into server and create a .env file in the following format

ATLAS_URI=<your_connection_string>
DB=Video_Game_Trends_Analyzer_Production
VG_COLLECTION=game_sales
TRENDS_COLLECTION=trends

To populate the database run:

```
node utils/seed.js
```

To install all the dependencies and build the React app run:

```
npm run build
```

## To run the app in development mode:

In Video_Game_Trends_Analyzer_Project:

```
- npm run start
- Open a new terminal and cd client && npm run dev
```

The app will be listening on `http://localhost:5173` 

## To run the app in production mode:

In Video_Game_Trends_Analyzer_Project:

```
- npm run start
```

The app will be listening on `http://localhost:3000` 

## Attributions
- Video game sales dataset: https://www.kaggle.com/code/upadorprofzs/eda-video-game-sales/notebook
- Google Trends dataset: https://www.kaggle.com/datasets/dhruvildave/google-trends-dataset

- Libraries used:
    - Chart.js (for bar chart and line chart)
        - https://www.chartjs.org/docs/latest/charts/bar.html
        - https://www.chartjs.org/docs/latest/charts/doughnut.html
    - amCharts (for world map chart)
        - https://www.amcharts.com/demos/trumps-reciprocal-tariffs-map/

## Authors and acknowledgment
- Jennifer Huang, Yan Chi Ng, Sungeun Kim
