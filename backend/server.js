const express = require('express');
const neo4j = require('neo4j-driver');

const app = express();
const port = 3001;

const driver = neo4j.driver(
  process.env.NEO4J_URI,
  neo4j.auth.basic(
    process.env.NEO4J_USERNAME,
    process.env.NEO4J_PASSWORD
  )
);

// Returns every Pokémon, its region, and its types
// Orders the Pokémon by region order and evolution
app.get('/api/pokemon', async (req, res) => {
  try {
    const { records } = await driver.executeQuery(
      `MATCH (base:Pokemon)-[:STARTER_IN]->(r:Region)
        MATCH ancestry = (base)-[:EVOLVES_INTO*0..2]->(p:Pokemon)
        OPTIONAL MATCH (p)-[:HAS_TYPE]->(t:Type)
        WITH p, r.name AS region, base.name AS family,
            length(ancestry) AS stage, collect(DISTINCT t.name) AS types,
            CASE r.name
            WHEN 'Kanto' THEN 1
            WHEN 'Johto' THEN 2
            WHEN 'Hoenn' THEN 3
            WHEN 'Sinnoh' THEN 4
            WHEN 'Unova' THEN 5
            WHEN 'Kalos' THEN 6
            WHEN 'Alola' THEN 7
            WHEN 'Galar' THEN 8
            WHEN 'Paldea' THEN 9
            ELSE 10
            END AS regionOrder
        ORDER BY regionOrder, region, family, stage, p.name
        RETURN p.name AS name, region, types`,
      {},
      { database: process.env.NEO4J_DATABASE }
    );

    res.json(records.map(record => record.toObject()));
  } catch (error) {
    console.error(error.message);
    res.status(500).json({ error: 'Could not load Pokémon.' });
  }
});

// Returns specific details for one Pokémon, including its
// type, moves, region, and evolution line
app.get('/api/pokemon/:name', async (req, res) => {
  try {
    const { records } = await driver.executeQuery(
      `MATCH (p:Pokemon {name: $name})
        MATCH (base:Pokemon)-[:EVOLVES_INTO*0..2]->(p)
        MATCH (base)-[:STARTER_IN]->(r:Region)
        MATCH line = (base)-[:EVOLVES_INTO*2]->(:Pokemon)
        OPTIONAL MATCH (p)-[:HAS_TYPE]->(t:Type)
        WITH p, r.name AS region,
            [stage IN nodes(line) | stage.name] AS evolutions,
            collect(DISTINCT t.name) AS types
        OPTIONAL MATCH (p)-[:CAN_LEARN]->(m:Move)-[:HAS_TYPE]->(mt:Type)
        RETURN p.name AS name,
            region,
            types,
            evolutions,
            collect(DISTINCT CASE WHEN m IS NOT NULL
                THEN {name: m.name, type: mt.name}
            END) AS moves`,
      { name: req.params.name },
      { database: process.env.NEO4J_DATABASE }
    );

    if (records.length === 0) {
      return res.status(404).json({ error: 'Pokémon not found.' });
    }

    res.json(records[0].toObject());
  } catch (error) {
    console.error(error.message);
    res.status(500).json({ error: 'Could not load Pokémon details.' });
  }
});

async function start() {
  try {
    await driver.verifyConnectivity();
    app.listen(port, () => {
      console.log(`API running at http://localhost:${port}`);
    });
  } catch (error) {
    console.error('Could not connect to Neo4j:', error.message);
    await driver.close();
    process.exitCode = 1;
  }
}

start();