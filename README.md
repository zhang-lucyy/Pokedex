# Pokédex - Pokemon Explorer
Pokémon Explorer is an application that uses Neo4j to model each starter Pokémon and their evolutions across Generations 1-9. The explorer lets you search by name, filter by type, and open a Pokémon card to see its region, moves, and evolution line.

The app uses React and Vite for the frontend, Express for the API, and Neo4j for the graph database.

![Pokédex example](frontend/public/Example1.png)
![Pokédex example 2](frontend/public/Example2.png)

## Background
If you're not familiar with Pokémon, these are essentially fictional creatures that live alongside humans. There are over 1,000 Pokémons across different regions but for this project specifically, I am just focusing on the starter Pokémons from Generations 1-9 and their evolutions. 

*A starter Pokémon, also called a first partner Pokémon, is basically one of the first Pokémon you get to pick at the start to begin your journey. The starters are always Fire, Water, or Grass types*

The Neo4j graph stores Pokémon, types, moves, and regions as nodes and connects each of them with relations. Multiple Pokémon can connect to the same type, move, and region nodes. Additionally, each move also has a type so there's a lot of many-to-many relations.

I loved Pokémon growing up so I thought it would be a fun topic for me to build out a graph database with :) 

## Prerequisites

- Git
- Node.js 22.12 or later and npm
- Neo4j Desktop

## 1. Clone the repository

```sh
git clone https://github.com/zhang-lucyy/Pokedex.git
cd pokedex
```

## 2. Create and seed the Neo4j database

1. Open **Neo4j Desktop** and create a local instance. Set a password and start the instance.
2. Open **Query**, connect to the instance, and select the `neo4j` database.
3. Paste and run `database/seed.cypher`. This creates the Pokémon, regions, types, and evolutions.
4. Paste and run `database/seed-moves.cypher`. This adds three sample moves per Pokémon and connects each move to its type.

## 3. Configure and start the backend

In a terminal at the repository root, run:

```sh
cd backend
npm ci
```

Copy `backend/.env.example` to `backend/.env` and update with the connection details for your local instance:

```dotenv
NEO4J_URI=neo4j://127.0.0.1:7687
NEO4J_USERNAME=neo4j
NEO4J_PASSWORD=your-local-password
NEO4J_DATABASE=neo4j
```

With the Neo4j instance running, start Express from the `backend` directory:

```sh
node --env-file=.env server.js
```

## 4. Start the frontend

Open a second terminal at the repository root:

```sh
cd frontend
npm ci
npm run dev
```
