// Run after seed.cypher. Each row lists a Pokémon and three Move:Type pairs.
UNWIND [
  // Gen 1 — Kanto
  ['Bulbasaur', 'Vine Whip:Grass|Tackle:Normal|Growl:Normal'],
  ['Ivysaur', 'Razor Leaf:Grass|Cut:Normal|Solar Beam:Grass'],
  ['Venusaur', 'Mega Drain:Grass|Body Slam:Normal|Take Down:Normal'],
  ['Charmander', 'Ember:Fire|Scratch:Normal|Leer:Normal'],
  ['Charmeleon', 'Fire Spin:Fire|Slash:Normal|Flamethrower:Fire'],
  ['Charizard', 'Fire Blast:Fire|Cut:Normal|Take Down:Normal'],
  ['Squirtle', 'Water Gun:Water|Tackle:Normal|Tail Whip:Normal'],
  ['Wartortle', 'Bubble:Water|Skull Bash:Normal|Hydro Pump:Water'],
  ['Blastoise', 'Bubble Beam:Water|Mega Punch:Normal|Take Down:Normal'],

  // Gen 2 — Johto
  ['Chikorita', 'Razor Leaf:Grass|Tackle:Normal|Growl:Normal'],
  ['Bayleef', 'Solar Beam:Grass|Body Slam:Normal|Strength:Normal'],
  ['Meganium', 'Giga Drain:Grass|Cut:Normal|Earthquake:Ground'],
  ['Cyndaquil', 'Ember:Fire|Swift:Normal|Leer:Normal'],
  ['Quilava', 'Flame Wheel:Fire|Tackle:Normal|Flamethrower:Fire'],
  ['Typhlosion', 'Fire Punch:Fire|Quick Attack:Normal|Strength:Normal'],
  ['Totodile', 'Water Gun:Water|Scratch:Normal|Leer:Normal'],
  ['Croconaw', 'Hydro Pump:Water|Slash:Normal|Surf:Water'],
  ['Feraligatr', 'Whirlpool:Water|Icy Wind:Ice|Strength:Normal'],

  // Gen 3 — Hoenn
  ['Treecko', 'Mega Drain:Grass|Pound:Normal|Leer:Normal'],
  ['Grovyle', 'Leaf Blade:Grass|Quick Attack:Normal|Slam:Normal'],
  ['Sceptile', 'Giga Drain:Grass|False Swipe:Normal|Fury Cutter:Bug'],
  ['Torchic', 'Ember:Fire|Scratch:Normal|Growl:Normal'],
  ['Combusken', 'Double Kick:Fighting|Quick Attack:Normal|Sky Uppercut:Fighting'],
  ['Blaziken', 'Fire Punch:Fire|Slash:Normal|Blaze Kick:Fire'],
  ['Mudkip', 'Water Gun:Water|Tackle:Normal|Growl:Normal'],
  ['Marshtomp', 'Mud Shot:Ground|Take Down:Normal|Muddy Water:Water'],
  ['Swampert', 'Earthquake:Ground|Tackle:Normal|Surf:Water'],

  // Gen 4 — Sinnoh
  ['Turtwig', 'Mega Drain:Grass|Tackle:Normal|Leech Seed:Grass'],
  ['Grotle', 'Razor Leaf:Grass|Crunch:Dark|Giga Drain:Grass'],
  ['Torterra', 'Earthquake:Ground|Cut:Normal|Wood Hammer:Grass'],
  ['Chimchar', 'Ember:Fire|Scratch:Normal|Leer:Normal'],
  ['Monferno', 'Mach Punch:Fighting|Feint:Normal|Flame Wheel:Fire'],
  ['Infernape', 'Fire Spin:Fire|Cut:Normal|Close Combat:Fighting'],
  ['Piplup', 'Bubble:Water|Pound:Normal|Growl:Normal'],
  ['Prinplup', 'Whirlpool:Water|Metal Claw:Steel|Drill Peck:Flying'],
  ['Empoleon', 'Aqua Jet:Water|Tackle:Normal|Hydro Pump:Water'],

  // Gen 5 — Unova
  ['Snivy', 'Vine Whip:Grass|Tackle:Normal|Leer:Normal'],
  ['Servine', 'Mega Drain:Grass|Slam:Normal|Leaf Blade:Grass'],
  ['Serperior', 'Leaf Tornado:Grass|Cut:Normal|Giga Drain:Grass'],
  ['Tepig', 'Ember:Fire|Assurance:Dark|Tail Whip:Normal'],
  ['Pignite', 'Flame Charge:Fire|Tackle:Normal|Take Down:Normal'],
  ['Emboar', 'Flamethrower:Fire|Smog:Poison|Hammer Arm:Fighting'],
  ['Oshawott', 'Water Gun:Water|Revenge:Fighting|Swords Dance:Normal'],
  ['Dewott', 'Aqua Jet:Water|Tackle:Normal|Aqua Tail:Water'],
  ['Samurott', 'Water Pulse:Water|Slash:Normal|Razor Shell:Water'],

  // Gen 6 — Kalos
  ['Chespin', 'Vine Whip:Grass|Mud Shot:Ground|Growl:Normal'],
  ['Quilladin', 'Needle Arm:Grass|Tackle:Normal|Take Down:Normal'],
  ['Chesnaught', 'Seed Bomb:Grass|Rollout:Rock|Body Slam:Normal'],
  ['Fennekin', 'Ember:Fire|Psybeam:Psychic|Tail Whip:Normal'],
  ['Braixen', 'Flame Charge:Fire|Scratch:Normal|Flamethrower:Fire'],
  ['Delphox', 'Fire Spin:Fire|Shadow Ball:Ghost|Psychic:Psychic'],
  ['Froakie', 'Bubble:Water|Smack Down:Rock|Growl:Normal'],
  ['Frogadier', 'Water Pulse:Water|Round:Normal|Bounce:Flying'],
  ['Greninja', 'Feint Attack:Dark|Pound:Normal|Extrasensory:Psychic'],

  // Gen 7 — Alola
  ['Rowlet', 'Leafage:Grass|Tackle:Normal|Growl:Normal'],
  ['Dartrix', 'Peck:Flying|Sucker Punch:Dark|Leaf Blade:Grass'],
  ['Decidueye', 'Razor Leaf:Grass|Pluck:Flying|Spirit Shackle:Ghost'],
  ['Litten', 'Ember:Fire|Scratch:Normal|Leer:Normal'],
  ['Torracat', 'Fire Fang:Fire|Lick:Ghost|Flamethrower:Fire'],
  ['Incineroar', 'Throat Chop:Dark|Cross Chop:Fighting|Darkest Lariat:Dark'],
  ['Popplio', 'Water Gun:Water|Pound:Normal|Growl:Normal'],
  ['Brionne', 'Aqua Jet:Water|Disarming Voice:Fairy|Hyper Voice:Normal'],
  ['Primarina', 'Bubble Beam:Water|Acrobatics:Flying|Sparkling Aria:Water'],

  // Gen 8 — Galar
  ['Grookey', 'Branch Poke:Grass|Knock Off:Dark|Growl:Normal'],
  ['Thwackey', 'Razor Leaf:Grass|Scratch:Normal|Uproar:Normal'],
  ['Rillaboom', 'Drum Beating:Grass|Double Hit:Normal|Slam:Normal'],
  ['Scorbunny', 'Ember:Fire|Headbutt:Normal|Growl:Normal'],
  ['Raboot', 'Flame Charge:Fire|Tackle:Normal|Bounce:Flying'],
  ['Cinderace', 'Pyro Ball:Fire|Quick Attack:Normal|Double-Edge:Normal'],
  ['Sobble', 'Water Gun:Water|Pound:Normal|Growl:Normal'],
  ['Drizzile', 'Water Pulse:Water|U-turn:Bug|Liquidation:Water'],
  ['Inteleon', 'Snipe Shot:Water|Acrobatics:Flying|Hydro Pump:Water'],

  // Gen 9 — Paldea
  ['Sprigatito', 'Leafage:Grass|Scratch:Normal|Tail Whip:Normal'],
  ['Floragato', 'Magical Leaf:Grass|Quick Attack:Normal|Energy Ball:Grass'],
  ['Meowscarada', 'Knock Off:Dark|Slash:Normal|Play Rough:Fairy'],
  ['Fuecoco', 'Ember:Fire|Snarl:Dark|Leer:Normal'],
  ['Crocalor', 'Incinerate:Fire|Round:Normal|Flamethrower:Fire'],
  ['Skeledirge', 'Lick:Ghost|Tackle:Normal|Hyper Voice:Normal'],
  ['Quaxly', 'Water Gun:Water|Acrobatics:Flying|Growl:Normal'],
  ['Quaxwell', 'Aqua Jet:Water|Wing Attack:Flying|Liquidation:Water'],
  ['Quaquaval', 'Water Pulse:Water|Pound:Normal|Aqua Step:Water']
] AS row

WITH row[0] AS pokemonName, split(row[1], '|') AS sampleMoves
MATCH (pokemon:Pokemon {name: pokemonName})
UNWIND sampleMoves AS sampleMove
WITH pokemon, split(sampleMove, ':') AS moveParts

MERGE (move:Move {name: moveParts[0]})
MERGE (type:Type {name: moveParts[1]})
MERGE (pokemon)-[learns:CAN_LEARN]->(move)
MERGE (move)-[:HAS_TYPE]->(type)

RETURN count(DISTINCT pokemon) AS pokemonMatched,
  count(DISTINCT learns) AS sampleMoveLinks;
