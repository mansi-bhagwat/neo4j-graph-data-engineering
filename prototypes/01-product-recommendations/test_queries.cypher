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

// see just one part of the model— for example, only customer purchases
MATCH p = (c:Customer)-[r:PURCHASED]-(m:Product)
RETURN p

// view all products with their names and prices in a table.
MATCH (p:Product)
RETURN p.id, p.name, p.price
LIMIT 10

// Exploring customer behavior
// 1. Which customers have purchased products, and what did they buy?
MATCH p = (c:Customer)-[r:PURCHASED]->(prod:Product)
RETURN p
