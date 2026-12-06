// Seed the starters and their evolutions from generations 1–9
UNWIND [
  // Gen 1 — Kanto
  {region: 'Kanto', line: [
    {name: 'Bulbasaur', types: ['Grass', 'Poison']},
    {name: 'Ivysaur', types: ['Grass', 'Poison']},
    {name: 'Venusaur', types: ['Grass', 'Poison']}]},
  {region: 'Kanto', line: [
    {name: 'Charmander', types: ['Fire']},
    {name: 'Charmeleon', types: ['Fire']},
    {name: 'Charizard', types: ['Fire', 'Flying']}]},
  {region: 'Kanto', line: [
    {name: 'Squirtle', types: ['Water']},
    {name: 'Wartortle', types: ['Water']},
    {name: 'Blastoise', types: ['Water']}]},

  // Gen 2 — Johto
  {region: 'Johto', line: [
    {name: 'Chikorita', types: ['Grass']},
    {name: 'Bayleef', types: ['Grass']},
    {name: 'Meganium', types: ['Grass']}]},
  {region: 'Johto', line: [
    {name: 'Cyndaquil', types: ['Fire']},
    {name: 'Quilava', types: ['Fire']},
    {name: 'Typhlosion', types: ['Fire']}]},
  {region: 'Johto', line: [
    {name: 'Totodile', types: ['Water']},
    {name: 'Croconaw', types: ['Water']},
    {name: 'Feraligatr', types: ['Water']}]},

  // Gen 3 — Hoenn
  {region: 'Hoenn', line: [
    {name: 'Treecko', types: ['Grass']},
    {name: 'Grovyle', types: ['Grass']},
    {name: 'Sceptile', types: ['Grass']}]},
  {region: 'Hoenn', line: [
    {name: 'Torchic', types: ['Fire']},
    {name: 'Combusken', types: ['Fire', 'Fighting']},
    {name: 'Blaziken', types: ['Fire', 'Fighting']}]},
  {region: 'Hoenn', line: [
    {name: 'Mudkip', types: ['Water']},
    {name: 'Marshtomp', types: ['Water', 'Ground']},
    {name: 'Swampert', types: ['Water', 'Ground']}]},

  // Gen 4 — Sinnoh
  {region: 'Sinnoh', line: [
    {name: 'Turtwig', types: ['Grass']},
    {name: 'Grotle', types: ['Grass']},
    {name: 'Torterra', types: ['Grass', 'Ground']}]},
  {region: 'Sinnoh', line: [
    {name: 'Chimchar', types: ['Fire']},
    {name: 'Monferno', types: ['Fire', 'Fighting']},
    {name: 'Infernape', types: ['Fire', 'Fighting']}]},
  {region: 'Sinnoh', line: [
    {name: 'Piplup', types: ['Water']},
    {name: 'Prinplup', types: ['Water']},
    {name: 'Empoleon', types: ['Water', 'Steel']}]},

  // Gen 5 — Unova
  {region: 'Unova', line: [
    {name: 'Snivy', types: ['Grass']},
    {name: 'Servine', types: ['Grass']},
    {name: 'Serperior', types: ['Grass']}]},
  {region: 'Unova', line: [
    {name: 'Tepig', types: ['Fire']},
    {name: 'Pignite', types: ['Fire', 'Fighting']},
    {name: 'Emboar', types: ['Fire', 'Fighting']}]},
  {region: 'Unova', line: [
    {name: 'Oshawott', types: ['Water']},
    {name: 'Dewott', types: ['Water']},
    {name: 'Samurott', types: ['Water']}]},

  // Gen 6 — Kalos
  {region: 'Kalos', line: [
    {name: 'Chespin', types: ['Grass']},
    {name: 'Quilladin', types: ['Grass']},
    {name: 'Chesnaught', types: ['Grass', 'Fighting']}]},
  {region: 'Kalos', line: [
    {name: 'Fennekin', types: ['Fire']},
    {name: 'Braixen', types: ['Fire']},
    {name: 'Delphox', types: ['Fire', 'Psychic']}]},
  {region: 'Kalos', line: [
    {name: 'Froakie', types: ['Water']},
    {name: 'Frogadier', types: ['Water']},
    {name: 'Greninja', types: ['Water', 'Dark']}]},

  // Gen 7 — Alola
  {region: 'Alola', line: [
    {name: 'Rowlet', types: ['Grass', 'Flying']},
    {name: 'Dartrix', types: ['Grass', 'Flying']},
    {name: 'Decidueye', types: ['Grass', 'Ghost']}]},
  {region: 'Alola', line: [
    {name: 'Litten', types: ['Fire']},
    {name: 'Torracat', types: ['Fire']},
    {name: 'Incineroar', types: ['Fire', 'Dark']}]},
  {region: 'Alola', line: [
    {name: 'Popplio', types: ['Water']},
    {name: 'Brionne', types: ['Water']},
    {name: 'Primarina', types: ['Water', 'Fairy']}]},

  // Gen 8 — Galar
  {region: 'Galar', line: [
    {name: 'Grookey', types: ['Grass']},
    {name: 'Thwackey', types: ['Grass']},
    {name: 'Rillaboom', types: ['Grass']}]},
  {region: 'Galar', line: [
    {name: 'Scorbunny', types: ['Fire']},
    {name: 'Raboot', types: ['Fire']},
    {name: 'Cinderace', types: ['Fire']}]},
  {region: 'Galar', line: [
    {name: 'Sobble', types: ['Water']},
    {name: 'Drizzile', types: ['Water']},
    {name: 'Inteleon', types: ['Water']}]},

  // Gen 9 — Paldea
  {region: 'Paldea', line: [
    {name: 'Sprigatito', types: ['Grass']},
    {name: 'Floragato', types: ['Grass']},
    {name: 'Meowscarada', types: ['Grass', 'Dark']}]},
  {region: 'Paldea', line: [
    {name: 'Fuecoco', types: ['Fire']},
    {name: 'Crocalor', types: ['Fire']},
    {name: 'Skeledirge', types: ['Fire', 'Ghost']}]},
  {region: 'Paldea', line: [
    {name: 'Quaxly', types: ['Water']},
    {name: 'Quaxwell', types: ['Water']},
    {name: 'Quaquaval', types: ['Water', 'Fighting']}]}
] AS family

// Create the three Pokémon nodes and attach their types.
FOREACH (stage IN family.line |
  MERGE (pokemon:Pokemon {name: stage.name})
  FOREACH (typeName IN stage.types |
    MERGE (type:Type {name: typeName})
    MERGE (pokemon)-[:HAS_TYPE]->(type)
  )
)

// Connect the base starter to its region and link the evolutions.
WITH family.region AS regionName,
     family.line[0].name AS baseName,
     family.line[1].name AS middleName,
     family.line[2].name AS finalName
MERGE (base:Pokemon {name: baseName})
MERGE (middle:Pokemon {name: middleName})
MERGE (final:Pokemon {name: finalName})
MERGE (region:Region {name: regionName})
MERGE (base)-[:STARTER_IN]->(region)
MERGE (base)-[:EVOLVES_INTO]->(middle)
MERGE (middle)-[:EVOLVES_INTO]->(final)
RETURN count(DISTINCT base) AS starterLines;