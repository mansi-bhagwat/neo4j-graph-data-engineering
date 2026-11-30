// Removes all nodes and their relationships -> SQL equivalent-> TRUNCATE every single table in your database. 
// Because we didn't put a :Label after n, MATCH (n) literally grabs every node of every type in the entire database.
MATCH (n)
DETACH DELETE n

// show all the node types currently stored.
CALL db.labels()

// To see data visually
MATCH p = (n)-[r]-(m)
RETURN p
LIMIT 50 // optional if want to see all nodes and relationships
